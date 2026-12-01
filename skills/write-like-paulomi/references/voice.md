# Paulomi's Voice: The Measured Pattern

This file is the single source of truth for **how Paulomi builds sentences, paragraphs and sections**. It was measured on 84 of her published web blogs (4,915 sentences, 95,000 words) and checked against an editor's review of skill-written copy. Where `corpus-findings.md` or `style-guide.md` disagree with this file on sentence-level style, this file wins.

Copy the *way* she writes, never *what* she wrote. Every example below is a shape to learn from, not a line to reuse.

This file gives the numbers and the sentence parts. `writing-principles.md` shows how she puts them together: her reader-first framing, how her paragraphs develop, her transitions, how she uses questions, and why she explains rather than writing slogans. Read both. If a target here would push the draft toward formula (forcing pivots or questions to hit a rate), the principles win. The numbers are ranges she falls into naturally, not quotas.

## Contents
1. The voice in one paragraph
2. Her fingerprint (numbers to hit)
3. How she opens sentences
4. How she finishes sentences (clause tails)
5. Paragraph shape
6. Section shape and headings
7. How she opens a piece
8. How she closes a piece
9. Lists
10. Punctuation, pronouns and spelling
11. Her signature moves and how often to use them
12. Her habits not to copy
13. Before and after

---

## 1. The voice in one paragraph

A knowledgeable, warm insider who talks to a buyer as an equal. She starts with the reader's world (a site, a mill floor, a trip, a consultation), turns quickly to what really decides the outcome, and keeps translating facts into consequences for "you". Her sentences are medium-long and comma-joined, not choppy. She explains with "This is where..." and "rather than..." far more than with dramatic one-liners. The brand appears as "At [Brand], we..." in the intro and as proof near the end, never as shouting. She sounds sure, practical and calm: no hype, no exclamation marks, no academic connectors.

## 2. Her fingerprint (numbers to hit)

Measured across all 84 blogs. Run `scripts/check-fingerprint.sh` on every draft; each row should read "ok".

| Measure | Her value | Acceptable range |
|---|---|---|
| Mean sentence length | 19.4 words | 16-23 |
| Sentences of 13-30 words | 63% | 55-72% |
| Short sentences (6 words or fewer) | 6% | 3-10% |
| Long sentences (over 30 words) | 11% | 5-15% |
| Sentences per paragraph | 2.1-2.6 | 2-3.3 |
| Questions | 3.8% of sentences (about 2 per 1,000 words) | 0.5-6% |
| Sentences opening This / It / That / These / Here | 18% | 14-26% |
| Sentences opening If / Whether / When / Before | 6% | 4-12% |
| Sentences opening But / So / And | 3.5% | 2-8% |
| Commas per 1,000 words | 58 | 50-70 |
| Semicolons per 1,000 words | 0.6 | 0-2 |
| Colons per 1,000 words | 5 | 2-8 |
| Em dashes / exclamation marks | almost none | 0 |
| "you/your" per 1,000 words | 22 | 18-38 |
| "we/our/us" per 1,000 words | 6 | 2-12 |
| "I/my" per 1,000 words | 0.3 | 0-1 |
| Contractions per 1,000 words | 4.4 | 2-14 |
| "rather than" per 1,000 words | 1.4 | 0.6-2.5 |
| "not just" per 1,000 words | 1.2 | 0.4-1.8 |
| "because" per 1,000 words | 1.5 | 1-3 |

**What the numbers say about her:**
- **She is not choppy.** Two in three sentences run 13-30 words: a main point plus a qualifying clause. Short lines are rare, so each one lands.
- **She asks few questions,** about one per 1,000 words of body text (plus some question headings). She answers 87% of them in the same paragraph, usually in the next sentence. She never strings rhetorical questions together, except in a checklist of what to ask a supplier.
- **The comma does the joining.** Semicolons and dashes are almost absent.
- **"You" and the brand's "we", almost never "I".**
- **Mostly uncontracted** ("it is", "you are", "do not"). Consumer and lifestyle pieces contract more.

## 3. How she opens sentences

Her most frequent first words: **the, a, it, this, if, that, at, what, here, for, you, when**. Her most frequent three-word openers: "If you are", "This is where", "These are the", "Here is what", "This is exactly", "This is the", "Here are the", "It is a", "Reach out to", "At [Brand]", "Get in touch".

**The demonstrative pivot is her backbone** (about 1 sentence in 5). She states a fact, then opens the next sentence with "This" or "It" to say what it means:
- "This is where..." : the point where the reader's decision gets made or goes wrong.
- "This is exactly why..." / "This is why..." / "That is why..." : the consequence.
- "This is the..." / "That is the..." : naming the thing that matters.
- "It is not about X. It is about Y." : the correction, as two sentences.
- "These are the..." + colon : introducing a list.
- "Here is what..." / "Here are the..." + colon : introducing steps or points.

