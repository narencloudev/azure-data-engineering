# My Revision

| Field | Details |
| --- | --- |
| **Purpose** | Strengthen what I already know. Do not jump into random new topics |
| **Rule** | First learn. Only after learning, store. Never store before learning |
| **Remember** | Topics I struggle to explain are the signals that I need revision |
| **Philosophy** | Learn -> Understand -> Practise -> Explain -> Store -> Revise |

> *The goal is not to collect notes. The goal is to become confident in explaining and implementing what I learn.*

---

## Repo Structure

Create a folder only when I learn that technology. No empty folders.

```text
my-revision/
    README.md
    data-modeling/
        data-modeling-story-revision--own.md
    databricks/
        declarative-pipeline--own.md
    sql/
        joins--own.md
    pyspark/
        filter-select--own.md
    projects/
        customer-pipeline-project/
            README.md
```

---

## Index

Only learned topics are listed here. No coming soon topics.

### Data Modeling

| Topic | File | Status | Revision Count |
| --- | --- | --- | --- |
| Story-Based Revision | [data-modeling-story-revision--own.md](data-modeling/data-modeling-story-revision--own.md) | Revisiting | 1 |

---

## Naming Convention

**File name = Topic + Author.** Source and date go inside the file.

1. Small letters only
2. Separate words with hyphen `-`
3. Separate topic and author with double hyphen `--`
4. No spaces, no source name
5. One topic = One file

Correct:
- `data-modeling/data-modeling-story-revision--own.md`
- `databricks/declarative-pipeline--own.md`
- `sql/window-functions--own.md`
- `pyspark/filter-select--own.md`

Wrong:
- `declarative-pipeline-youtube.md`
- `sql-joins-medium-notes.md`
- `Filter Select Notes.md`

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

## Revision Article Format

Rich markdown article, not plain text. Full explanation, no shortcuts. Sections can change based on content.

1. **Metadata card:** source, author, status, link, tags, level, last revised, revision count
2. **Story quote:** topic introduction in italic blockquote
3. **Architecture / flow:** if the content has one
4. **Concepts:** full explanation with tables, code blocks and warnings
5. **Example data:** sample rows if possible
6. **Interview recall:** questions in collapsible details
7. **5-Minute Revision:** quick recall points
8. **My Mistakes and Doubts:** personal checklist

---

## Topic File Template

```markdown
# Topic Name

| Field | Details |
| --- | --- |
| **Source** | YouTube / Medium / ChatGPT / Documentation |
| **Author** | Author Name |
| **Learned** | YYYY-MM-DD |
| **Status** | Learned / Completed / Revisiting |

## What
Explain the concept in 2 lines, in my own words.

## Why / When
- Why do we use it in a real job?
- When should I use it?
- When should I not use it?

## How
One small code example only.

## Interview Answer
2 lines, how I would answer in an interview.
```

---

## Project Template

Path: `projects/project-name/README.md`

```markdown
# Project Name

| Field | Details |
| --- | --- |
| **Source** | YouTube / Medium / ChatGPT / Documentation |
| **Author** | Author Name |
| **Learned** | YYYY-MM-DD |
| **Technology** | SQL, PySpark, Databricks |

## What I Built
Explain what I built in 2-3 lines.

## What I Learned
- Point 1
- Point 2
- Point 3

## How It Works
Bronze -> Silver -> Gold

## Code / Link
My code link or a small code example.
```

---

## My Rules

1. Learn first, store later
2. One topic, one file
3. No copy-paste big notes, no links collection
4. No empty folders
5. If I cannot explain it in my own words, I have not learned it yet. Do not store it
6. Revise difficult topics before jumping into new topics
7. Keep notes practical and interview-focused
8. Files in English, rich markdown format
9. Chat in Roman Telugu, files in English