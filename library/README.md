# Library

Learned topics only. One topic = one file.

> *If I cannot explain it in my own words, I have not learned it yet. Do not store it here.*

| Field | Details |
| --- | --- |
| **Purpose** | Concepts and library notes |
| **Rule** | First learn. Only after learning, store |
| **Remember** | Topics I struggle to explain are the signals that I need library |

---

## Index

| # | Section |
| :---: | --- |
| 1 | [Library Index](#library-index) |
| 2 | [Naming Convention](#naming-convention) |
| 3 | [Article Format](#article-format) |
| 4 | [Adding a New Topic](#adding-a-new-topic) |
| 5 | [Rules](#rules) |

---

## Library Index

Only learned topics are listed here. No coming soon topics.

| Topic | File | Status | Library Count |
| --- | --- | --- | --- |
| Data Modeling: Story-Based Library | [datamodeling-story_library--ansh.md](datamodeling-story_library--ansh.md) | 🔁 Revisiting | 1 |
| Delta Lake | [databricks-delta_lake--ansh.md](databricks-delta_lake--ansh.md) | 🔁 Revisiting | 1 |
| SQL Complete Cheat Sheet | [sql-complete_cheat_sheet--datawithbaraa.md](sql-complete_cheat_sheet--datawithbaraa.md) | 🔁 Revisiting | 1 |

---

## Naming Convention

**File name = Technology-Topic--Author.** Source and date go inside the file.

```text
technology-topic_name--author.md
```

1. All files stay flat inside `library/`, no technology folders
2. Technology is one word, small letters only. Example: `datamodeling`, `databricks`, `sql`
3. Separate technology and topic with hyphen `-`
4. Separate words inside topic with underscore `_`
5. Separate author with double hyphen `--`
6. No spaces, no capital letters, no source name
7. One topic = One file
8. Short file name, full title inside the file

Correct:
- `datamodeling-story_library--ansh.md`
- `databricks-delta_lake--ansh.md`
- `sql-complete_cheat_sheet--datawithbaraa.md`
- `databricks-unity_catalog--own.md`
- `pyspark-filter_select--own.md`

Wrong:
- `databricks/delta-lake.md`
- `dataModeling-storylibrary.md`
- `declarative-pipeline-youtube.md`
- `Filter Select Notes.md`

---

## Article Format

Rich markdown article, not plain text. Full explanation, no shortcuts. Sections can change based on content. Strictly follow **GitHub Flavored Markdown (GFM)** only.

1. **Metadata card:** source, author, status, link, tags as keyword chips, level, last revised, library count
2. **Story quote:** topic introduction in italic blockquote
3. **Index:** clickable table block with links to every section in the file, not a plain list. Single column up to 10 rows, after every 10 rows the next set goes side by side
4. **Architecture / flow:** if the content has one
5. **Concepts:** full explanation with tables, code blocks and GitHub alerts
6. **Example data:** sample rows if possible
7. **Interview recall:** questions in collapsible details
8. **5-Minute Library:** quick recall points
9. **My Mistakes and Doubts:** personal checklist

---

## Adding a New Topic

1. Learn the topic first
2. Explain it in my own words
3. Create one file using the naming convention
4. Add the topic to the Library Index above
5. Add the topic to the root `README.md` Library Index also
6. No coming soon topics in the Index

---

## Rules

1. Learn first, store later
2. One topic, one file
3. No copy-paste big notes, no links collection
4. No technology folders inside `library/`
5. Practice is not stored here. Practice goes in Databricks `sandbox`
6. Revise difficult topics before jumping into new topics
7. Keep notes practical and interview-focused
8. Files in English, rich markdown format, strictly GFM