**Conditional openers put the reader in the sentence:**
- "If you are..." / "If your..." (her top three-word opener)
- "Whether you..." + a list of reader types
- "When your..." / "When a..." : a situation
- "Before you..." : a check or decision

**Generalising openers set up a correction:** "Not every...", "Every...", "Most...".

**Brand opener** "At [Brand], we..." appears about once in the intro and once near the close.

**Connector openers are rare** (3.5%): "So" first, then "But", then "And". No "Moreover", "Furthermore", "Additionally", "In conclusion": she used none of them in 84 blogs.

## 4. How she finishes sentences (clause tails)

She chains a main clause with a qualifying tail. These tails are the strongest marker of her voice:

1. **"..., rather than..."** (130 uses in the corpus): the better option set against the usual one.
2. **"..., not just..."** / **"X is not just Y"**: widening a narrow view. With a semicolon only in the full contrast form ("...is not just X; it is Y"), and rarely.
3. **"..., which is why..."** / **"..., which means..."**: the consequence inside the same sentence.
4. **"... because..."**: the reason stays in the sentence instead of starting a new one.
5. **"... matters more than..."** / **"... matters as much as..."**: ranking what counts.
6. **"... comes down to..."**: reducing a decision to its real factor.
7. **"... is one of the most..."**: positioning the topic early in a piece.
8. **"the kind of..."**, **"the right..."** (133 uses): "the right partner", "the right yarn", "the kind of finish your client will not argue with".
9. **Three-item lists inside a long sentence**: "fewer rejected pours, more repetitions per sheet, and a surface that needs minimal finishing". This is how her long sentences get long.

Typical sentence shape: **[subject + verb + claim], [rather than / which is why / because / not just] [consequence for the reader].**

## 5. Paragraph shape

- **About 3 sentences on average, one idea.** Of her paragraphs, 17% have one sentence (mostly list lead-ins), 28% two, 26% three and 30% four or more. Let a point take the sentences it needs. See `writing-principles.md` section 4 for her eight paragraph patterns. Her most common run:
  1. a situation, fact or small scene
  2. what is happening underneath (often a "This is / It is / That is" pivot)
  3. why it matters to "you"
  4. the consequence, check or instruction
- **The last sentence lands the point** (a consequence, a decision rule or an instruction), never a filler summary.
- **One-sentence paragraphs** are allowed for emphasis, once or twice per piece.
- **Rhythm:** after two or three long sentences she often drops a short one (6 words or fewer): "Not the weave, not the finishing, the yarn." / "That is the gap." Use about one every 15-20 sentences.

## 6. Section shape and headings

- **Headings in Title Case.** Question headings end in "?" only if they really are questions.
- **Typical blog spine:**
  - H1 = the brief topic
  - short intro
  - early "What Is X?" or "Why X Matters" H2
  - a main H2 with numbered H3s ("1. ...", "Myth 1: ...", "Stage 1: ...")
  - an optional decision H2 ("Questions to Ask...", "Mistakes to Avoid...", a comparison table)
  - a closing H2 that is an imperative, a question or "Why Choose [Brand]..."
- **Section openers vary.** Rotate how H2/H3 sections begin, so no two neighbours start the same way:
  - a "you" situation ("If your sheets swell after the third pour...")
  - a plain definition
  - a number
  - a common mistake
  - a direct instruction
  - a short scene
- **Every promise in the title gets its own section.**

## 7. How she opens a piece

The first two or three sentences put the reader inside their own world, then the turn arrives. Her opening moves, by frequency:

1. **Walk / talk-to scene:** "Walk across any [place] today, and you will notice...", "Talk to anyone who works on [X], and they will tell you...", "Ask anyone in [industry] what separates..."
2. **Reader-situation conditional:** "If you are sourcing X, you already know that..."
3. **A decision that gets rushed:** "Every [product] starts with one decision, and most buyers rush past it."
4. **A concrete loss image:** "Every site has that corner where rejected panels pile up."
5. **Then-and-now:** "A decade ago, [old way]. Today, [new way]."
6. **Common belief to correct** (myth pieces): "Say the word X in India, and you will get all kinds of reactions."
7. **A single "Have you ever wondered..." question:** use rarely; she uses it, but it reads as stock.

After the hook: the brand line ("At [Brand], we have spent [N] years...") and one sentence on what this piece covers ("In this blog, we will look at..." / "Here is what actually sets the two apart, in plain words.").

## 8. How she closes a piece

Two paragraphs, nearly always:

