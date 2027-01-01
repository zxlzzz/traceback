# Shared archive · Codex and Gemini

Use UTF-8 Markdown and relative links inside [产品创意探索/软件许愿池](../../../../产品创意探索/软件许愿池/去重.md). Read `去重.md` before searching and again before saving. Search `轮次/` including earlier 淘汰清单 by action, outcome, mechanism and aliases. Revisit a previous proposal with new evidence or a newly supplied capability. An archived source may inspire a distinct proposal.

## Cards

Use a short stable filename without spaces or Markdown punctuation. Its stem is the ID. Begin each card with `# Short title` and a separate `> Summary` in Chinese. Link used materials from the idea, e.g. `[素材名](../素材/M-名称.md)`. Keep local links inside the shared root.

- **想法/I-名称.md** — For a formal candidate, name the originator. Summarize the user action and its payoff. Describe the live demonstration, the actual activity and evidence of the gain, the closest existing result, our software contribution and why it could work. Include a fair comparison, loss condition and biggest unknown. Distinguish existing demonstrations, our hypotheses and any measurements. Label an idea saved at the user's request with its actual review status.
- **半成品** — Use an idea card only for a promising operation or precise question grounded in real activity, with a preliminary check finding no direct alternative, a specific missing condition and a finding that would reopen it. Start the summary with `> 半成品（缺：<具体条件>） · <一句话说明>`. This is an open question, separate from candidates.
- **素材/M-名称.md** — Save a missing source card for a saved idea, a 半成品 or an inspiration round. Describe the original action, aliases, enabling observation, conditions, limits and exact source location. Attribute claims and distinguish reading from hands-on use. Put extensions in the idea card.
- **Status changes** — Re-read the original card and the new evidence. Keep its ID and existing body, append a dated update linked to the new report, and change just the summary prefix to `> 已转正 · ` or `> 已结案（<简短理由>） · `. For promotion, include the full candidate details in the update.

## Reports

- **轮次/L1-YYYYMMDD-HHmmss-作者-短题.md** — Save one Chinese report per hunt or inspiration round. Include a title, **待验收**, mode, author, scope and evidence limits. In 开眼, link the demonstrations and explain what to watch. In 找项目, lead with linked candidates, then any new, promoted or closed 半成品. Where useful, explain a promising extension that failed and what settled it. End with the next activity or observation worth exploring. Zero candidates is valid.
- **Deduplication** — In the hunt report, append a compact 淘汰清单 only for distinct proposals actually dropped. Record each proposed action, source and decisive reason once, cross-linking a fuller discussion if needed.
- **轮次/L2-YYYYMMDD-HHmmss-作者-短题.md** or **L3** — One dated 待验收 report per requested layer and batch. Start each target with `## [标题](../想法/I-名称.md)`. Reserve this heading form for target ideas. See [judgment](judgment.md).

Record the user's feedback in their own words with attribution in the relevant report or card. Only the user accepts or rejects. Discussion and archive maintenance create no round.

## Save locally

1. Reconcile with the latest index, reports and cards. Reuse existing IDs. Create new files exclusively, adding a suffix on collision. Preserve other writers' work. Apart from the status change above, put follow-up evidence in a new report linked to the original. Leave project memos untouched.
2. Write materials first, ideas and updates next, report last. From the project root run `python -B .agents/skills/software-wish/scripts/index.py`, then repeat with `--check`. Let the script maintain the generated index. If a writer just finished, re-read and retry. Fix errors in your own files before claiming a save.
3. Link the saved report in chat.

**Read-only runs.** The coordinator supplies SKILL.md, its three references, the [brief](../../../../产品创意探索/第三轮/README.md), AGENTS.md for the teacher's filter, the index snapshot and any target cards needed. Return the report, filename-labeled new cards, and proposed summary-prefix and dated append updates. State the limits of the snapshot. The coordinating writer checks previous reports and full cards, resolves duplicates and status changes, saves and validates.
