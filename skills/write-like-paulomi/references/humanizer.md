# Humanizer Pass (Paulomi Edition)

Run this on every finished draft, after writing and before the fingerprint check. It removes the patterns that make copy read as AI-generated, while **keeping** the moves that are genuinely Paulomi's.

Adapted from the open-source "humanizer" skill by Siqi Chen (MIT licence), which is based on Wikipedia's "Signs of AI writing" guide. The generic humanizer's rules were reconciled with her measured style (see the table in section 1).

## 1. Where her style overrides the generic humanizer

A generic humanizer would strip some of her real habits. Keep these, within the caps:

| Generic humanizer says | Paulomi does | Rule here |
|---|---|---|
| Remove "not just X; it is Y" (negative parallelism) | Uses "not just" about 1.2 times per 1,000 words | Keep 1 per 1,000 words, at most 2 per piece. Never two in one section. |
| Use sentence case in headings | Title Case headings | Keep Title Case. |
| Avoid "Label: explanation" bullet lists | Her briefs ask for "proper pointers"; she uses labelled bullets | Keep labelled bullets, but every explanation must add a reason or consequence. No bold-label lists where prose would do. |
| Avoid groups of three | Uses three-item lists inside long sentences | Keep, but no more than one triplet per paragraph and not in every paragraph. |
| Add "I", opinions, mess | Writes as "you" + brand "we", calm and certain | Do not add "I" unless a host prompt sets a persona. Add soul through specifics, scenes and a clear point of view, not through first person. |
| Use short punchy sentences | Mostly 13-30 words, comma-joined | Keep her rhythm: short lines only about 1 in 15-20 sentences. |

## 2. What to find and fix

Read the draft once for each group. Fix every hit.

### A. Inflated significance and puffery
- **Watch for:** "stands as", "serves as", "is a testament to", "plays a pivotal/crucial/vital role", "underscores", "marks a shift", "evolving landscape", "indelible", "deeply rooted", "world-class", "best-in-class", "unparalleled", "cutting-edge", "state-of-the-art", "game-changer", "revolutionary", "nestled", "vibrant", "boasts", "renowned", "breathtaking", "stunning".
- **Fix:** say the plain thing with "is", "has" or a number. "United Timber Works is IS:4990 certified" instead of "stands as a testament to quality".

### B. AI vocabulary
- **Cut or replace:** delve, landscape (abstract), realm, tapestry, intricate, interplay, seamless, robust, leverage (verb), elevate, unlock, empower, foster, garner, showcase, highlight (verb), underscore, enhance, align with, navigate (abstract), holistic, synergy, paramount, myriad, plethora, embark, journey (abstract), ever-evolving, fast-paced, cornerstone.
- **Connectors she never uses:** Moreover, Furthermore, Additionally, In conclusion, It is important to note, It is worth noting, In today's world, Let's dive in, Let's explore.

### C. Empty "-ing" tails
- Sentences ending in "..., ensuring...", "..., highlighting...", "..., reflecting...", "..., contributing to...", "..., making it ideal for...".
- **Fix:** turn the tail into one of her real tails ("..., which means...", "..., rather than...", "... because...") with a concrete consequence, or cut it.

### D. Vague authority
- "Experts say", "Studies show", "Industry reports suggest", "Many believe".
- **Fix:** name the source (BIS, ASTM, a ministry, a named study) or turn it into an observation from the brand's experience ("Contractors we supply tell us...", only if true).

### E. Formula overuse
- More than one teaching formula ("Here is the trick", "This is the part most people miss", "A worked example makes it clear").
- More than two balanced-antithesis lines per piece.
- Stock reaction lines: "Sound familiar?", "Guess what?", "The funny part?", "The best part?", "But here's the thing".
- "From X to Y" false ranges ("from the mill floor to the boardroom").
- Synonym cycling: the same thing called three different names in three sentences. Pick one term and keep it.

### F. Symmetry and sameness
- Three paragraphs in a row with the same length or the same first word.
- Every section opening with the same beat (problem, fact, takeaway).
- Every bullet the same length and shape.
- **Fix:** vary as voice.md section 6 describes. Real writing is a little uneven.

### G. Chatbot residue
- "Certainly", "Great question", "I hope this helps", "Let me know if...", "Here is a blog on...", "As an AI...", knowledge-cutoff hedges ("As of my last update", "While details are limited").
- **Fix:** delete.

