"""Build the shared Markdown index from cards and independent review reports."""
import argparse
from collections import defaultdict
from contextlib import contextmanager
from pathlib import Path
import os
import re
import tempfile
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[4] / "产品创意探索" / "软件许愿池"
START, END = "<!-- generated -->", "<!-- end generated -->"
LINK = re.compile(r"\[[^\]\n]*\]\(([^)\n]+)\)")
TARGET = re.compile(r"^## \[[^\]\n]+\]\(([^)\n]+)\)", re.M)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def rel(file):
    return file.relative_to(ROOT).as_posix()


def resolve(doc, href):
    target = (doc.parent / unquote(href.split("#")[0])).resolve()
    require(target.is_relative_to(ROOT) and target.is_file(), f"{doc.name}: broken link {href}")
    return target


def generate():
    cards, refs, reviews = {}, defaultdict(list), defaultdict(list)
    discoveries = []
    for folder, prefix in [("素材", "M-"), ("想法", "I-")]:
        for doc in sorted((ROOT / folder).glob("*.md")):
            data = doc.read_text("utf-8-sig")
            title = re.match(r"# (.+)", data)
            summary = re.search(r"^> (.+)", data, re.M)
            require(doc.stem.startswith(prefix) and title and summary, f"Bad ID, title or summary: {doc}")
            require(not re.search(r"[\s#()\[\]]", doc.name), f"Unsafe filename: {doc}")
            require("]" not in title[1] and title[1].strip() and summary[1].strip(), f"Bad header: {doc}")
            cards[doc] = (title[1].strip(), summary[1].strip(), data)
    require(cards, "No cards found. Check the project path.")
    for doc, (_, _, data) in cards.items():
        for href in set(LINK.findall(data)):
            if href.startswith(("https://", "http://", "#")):
                continue
            dest = resolve(doc, href)
            if dest in cards and dest != doc:
                require(doc.parent.name == "想法" or dest.parent.name == "素材",
                        f"Link ideas to sources, not the reverse: {doc}")
                refs[dest].append(doc)
    for doc in sorted((ROOT / "轮次").glob("*.md"), reverse=True):
        data = doc.read_text("utf-8-sig")
        require(re.match(r"L[123]-\d{8}-\d{6}-.+-.+\.md$", doc.name), f"Bad round ID: {doc}")
        require(not re.search(r"[\s#()\[\]]", doc.name), f"Unsafe filename: {doc}")
        require(data.startswith("# ") and "验收" in data, f"Missing review state: {doc}")
        for href in LINK.findall(data):
            if not href.startswith(("https://", "http://", "#")):
                resolve(doc, href)
        if doc.name.startswith("L1-"):
            discoveries.append(doc)
            continue
        targets = TARGET.findall(data)
        require(targets, f"Missing idea heading: {doc}")
        for href in dict.fromkeys(targets):
            item = resolve(doc, href)
            require(item in cards and item.parent.name == "想法", f"Unknown target: {href}")
            reviews[item, doc.name[:2]].append(doc)

    lines = []
    if discoveries:
        lines += ["## 最近的创意探索 · [全部轮次](轮次)", ""]
        lines += [f"- [{doc.stem}]({rel(doc)})" for doc in discoveries[:5]]
        lines.append("")
    for group in ("想法", "素材"):
        rows = [p for p in cards if p.parent.name == group]
        lines += [f"## {group} · {len(rows)}", ""]
        for doc in rows:
            title, summary, _ = cards[doc]
            line = f"- [{title}]({rel(doc)}) · {summary}"
            if group == "想法":
                for layer, label in [("L2", "创新性"), ("L3", "应用空间")]:
                    records = reviews[doc, layer]
                    links = [f"[{label if i == 0 else '前次'}]({rel(p)})"
                             for i, p in enumerate(records)]
                    line += " · " + (" ".join(links) if links else label + "未查")
            for other in sorted(set(refs[doc])):
                line += f" → [{other.stem}]({rel(other)})"
            lines.append(line)
        lines.append("")
    return "\n".join(lines)


@contextmanager
def writer():
    # Exclusive creation prevents two writers publishing stale snapshots.
    lock = ROOT / ".index.lock"
    with lock.open("x") as handle:
        handle.write(str(os.getpid()))
    try:
        yield
    finally:
        lock.unlink()


def update(check):
    index = ROOT / "去重.md"
    previous = index.read_bytes()
    header, marker, body = previous.decode("utf-8-sig").partition(START)
    require(marker and body.rstrip().endswith(END),
            "Missing markers or unimported lines after index. Preserve additions as cards first.")
    generated = generate()
    before = set(LINK.findall(body))
    removed = {p for p in before if p.startswith(("想法/", "素材/")) and not (ROOT / p).is_file()}
    require(not removed, f"Missing indexed cards: {sorted(removed)}")
    output = (header.rstrip() + "\n\n" + START + "\n" + generated + "\n" + END + "\n").encode()
    if previous == output:
        print("Index and local references OK")
        return
    require(not check, "Index is out of date. Run index.py first.")
    with tempfile.NamedTemporaryFile(dir=ROOT, delete=False) as tmp:
        tmp.write(output)
    path = Path(tmp.name)
    try:
        require(index.read_bytes() == previous, "Concurrent index change. Reload and retry.")
        os.replace(path, index)
    finally:
        path.unlink(missing_ok=True)
    print("Index updated")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Verify without writing")
    args = parser.parse_args()
    try:
        if args.check:
            update(True)
        else:
            with writer():
                update(False)
    except (OSError, ValueError) as exc:
        parser.error(str(exc))
