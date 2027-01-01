"""Build the problem index. Structural checks cannot establish the truth of a claim."""
import argparse
from datetime import datetime
import os
from pathlib import Path
import re
import tempfile
from urllib.parse import unquote

PROJECT = Path(__file__).resolve().parents[4]
ROOT = PROJECT / "产品创意探索" / "问题库"
START, END = "<!-- generated -->", "<!-- end generated -->"
LINK = re.compile(r"\[[^]\n]+\]\(([^)\n]+)\)")


def require(ok, message):
    if not ok:
        raise ValueError(message)


def records(doc):
    require(re.fullmatch(r"\d{8}-\d{6}-[\w-]+-[\w-]+\.md", doc.name),
            f"Use YYYYMMDD-HHmmss-author-topic.md: {doc.name}")
    datetime.strptime(doc.stem[:15], "%Y%m%d-%H%M%S")
    text = doc.read_text("utf-8-sig")
    require(re.match(r"# \S", text), f"Missing title: {doc.name}")
    for href in LINK.findall(text):
        if href.startswith(("https://", "http://", "#")):
            continue
        path = (doc.parent / unquote(href.split("#")[0])).resolve()
        require(path.is_relative_to(PROJECT) and path.is_file(), f"{doc.name}: invalid link {href}")

    seen = set()
    for section in re.split(r"^## ", text, flags=re.M)[1:]:
        title, _, rest = section.partition("\n")
        key = title.casefold()
        where = f"{doc.name} / {title}"
        require(title.isalnum() and key not in seen, f"Invalid or duplicate title: {where}")
        seen.add(key)
        line, _, body = rest.strip().partition("\n")
        summary = re.fullmatch(r"> (值得讨论|待核实|放下)｜(\S.*)", line)
        require(summary and body.strip(), f"Missing judgment or evidence: {where}")
        status, detail = summary.groups()
        links = LINK.findall(body)
        if status == "值得讨论":
            require(any(not href.startswith("#") for href in links)
                    or re.search(r"^\*\*一手记录\*\*\s*\S", body, re.M),
                    f"Missing source or attributed firsthand record: {where}")
        # Only a link back to the same heading identifies a review.
        reviewed = set()
        for href in links:
            target = unquote(href).removeprefix("./").casefold()
            if target.endswith(".md#" + key):
                reviewed.add(target)
        yield title, status, detail, reviewed


def generate(root):
    entries, history, superseded = [], [], set()
    for doc in sorted((root / "轮次").glob("*.md"), reverse=True):
        path = doc.relative_to(root).as_posix()
        for title, status, detail, reviewed in records(doc):
            if f"{doc.name}#{title}".casefold() not in superseded:
                entries.append((title, status, detail, path))
            superseded.update(reviewed)
        history.append(f"- [{doc.stem}]({path})")
    main, other = [], []
    for title, status, detail, path in entries:
        link = f"[{title}]({path}#{title.lower()})"
        if status == "值得讨论":
            main.append(f"- {link} · {detail}")
        else:
            other.append(f"- {status} · {link} · {detail}")
    lines = [f"## 值得讨论 · {len(main)}", "", *(main or ["还没有达到收录标准的问题。"])]
    if other:
        lines += ["", "<details>", f"<summary>待核实与已放下的线索 · {len(other)}</summary>",
                  "", *other, "", "</details>"]
    lines += ["", f"## 调研记录 · {len(history)}", "", *(history or ["尚无调研记录。"])]
    return "\n".join(lines)


def update(root, check):
    index = root / "README.md"
    original = index.read_bytes()
    header, sep, tail = original.decode("utf-8-sig").partition(START)
    require(sep and tail.count(END) == 1 and tail.rstrip().endswith(END),
            "Check index markers and move new notes above the generated section.")
    for href in LINK.findall(tail):
        if href.startswith("轮次/"):
            require((root / href.split("#")[0]).is_file(), f"Previously indexed report missing: {href}")
    output = (header + START + "\n" + generate(root) + "\n" + END + "\n").encode()
    if output == original:
        print("Problem index and record format OK")
        return
    require(not check, "Outdated index. Run index.py first.")
    with tempfile.NamedTemporaryFile(dir=root, delete=False) as stream:
        temp = Path(stream.name)
    try:
        temp.write_bytes(output)
        require(index.read_bytes() == original, "Index changed during update. Re-read and retry.")
        os.replace(temp, index)
    finally:
        temp.unlink(missing_ok=True)
    print("Problem index updated")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Verify without writing")
    args = parser.parse_args()
    try:
        if args.check:
            update(ROOT, True)
        else:
            lock = ROOT / ".index.lock"
            with lock.open("x") as stream:
                stream.write(str(os.getpid()))
            try:
                update(ROOT, False)
            finally:
                lock.unlink()
    except (OSError, ValueError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
