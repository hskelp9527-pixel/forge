---
name: rhy-second-brain-wiki
description: Maintain or query Rhy's second-brain knowledge base at /Users/jimm/代码仓库/human_rhy_soul. Use when the user mentions 外挂大脑, 第二大脑, chronicle, 记忆, 以前/之前, 复盘, 归档, 沉淀, 入库, wiki, 知识库, or asks to find recurring workflows in memory. Follow wiki_index-first retrieval, PARA placement, source to compile to link to log/lint maintenance, and the Identity approval boundary.
---

# Rhy Second Brain Wiki

Use this skill for Rhy's long-term Markdown knowledge base.

## Paths

- Knowledge root: `/Users/jimm/代码仓库/human_rhy_soul/`
- Retrieval entry: `wiki_index.md`
- Rules: `wiki_rule.md`
- Core identity: `Identity/`
- Working memory: `System/working-memory/`
- Sources: `System/sources/`

## Query Workflow

1. Read `wiki_index.md` first.
Use it to locate candidate files. Do not bulk-read the whole wiki.

2. Read only the relevant files.
Follow links only when they materially improve the answer.

3. Answer with source-grounded synthesis.
When useful, cite the local source filenames and distinguish facts from inference.

4. Offer ingestion only for durable new insight.
If the answer creates reusable knowledge, propose a concise entry. Do not write unless the user asks or the current request explicitly includes归档/记录/沉淀/入库.

## Ingest Workflow

For new durable content:

1. Decide PARA placement:
- `Projects/` for active project material
- `Areas/` for ongoing responsibility areas
- `Resources/` for reusable methods, tools, templates, learning
- `Archives/` for inactive material
- `System/` for rules, workflows, indexes, maintenance
- `Identity/` only after explicit approval

2. Check for duplicates or conflicts.
Read `wiki_index.md` and related pages. Merge/update existing pages when possible.

3. Preserve source when useful.
Put raw articles, links, or conversation excerpts under `System/sources/` before compiling a formal page.

4. Write concise frontmatter.
Include at least `title`, `date`, `tags`, and `status` when creating a knowledge page.

5. Update maintenance surfaces.
Update `wiki_index.md`, target directory `README.md` when it has a member list, cross-links, and `System/working-memory/maintenance_log.md`.

## Lint Workflow

Check:
- indexed files missing on disk
- files missing from `wiki_index.md`
- README member-list drift
- missing frontmatter
- broken links
- duplicate or conflicting pages
- stale active pages

Report findings before mass edits.

## Boundaries

- Do not modify `Identity/` directly unless the user explicitly approves the exact change.
- New preferences go to `System/working-memory/candidates.md`, not `Identity/PROFILE.md`.
- Keep access focused on the knowledge root unless the user explicitly authorizes another path.
