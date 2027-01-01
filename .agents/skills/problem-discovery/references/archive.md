# Saving a round

Save each round separately as `产品创意探索/问题库/轮次/YYYYMMDD-HHmmss-作者-短题.md` with a unique timestamp, a `# 标题` and the date and author. In read-only mode, return the filename and Chinese Markdown to the writer.

Each entry starts with `## 问题短名` (letters and digits only), then `> 值得讨论｜一句话摘要` on the next line. Use `待核实` or `放下` as appropriate. Write freely below. Include a source link or an attributed `**一手记录**` for 值得讨论. An empty round needs no entries.

Only for a requested review, reuse the heading and link the specific earlier entry (`filename.md#问题短名`). After saving, run `python -B .agents/skills/problem-discovery/scripts/index.py`, repeat with `--check` and link the report.
