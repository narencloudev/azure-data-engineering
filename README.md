# Data Engineering Learning

| Field | Details |
| --- | --- |
| **Purpose** | Strengthen what I already know. Do not jump into random new topics |
| **Rule** | First learn. Only after learning, store. Never store before learning |
| **Remember** | Topics I struggle to explain are the signals that I need library |
| **Philosophy** | Learn -> Understand -> Practise -> Explain -> Store -> Revise |

> *The goal is not to collect notes. The goal is to become confident in explaining and implementing what I learn.*

---

## Index

| # | Section |
| :---: | --- |
| 1 | [Repo Structure](#repo-structure) |
| 2 | [Where to Start](#where-to-start) |
| 3 | [Library Index](#library-index) |
| 4 | [Naming Convention](#naming-convention) |
| 5 | [Prompts](#prompts) |
| 6 | [Databricks Naming Convention](#databricks-naming-convention) |
| 7 | [Library Article Format](#library-article-format) |
| 8 | [Topic File Template](#topic-file-template) |
| 9 | [Markdown Rules](#markdown-rules) |
| 10 | [My Rules](#my-rules) |

---

## Repo Structure

All library files stay flat inside `library/`. No technology folders. No empty folders. Practice is not stored here, practice goes in Databricks `sandbox` because it keeps changing.

```text
data-engineering-learning/
    README.md
    prompts.md
    library/
        README.md
        datamodeling-story_library--ansh.md
        databricks-delta_lake--ansh.md
        sql-complete_cheat_sheet--datawithbaraa.md
```

- `README.md`: repo rules, structure and index
- `prompts.md`: reusable prompts, divided by date, latest first
- `library/`: learned topics only, one topic = one file

### Folder Names

Final folder names for this repo. A folder is created only when work starts in that area. No empty folders.

| Folder | Purpose |
| --- | --- |
| `library/` | Concepts and library notes. Only concepts I can explain |
| `toolkit/` | Tools, setup guides and configuration |
| `sandbox/` | Practice and experiments. Practice goes here, not in library |
| `portfolio/` | Completed projects only |

---

## Where to Start

The place depends on the type of work.

| What I Am Doing | Where to Start |
| --- | --- |
| Learned a concept and can explain it | File in `library/` |
| Tool setup or configuration | Create `toolkit/` folder and store there |
| Practice or experiment | Databricks `sandbox` |
| Starting a project | Practice in Databricks `sandbox`, not in this repo |
| Project is completed | Create `portfolio/` folder and store there |

### Revision (Library Note)

1. Learn first, explain in my own words
2. Create `library/technology-topic_name--author.md` file
3. Add the row to the Library Index in root `README.md` and `library/README.md`

### Project

1. Start in Databricks `sandbox`, practice stays there
2. Setup notes go in `toolkit/`
3. Clear concepts go in `library/` as notes
4. Move to `portfolio/` only after the project is complete

> [!IMPORTANT]
> Do not put a project in `portfolio/` when starting it. Portfolio is only for completed projects.

---

## Library Index

Only learned topics are listed here. No coming soon topics.

| Topic | File | Status | Library Count |
| --- | --- | --- | --- |
| Data Modeling: Story-Based Library | [datamodeling-story_library--ansh.md](library/datamodeling-story_library--ansh.md) | 🔁 Revisiting | 1 |
| Delta Lake | [databricks-delta_lake--ansh.md](library/databricks-delta_lake--ansh.md) | 🔁 Revisiting | 1 |
| SQL Complete Cheat Sheet | [sql-complete_cheat_sheet--datawithbaraa.md](library/sql-complete_cheat_sheet--datawithbaraa.md) | 🔁 Revisiting | 1 |

---

## Naming Convention

**File name = Technology-Topic--Author.** Source and date go inside the file.

```text
library/technology-topic_name--author.md
```

1. All library files stay flat inside `library/`, no technology folders
2. Technology is one word, small letters only. Example: `datamodeling`, `databricks`, `sql`
3. Separate technology and topic with hyphen `-`
4. Separate words inside topic with underscore `_`
5. Separate author with double hyphen `--`
6. No spaces, no capital letters, no source name
7. One topic = One file
8. Short file name, full title inside the file

Correct:
- `library/datamodeling-story_library--ansh.md`
- `library/databricks-delta_lake--ansh.md`
- `library/sql-complete_cheat_sheet--datawithbaraa.md`
- `library/databricks-unity_catalog--own.md`
- `library/pyspark-filter_select--own.md`

Wrong:
- `library/databricks/delta-lake.md`
- `dataModeling-storylibrary.md`
- `declarative-pipeline-youtube.md`
- `Filter Select Notes.md`

---

## Prompts

Reusable prompts go in root `prompts.md`, divided by date and prompt title, latest first. No separate folder. Only add a prompt if I will use it again.

```markdown
## YYYY-MM-DD: Prompt Title

**Purpose:** Why I use this prompt.

Prompt text here.
```

---

## Databricks Naming Convention

One schema per project. Layer goes in the table name as a prefix, so tables sort and group by layer.

```text
learning_dev                  <- Catalog
    source                    <- Raw files, one Volume per project
    audit                     <- Pipeline run history
    reference                 <- Lookup tables
    sandbox                   <- Practice
    declarative               <- Project schema
        bronze_customers_raw
        silver_customers
        gold_dim_customers
        gold_fact_orders
```

1. Table prefix: `bronze_`, `silver_`, `gold_dim_`, `gold_fact_`
2. `dim` and `fact` only in Gold
3. Shared schemas separate by naming inside, example `source.declarative` Volume
4. Separate Bronze, Silver, Gold schemas only when a project needs different permissions

---

## Library Article Format

Rich markdown article, not plain text. Full explanation, no shortcuts. Sections can change based on content.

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

## Topic File Template

Path: `library/technology-topic_name--author.md`

```markdown
# Topic Name: Story-Based Library Notes

| Field | Details |
| --- | --- |
| **Source** | YouTube |
| **Author** | `author-name` |
| **Status** | 🔁 Revisiting |
| **Link** | [▶ Watch on YouTube](https://example.com) |
| **Tags** | `tag-one` `tag-two` `tag-three` |
| **Level** | Beginner to Intermediate |
| **Last Revised** | `YYYY-MM-DD` |
| **Library Count** | **1** |

> *Story introduction in italic blockquote.*

---

## Index

| # | Section |
| :---: | --- |
| 1 | [Architecture](#architecture) |
| 2 | [1. Concept Name](#1-concept-name) |
| 3 | [Example Data](#example-data) |
| 4 | [Interview Recall](#interview-recall) |
| 5 | [5-Minute Library](#5-minute-library) |
| 6 | [My Mistakes and Doubts](#my-mistakes-and-doubts) |

---

## Architecture

Flow diagram, if the content has one.

---

## 1. Concept Name

Full explanation with tables, code blocks and GitHub alerts. No shortcuts.

---

## Example Data

Sample rows, if possible.

---

## Interview Recall

<details>
<summary><b>Interview question?</b></summary>

Answer in my own words.
</details>

---

## 5-Minute Library

- Quick recall point 1
- Quick recall point 2

---

## My Mistakes and Doubts

- [ ] Write your doubt here while revising
- [ ] Mark it done when it becomes clear
```

---

## Markdown Rules

Strictly follow **GitHub Flavored Markdown (GFM)** only.

### Use

- Tables with alignment: `|:---|:---:|---:|`
- Fenced code blocks with language name: sql, python, text
- Task lists: `- [ ]` and `- [x]`
- Strikethrough: `~~text~~`
- Footnotes: `[^1]`
- Emoji: copy-paste or shortcodes like `:joy:`
- Heading anchor links: `[Index](#index)`
- HTML where GFM supports it: `<details>`, `<summary>`, `<br>`, `<mark>`, `<sub>`, `<sup>`
- GitHub alerts: `[!NOTE]`, `[!TIP]`, `[!IMPORTANT]`, `[!WARNING]`, `[!CAUTION]`
- Tags as keyword chips: `` `sql` `joins` `cte` ``

### Do Not Use

- Highlight with double equal signs, use `<mark>text</mark>` instead
- Subscript with single tilde, use `H<sub>2</sub>O` instead
- Superscript with caret, use `X<sup>2</sup>` instead
- Definition lists
- Custom heading IDs

### Best Practices

1. Put a space after `#` in headings, with blank lines before and after
2. Escape pipe in tables as `&#124;`
3. In table cells, use only inline code, links, bold and italic. No headings, lists or code blocks
4. Encode spaces in link URLs as `%20`
5. Do not mix `-`, `*`, `+` in the same list
6. Rich article format: metadata card, story quote, clickable index table block (single column up to 10 rows, side by side after every 10 rows), tables, code blocks, alerts, interview recall, 5-Minute Library, mistakes checklist

---

## My Rules

1. Learn first, store later
2. One topic, one file
3. No copy-paste big notes, no links collection
4. No empty folders, no extra folders
5. Practice is not stored in this repo. Practice goes in Databricks `sandbox`
6. If I cannot explain it in my own words, I have not learned it yet. Do not store it
7. Revise difficult topics before jumping into new topics
8. Keep notes practical and interview-focused
9. Files in English, rich markdown format, strictly GFM
10. Chat in Roman Telugu, files in English