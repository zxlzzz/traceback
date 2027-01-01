# Round 3 · One independent job per fresh conversation

Enter only on a round-three work request. Reading or editing these files does not start research. Read the [project memo](../../../AGENTS.md), [current brief](../README.md) and this file. Follow the current brief for audience, competition and review. Use this directory alone for state and outputs. Leave earlier rounds, third-party repositories and private projects untouched. No timers, installations, external messages, prototype work or contest drafting.

## Active scope

The user closed C and N. All files and drafts for those IDs, including reviews, are historical only. Ignore them when selecting, claiming, reviewing or recommending work, regardless of their headers. Do not run R-N or a separate T. If resuming a retired job, stop without writing. Consult only the active IDs below.

## What qualifies

Apply the [brief's exclusions](../README.md#skip) before searching. Never seed queries from excluded topics or historical leads. An exception needs direct, inspectable evidence of both a counterintuitive new mechanism and an extraordinary effect. Do not spend a search looking for exceptions.

Start with the best credible live result. Require **all three** before extensive demand or competitor research. What would an informed viewer expect, and what visibly different result could they provoke? What non-obvious technical move makes the difference? Could this team show it on a changed input with obtainable equipment and an honest comparison? Reject conventional, familiar or cumbersome solutions that remain ordinary even at their realistic best. Neither a worthy cause nor plentiful statistics can compensate.

Then establish a real benefit in common use or a persistent barrier for a defined group. Check the specific condition where the clever technique matters. Firsthand use, repeated workarounds or evidence of sustained exclusion can suffice. No prevalence table, market estimate, purchase history or declared willingness to switch is required.

## Choose one job from disk

One fresh conversation is one independent worker. If a coordinating host delegates the job, use a single fresh worker with no inherited discussion. Never let an author review their own work. The timer only opens conversations. It need not pick jobs, interpret results or copy notes.

1. Inspect filenames and first lines only. If `END.md` exists, return **FINISHED** with its path. Otherwise walk **S → A → B → D → END** in order. Take the first unfinished job, including the insertions below.
2. Only for X in S, A, B, D, insert **R-X** immediately after a **LEAD**. Only a **DISPUTE** in that review inserts **V-X**. REF, EMPTY and BLOCKED never create a review. Never rerun a completed job or start the next one in this conversation.
3. Publish one file `<job>.md` here, e.g. `S.md`, `R-S.md`, `V-S.md`. First line exactly `# <job> | <status>`, e.g. `# S | LEAD`. Use the statuses below. Write the rest in concise Chinese with the finding, direct source and decisive reason up front. The files are the only ledger. Do not edit a plan, a previous result or this page to mark progress.
4. Return the job, status, file link and decisive observation. An unreviewed lead is provisional. Surface a reviewed **DISCUSS** result immediately with the original link. After publishing END return **FINISHED**. Never wait on the timer.

**Overlap and interruption**

- Before claiming a research job, check that research tools are available. If the entire environment is unavailable, return **PAUSED** without consuming jobs. Check again on a later launch.
- Claim by exclusively creating `<job>.1.work` without overwrite. Recheck that no final file exists. Keep progress and sources in your draft. A lost race or another draft updated within 90 minutes means **BUSY**. Exit without touching another worker's files. This interval is a recovery default, not a research deadline.
- For an older interrupted draft, one fresh worker may claim `<job>.2.work` the same way and resume from the notes. If both drafts go stale, use a uniquely named `<job>.close-<unique>.work` only to record **BLOCKED** with the missing work (**INCOMPLETE** for END).
- Publish by renaming your own completed draft to the final name without overwrite. First final file wins. Never infer a completed result from a draft. Ignore all drafts for a job with a final file.

## Explore · S A B D

Read the opening and your section in the [active briefs](../探索任务.md). Search the web independently. S and A are primary. Trace software capabilities in S and transferable mechanisms in A through existing projects, implementations and demonstrations. B and D are supporting searches only for working precedents with clear reuse potential. Avoid speculative engineering deep dives there. Once you have your own promising mechanism, compare only the second lines of earlier active LEAD and REF files. If both mechanism and payoff repeat, switch sources or principles. The [local methods](../../仓库索引.md) are optional. No search or output quota.

Lead with a link to the original project and exactly what to inspect (action, timestamp, sample or figure). Describe what was actually demonstrated and the limits of inspection. For transfer, independently check the target workflow, shared technical constraint, likely breaking difference and prior attempts. Distinguish the authors' result from your hypothesis. Never force a transfer.

Apply the three checks above internally. If the result is ordinary, visibly derivative of familiar domestic entries, or impressive only in a staged corner case, drop it immediately and try another direction. Do not write a dossier, add features or forward it for another worker to decide. For survivors, check real use, the strongest practical alternative, domestic precedent and the team's own technical work. A foreign product can be a direct target. A new combination can draw on separate proven principles if the untested connection is explicit.

- **LEAD** sends at most one survivor to review. On line two write `机制与效果｜<specific principle> → <visible change>` in Chinese. Open with the live action, expected versus surprising result and why it works. Link the strongest technical evidence, distinguish demonstrated behavior from the proposed leap, and give a way to expose a staged shortcut. State who benefits, why ordinary alternatives fall short, what the team must solve, what is accessible and what outcome would defeat the idea. Put supporting evidence below.
- **REF** preserves a genuinely surprising, demonstrable reference when a product case is still missing. Use the same mechanism line as LEAD. Return one short note with the direct demo, what to notice, the reusable insight and one unresolved question. Surface it to the user as a reference only. No full product report or review.
- **EMPTY** ends the search without review. One short note with the strongest relevant source and decisive limitation suffices. Do not rank rejects or promote a weak lead because it was the best available.

## Challenge · R-X

Read the proposed result for X only. Before adopting the author's explanation, start from the promised user outcome and independently search for an easier way to obtain it. Reopen decisive sources. Spend most of the effort on the fact most likely to change the decision. Cover these checks together for this one proposal.

- Start with the exclusions and the three live-result checks. Strip away the title, storytelling and showcase sample. Try a representative change to the input and replace the clever step with the simplest available method. If the change is mundane, depends on a trick or survives without the claimed mechanism, **DROP** early. If a decisive claim cannot be checked, **HOLD**. State the reason and stop. Apply the same rule to familiar domestic retreads.
- Verify that the specific constraint matters in ordinary use or repeatedly affects a real group. A compelling visual with no lasting use fails. Direct qualitative evidence is acceptable. Check what the user still gains after preparation and rework.
- Check Chinese products, actual adoption and relevant domestic competition entries using local task names. Seek the closest strong domestic contest demo. Ask whether our capability would change a normal user’s result to a similar degree. Compare the two user outcomes and required engineering side by side. Log event, year, direct link and actual overlap. A title alone gives no performance evidence. Foreign availability, domestic availability and routine domestic use are different claims. A search miss leaves uncertainty.
- Give the user GPT, existing software, scripts, devices and the same inputs. Identify the shortest path to the **same outcome under the same important constraints**. Show an existing result or operations the user can perform today to obtain it. If core development or tuning is still required, mark the alternative as prospective. A credible future competitor, a list of APIs or an algorithm sketch does not establish current substitution. Separately check that our contribution goes beyond routine integration.
- Describe one decisive side-by-side test a small team could actually stage, including required access, changing inputs, preparation cost and a loss condition. Check that success changes the real user's result. Separate measured outcomes from proposed tests. Do not claim a win without evidence.

Choose **DISCUSS** for a compelling, grounded opportunity, **HOLD** for a decisive unknown, or **DROP** for a documented failure or weak payoff. A research risk may be worth discussing when the gap is clear and the critical test is feasible. Use **DISPUTE** only for a specific conflict in evidence that would reverse the decision. Record the conflicting claims and the outcome under each. Missing evidence alone goes to HOLD.

**V-X** is a fresh fact check of that one dispute. Read X and R-X, check the original evidence independently and return **DISCUSS**, **HOLD** or **DROP** with the reason. All qualification requirements still apply. No further review chain.

## END · Independent close

Account for S, A, B and D with links. Use V over R where present. Recommend only independently reviewed **DISCUSS** results that still pass the exclusions, all three live-result checks, real value and technical independence. Show at most two highlights total. For a product give the action, mechanism, source, user gain, strongest objection and decisive comparison. An outstanding **REF** may be shown separately as inspiration only, even if zero products qualify. Separate hypotheses from demonstrated results. Zero is valid. Use **DONE** or **INCOMPLETE** if essential research was blocked. End either way. Never schedule another round.

## Evidence and access

Keep decisive evidence next to the claim. Record the short original quote or data with conditions, platform, author, publication or measurement date, access date, direct link, what it establishes and any material limit. Mark missing dates unknown. Include the page or figure for papers. The same applies to authorized signed-in reviews and paywalled sources. Omit credentials, unrelated personal data and restricted full text. Distinguish firsthand use, vendor claims, independent tests and inference. Search snippets are leads only.

Try accessible primary alternatives for missing sources. Any research job genuinely unable to proceed may return **BLOCKED** with the missing access and what remains. A blocked search is not EMPTY, and a blocked review grants no endorsement.
