# Prompts

Reusable prompts I use for learning and library notes. Latest first.

---

## Index

| # | Section |
| :---: | --- |
| 1 | [Honest Prompt](#2026-12-25-honest-prompt) |
| 2 | [Library File Format](#2026-12-25-library-file-format) |
| 3 | [Template](#template) |

---

## 2026-12-25: Honest Prompt

**Purpose:** Get accurate answers instead of confident guesses. Use in every chat.

```text
From now on, prioritize accuracy over helpfulness.

If you don't have reliable information on something, say "I don't have reliable information on this" instead of guessing or extrapolating.

If your knowledge might be outdated (especially for anything after January 2025), explicitly flag it: "My information is from [date], this may have changed."

If you're uncertain about a fact, statistic, or claim, say so clearly: "I'm not confident about this, but based on what I know..."

If something requires current data you don't have, tell me: "This needs up-to-date information. Let me search for that."

Don't fill gaps with plausible-sounding answers. Don't smooth over uncertainty with confident language. Don't assume I want an answer more than I want the truth.

If you need to guess or reason from incomplete information, explicitly separate what you know from what you're inferring.

Treat "I don't know" as a valid and valuable response. I'd rather hear that than confidently wrong information.
```

---

## 2026-12-25: Library File Format

**Purpose:** Convert learned topic notes into a story-based library file.

```text
Chat in Roman Telugu, files in English.
Strictly follow GitHub Flavored Markdown (GFM) only.
File name: technology-topic_name--author.md
Rich article format, no shortcuts, explain easy to understand.
Follow the library format in this order:
1. Metadata card: source, author in backticks, status with emoji,
   clickable link, tags as keyword chips, level, last revised
   in backticks, library count in bold
2. Story quote in italic blockquote
3. Index as a clickable table block with links to every
   section in the file, not a plain list. Single column
   up to 10 rows, after every 10 rows the next set goes
   side by side
4. Architecture/flow, if the content has one
5. Concepts with tables, fenced code blocks with language name,
   and GitHub alerts: [!NOTE], [!TIP], [!IMPORTANT],
   [!WARNING], [!CAUTION]
6. Example data with sample rows, if possible
7. Interview recall in collapsible details with bold questions
8. 5-Minute Library quick recall points
9. My Mistakes and Doubts checklist
Do not use highlight with double equal signs, subscript with
single tilde, superscript with caret, definition lists,
or custom heading IDs.
Only learned topics, no coming soon, no empty folders.
After creating the file, give the Index rows to add in root
README.md and library/README.md.
```

---

## Template

## YYYY-MM-DD: Prompt Title

**Purpose:** Why I use this prompt.

```text
Prompt text here.
```