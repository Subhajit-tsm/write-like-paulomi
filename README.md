# Write Like Paulomi

A Claude skill (packaged as a plugin) that writes publish-ready, SEO-optimised content the way Paulomi, ThinkSurf Media's content writer, writes it. Give it a full brief or just a one-line topic, and it researches, drafts in her voice, humanizes the text and checks it before handing over.

## What it does

1. Turns the request into a brief: content type, client, focus and secondary keywords, location, word target.
2. Reads the client profile and the 2-3 closest pieces from her corpus.
3. Researches the client site, the top search results and authoritative sources. Rule: **no source, no number.**
4. Plans one reader, one register and an H2 outline that starts with an answer-first section.
5. Drafts in her measured voice: developed 3-5 sentence paragraphs, mixed sentence lengths, bridges between paragraphs, 3-5 brand mentions and a specific close.
6. Runs the humanizer pass (AI-tell removal adapted to her style).
7. Runs three scripted checks, fixes every FAIL, and delivers a hand-over note.

It has three modes: write new content, rewrite or humanize an existing draft, and a voice layer on top of another prompt's structure.

## Formats

Web blogs, web pages, collection pages, LinkedIn articles, press releases, PR features, video scripts, taglines and names, and MCB ad sets.

## Install

Copy `skills/write-like-paulomi/` into `~/.claude/skills/`, or add this repo as a plugin (the manifest is in `.claude-plugin/plugin.json`).

## Use

Type the topic the way you would in the content sheet:

- `UTW - shuttering ply sizes blog`
- `AEONA blog on tummy tuck vs liposuction, Gurugram`
- `Rewrite this in Paulomi's voice: <paste draft>`
- `Humanize this`

## Requirements

- `bash` and `perl` for the check scripts. Git for Windows, macOS and Linux include both.
- Web search and page fetch for the research step.

## Layout

```
.claude-plugin/plugin.json
skills/write-like-paulomi/
  SKILL.md                      workflow, three modes, final checklist
  assets/output-template.md     delivery format and hand-over note
  scripts/
    qa-check.sh                 SEO and structure gate (blog|linkedin|press|feature|page)
    ai-tells.sh                 AI phrasing and over-used words
    check-fingerprint.sh        sentence fingerprint, optional per-client ranges
  references/
    writing-principles.md       how she builds an explanation (read first)
    voice.md                    sentence-level fingerprint
    client-fingerprints.md      per-client sentence habits
    seo.md, humanizer.md, depth-guide.md, style-guide.md,
    corpus-findings.md, content-types.md, content-sheet-overview.md, samples.md
    clients/                    16 client profiles
    corpus-index.md             index of 126 real pieces
    corpus/                     the pieces, each with its original brief
```

Clients covered: aeona, ambic, bharat-caravans, creative-automation, elysian-mobility, holm-energy, leadgridd, ribbel, sitaram-spinners, stfi, stfx, surana-wires, tenpins, utw, veeom-global, verosmart.

## Running the checks

From `skills/write-like-paulomi/`:

```bash
bash scripts/qa-check.sh draft.md "focus keyword" "secondary keyword" blog
bash scripts/ai-tells.sh draft.md
bash scripts/check-fingerprint.sh draft.md utw
```

Fix every FAIL before delivering. `qa-check.sh` fails any 8-word run copied from the corpus.

## Important notes

- **Internal material.** `references/corpus/` holds real client work. Keep this repo private. The corpus is for learning her *way* of writing, never for reusing sentences, because those pieces are live on client sites.
- **No AI-detector guarantee.** No writer or model can promise a pass. The skill controls what detectors and editors react to: generic phrasing, flat rhythm and thin information.
- **Brand facts age.** Facts in the corpus and client profiles are leads. Verify them on the live client site.

## Changelog

- **1.1.0**
  - Packaged the complete knowledge base (references, 16 client profiles, 126-piece corpus, three scripts, output template). The original v1 zip held only a stub `SKILL.md`, so the skill pointed at files that did not exist.
  - Updated `SKILL.md` to the newer version: per-client fingerprints (`client-fingerprints.md`) and a client argument for `check-fingerprint.sh`.
  - Fixed a stray `$line` row in `corpus-index.md`.
  - Rewrote `plugin.json` with a version and shorter description.
  - Added a Requirements section and this README.
- **1.0.0** Stub release: `SKILL.md` and manifest only.
