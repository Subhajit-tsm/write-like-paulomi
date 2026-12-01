# SEO Rules

How keywords, metas, headings and links work in her pieces. `scripts/qa-check.sh` checks most of this.

## 1. From a one-line topic to keywords

A team member often sends only a topic ("UTW - shuttering ply sizes blog"). Build the keywords before writing:

1. **Focus keyword.** Take the 2-5-word search phrase at the core of the topic, then confirm with a search that real pages rank for it. If they do not, use the phrasing that does rank.
2. **Secondary keywords (1-3).** Take them from what the search results show, not from guesswork:
   - "[keyword] manufacturer in India" for B2B clients; it appears in 30 of her 84 briefs
   - "[keyword] in [city]" for local clients (Kolkata schools, a Gurugram clinic)
   - a buyer-intent or "People also ask" phrasing
3. **Semantic terms.** List the related words the top results use (for shuttering ply: formwork, pours, de-shuttering, phenolic film, BWP, IS:4990). Covering these matters more than repeating the focus keyword.
4. **Coverage map (the long tail).** A reader who searches the focus keyword also has a dozen neighbouring questions, and each one is a query your piece can win or lose. Build the map from "People also ask", related searches, autocomplete and the headings of the top 5 pages. Then list every sub-question under these heads, skipping any that do not apply:
   - what it is, how it works and what is involved (the steps, the process, the duration)
   - why people choose it (the reader's own reasons)
   - the types, variants, techniques, sizes or quantities, and how to choose between them
   - cost and what drives it
   - X versus Y comparisons and alternatives
   - risks, limits and myths
   - care, aftercare, maintenance or recovery
   - substitutions and "can I..." questions

   Mark each item **core** (its own developed H2 or H3), **compact** (a table row or one short bullet) or **FAQ** (a 40-70-word answer). Aim to touch 10-15 of these queries in a 1,000-word piece. The body stays deep on the core items, and the compact layer and the FAQs carry the breadth.

State every keyword you inferred in the hand-over note.

## 2. Keyword placement

- **Focus keyword:**
  - Use it in the meta title, the meta description (required by her briefs), the first 100 words, at least one H2 or H3 and the closing section.
  - Use it 4-8 times per 1,000 words of body.
  - Put it in the H1 when the brief topic contains it. Her H1 keeps the brief topic, so when the topic does not contain the keyword, the meta title and the first H2 must carry it.
- **Natural grammar always.** Write "a sensor distributor in Dubai", not "sensor distributor Dubai". The QA gate counts the natural form, because connecting words (in, the, for, of, near) between the keyword's words are allowed.
- **Secondary keywords:** use each 1-3 times, usually in an H2 or H3, the brand section and the close.
- **Bold** the focus keyword at its key mentions (once or twice).

## 3. Metas

- **Meta title:** 50-60 characters, with the keyword near the front. Two patterns that work:
  - "[Keyword] for [Use] | [Brand]"
  - an outcome-led promise or question
- **Meta description:** 140-160 characters, containing the focus keyword. Give one benefit and one specific detail, and close on a verb ("Read the guide.", "Book a consultation."). No exclamation mark.
- The meta title does not have to match the H1.

## 4. Headings

- **H1:** exactly one.
- **H2:** for major sections. They are plain-spoken claims or questions in Title Case that say what the section gives the reader. About one H2 in six is a question.
- **H3:** for items, with numbered H3s for factors, steps and signs.
- **H4:** at least once in a blog where it fits naturally (her briefs ask for H1-H4), usually for sub-points of a numbered factor.
- **No clever headings that hide the topic.** Search engines and AI overviews read headings.

## 5. Answer-first section (for featured snippets and AI overviews)

The first H2 after the intro answers the core query in 2-4 sentences, starting with the answer rather than a preamble. This is the one place in a piece where she defines early: the definition follows the reader-first intro, it does not replace it.

### Built for answer engines

Google's "People also ask" and AI answer engines lift short, self-contained answers, so give them a format they can lift without losing her voice:
- Make at least 2-3 H2s or H3s questions the reader would really type ("How much yarn do I need for a pair of socks?"). Answer in the first 1-2 sentences (about 40-60 words), then develop it in her usual paragraphs.
- Add one comparison table wherever the topic has options (types, sizes, X versus Y, procedures). Use 4-8 rows and 3-4 columns, and end with a "best for" or "choose this when" row.
- Put options and steps in "Label: explanation" lists.
- Cite one authoritative source in the text (a regulator, a standards body, a manufacturer sheet). A traceable fact is what makes an answer engine trust the passage.
- Keep what the brand-led drafts already do well: brand credibility in the intro and a specific call to action in the close. Breadth must never push these out.

## 6. Links

- Link the first natural mention of the focus keyword to the client's most relevant page (product, service or collection). Find that page during research.
- Add 1-2 more internal links to related client pages if they exist.
- Link to outside sources only if they are authoritative (standards bodies, regulators) and the client allows outbound links. Otherwise cite them in the sources list for the editor.

## 7. FAQs

Add an FAQ block to every informational blog (how-to, guide, cost, comparison, health or product explainer) unless the brief says not to. Skip it for press releases, features, LinkedIn articles and web pages.

- **Count:** 5-8 questions.
- **Which questions:** the "FAQ" and "compact" items from the coverage map that the body does not already answer: alternatives, the full range of risks or limits, cost and timing, aftercare, "can I..." questions. Do not repeat a body section.
- **Answer shape:** the answer comes in the first sentence, then one supporting detail. About 40-70 words each, with no filler.
- **Format:** numbered questions, not "Q1:".
- **Word count:** `qa-check.sh` stops counting the body at the FAQ heading, so FAQs sit outside the 1,000-word cap. That is where the long tail goes.

## 8. Helpful-content signals

- Specific detail a generic writer would not know, taken from research and the client site.
- Clear brand identity and real contact details in the close.
- First-hand lines only where the client's site or profile supports them. Never invent experience, clients or figures.