### H. Hedging and filler
- "could potentially", "it may be argued", "in order to" (use "to"), "due to the fact that" (use "because"), "at this point in time" (use "now"), "has the ability to" (use "can").

### I. Generic endings
- "The future looks bright", "Exciting times lie ahead", "at the heart of your success", "take your business to the next level", "Your journey starts here".
- **Fix:** end on her two-paragraph close: the deciding factor, then the brand proof and a concrete action with real contact details.

### K. Slogan drift and compressed explanation
The most common way skill-written copy fails to sound like her: every idea turns into a polished one-liner, and the explaining disappears.
- **Watch for:**
  - Paragraphs of one or two short sentences that state a conclusion with no reason.
  - Two short punch lines in a row.
  - More than two "not X, but Y" or "It is not X. It is Y." lines.
  - Semicolon contrasts.
  - Symmetrical pairs ("Cheap sheets crack. Good sheets last.") in more than two places.
  - Three-part parallel sentences in neighbouring paragraphs.
  - A section that ends on an aphorism instead of a consequence.
- **Fix:** rebuild the paragraph with `writing-principles.md` section 4 (situation, what happens, why it matters, what to do). For a technical point, cover the four steps in section 9: what it means, how it affects things, what goes wrong, what to check. Keep at most one memorable line per section, after the explanation.

### L. Formula transitions and forced questions
- **Watch for:**
  - Sections opening with "Here is what you need to know", "Here is where things get interesting", "The trick is", "A worked example makes it clear", "This is where most businesses go wrong", "Let us dive in" or "Let's get into it".
  - Two neighbouring sections that open with the same frame.
  - Questions added to hit a count, or questions left unanswered.
- **Fix:** open the section from the reader's situation or from something the previous paragraph raised (`writing-principles.md` section 7). Answer every question in the next sentence, or turn it into a statement.

### M. Unsupported brand claims
- **Watch for:**
  - "We have helped hundreds of ...", "our clients tell us ...", "our experts ..." with no source.
  - "Leading" or "best" with no fact next to it.
  - A brand line in every section.
- **Fix:** keep only claims found in the client profile, the client's site or the research. Otherwise cut the claim or mark it `[CONFIRM: ...]`. Keep to 2-4 brand mentions per piece.

### J. Mechanical formatting
- Em dashes (keep at most one per piece; convert the rest to commas or colons).
- Exclamation marks (none, except MCB ad lines).
- Emoji (none).
- Curly quotes (use straight quotes).
- Bold scattered through body text (only on bullet labels, if at all).
- Over-uniform hyphenation of common pairs (high-quality, long-term, data-driven): leave her natural mix, do not force every pair.

## 3. Add a pulse, her way

Removing tells is half the job; sterile copy also reads as AI. Paulomi's copy feels human because of:
- **A real scene** in the first two sentences (a site, a mill, a highway, a clinic visit) that only fits this topic.
- **A clear view:** she says what matters more and what to choose ("judge it by cost per use, not cost per sheet").
- **Specifics:** a number, a standard, a city, a range name, a season.
- **Honesty:** she admits limits ("That approach worked, but it had limits.", "No amount of careful handling can compensate for a weak core.").
- **A plain-spoken aside:** "in plain words", "give this ten minutes".

## 4. The two-question audit (do this last)

After fixing everything above:

1. Ask: **"What makes this still read as AI-generated?"** List the remaining tells in two or three bullets (for yourself, not in the delivered piece). Check especially for slogan drift: read only the last sentence of each paragraph. If those sentences read like a list of taglines, the paragraphs need developing.
2. Ask: **"Now make it read like Paulomi wrote it."** Revise those spots.

Then read the opening and the closing aloud. They should sound like one calm, sure person talking to a buyer.

## 5. Run the scripts

```bash
bash scripts/ai-tells.sh draft.md
bash scripts/check-fingerprint.sh draft.md
```

`ai-tells.sh` counts banned words, connectors, stock lines, dashes, exclamation marks, curly quotes and her over-used intensifiers. Every row should read "ok". `check-fingerprint.sh` compares sentence rhythm against her measured numbers. Fix every LOW, HIGH or FIX and re-run until clean.