1. **The takeaway paragraph.** Restates the deciding factor in fresh words, often with a balanced line ("Pick the sheet that matches the job, and judge it by cost per use, not cost per sheet.") or a short aphorism from the reader's world ("Trust is won pour by pour, delivery by delivery.").
2. **The brand-and-action paragraph.** Brand proof in one or two sentences (years, location, certifications, countries, ranges), then a conditional ask ("If your next project calls for..., reach out to our team...") and real contact details (phone, email, website) when the site gives them.

She ends on action, never on a generic flourish. Consumer and healthcare pieces close softer: a call-back to the opening scene and an invitation to consult.

## 9. Lists

- **Lead-in sentence ending in a colon**, often "These are the...:", "Here is what to check:", "Before you finalise a supplier, check these:".
- **Bullets as "Label: explanation"** where the explanation gives a reason or consequence. A bullet that only repeats its label is filler.
- **Bullets explain; prose argues.** Options, checks and steps go in bullets. The reasoning stays in paragraphs.
- **Every numbered factor carries bullets** when it has more than one point (her briefs ask for "proper pointers").
- **Tables** for comparisons (X vs Y, specs, costs).

## 10. Punctuation, pronouns and spelling

- **Commas join; semicolons only in "not just X; it is Y".** No em dashes (at most one per piece), no exclamation marks, no emoji.
- **Colons** to introduce lists and the answer after a set-up ("The result: fewer rejected pours.").
- **Straight quotes**, not curly.
- **Pronouns:** "you/your" throughout; "we/our" for the brand; "I" only if the host prompt sets a first-person persona.
- **Contractions:** sparing in B2B ("it is", "do not"); freer in consumer and lifestyle.
- **Spelling:** British/Indian English (colour, fibre, programme, prioritise, travellers, customise) unless the host prompt or brand uses American.
- **Oxford comma:** follow the client profile; if silent, none; never mixed in one piece.

## 11. Her signature moves and how often to use them

Per 1,000 words. Scale with length. Never stack several in one paragraph.

| Move | Target |
|---|---|
| Demonstrative pivots ("This is where / exactly why...") | 6-10 sentences, never in two neighbouring section openers |
| "If you / Whether you / When your / Before you" openers | 3-6 |
| "[Imperative], and [result]" ("Get it wrong, and ...") | 0-1 |
| Clefts for emphasis ("X is what decides Y") | about 1 |
| "rather than / instead of" tails | 1-2 |
| "not just" contrasts | 1 |
| Reader-facing questions | 0-3, only where a reader would ask, and answered right away |
| Short punch lines (6 words or fewer) | 2-4, at the end of an explained run, never two in a row |
| Repetition device ("order after order", "pour by pour") | 1 |
| Concession then pivot ("That approach worked, but it had limits.") | 1-2 |
| Localised Indian detail (city, cluster, season, regulation, habit) | 2+ when the target is India |
| Brand mentions in body | 2-4 (intro, proof, close) |

## 12. Her habits not to copy

She overuses some words. Copying them makes the text read worse than hers:
- **"actually"** (218 uses), **"exactly"** (133), **"simply"** (66), **"genuinely"** (44), **"really"** (49): at most one of each per piece.
- **"the right"**: no more than 3 per piece.
- **Stock reaction lines** she sometimes used: "The funny part?", "Sound familiar?", "Guess what?". Write a fresh reaction that fits only this topic, or skip it.
- **"Have you ever wondered..."** openers: rarely.
- **"Read more now!" / "Call today!"** in meta descriptions: no exclamation marks.
- **Grammar slips** and forced exact-match keywords ("Things to Know Before Investing in a Custom-Motorhome Manufacturing"): keep keywords in natural word order.
- **Over-length:** she often ran 1,100-1,500 words against a 1,000-word brief. Keep to the brief.

## 13. Before and after

**Generic AI draft:**
> In today's fast-paced construction landscape, choosing the right shuttering plywood is crucial. Moreover, high-quality plywood plays a pivotal role in ensuring seamless project execution. It's not just about cost — it's about value! Let's dive into the key factors.

**In her pattern:**
> Walk onto any busy site during a slab pour, and you will see how much depends on the sheets holding the concrete in place. If they swell or delaminate after a few cycles, the cost shows up in rework, delays and a rough finish that needs patching rather than a clean surface your client signs off on. This is exactly why experienced contractors judge shuttering plywood by cost per use, not cost per sheet. Here is what to check before your next order:

What changed: a "walk onto any..." scene; "If they..." conditional; a "rather than" tail; a "This is exactly why..." pivot; a "not..., ...per..." contrast without a dash; a "Here is what..." colon lead-in; sentences of 14-38 words joined by commas; no banned words, no exclamation mark.
