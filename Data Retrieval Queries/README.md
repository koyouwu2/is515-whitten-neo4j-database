# Neo4j Data Retrieval Queries & Results

**IS 515 — Group 3 | Whitten Collection of Amazonian Ecuador Cultural Artifacts**

## Overview

This folder contains the **five Cypher data retrieval queries** and their supporting results for our Neo4j graph database project.

The queries demonstrate how the database retrieves artifact metadata, explores relationships among entities, identifies shared materials across artifact classifications, and performs aggregation to verify relationship counts.

The graph database represents **30 selected artifacts** using four node types:

- `Artifact`
- `Artist`
- `Material`
- `ManufacturingProcess`

The three relationship types are `CREATES`, `MADE_OF`, and `UNDERGOES`.

## 1. Cypher Query File

**File:** `00_Data_Retrieval_Queries.cypher`

This file contains the Cypher commands corresponding to five natural-language retrieval questions.

| Query | Retrieval Question | Main Technique |
|---|---|---|
| Query 1 | Which artists, materials, and manufacturing processes are associated with each artifact? | `MATCH`, `OPTIONAL MATCH` |
| Query 2 | What descriptive information is recorded for each artifact? | Property retrieval |
| Query 3 | What relationships connect artists, artifacts, materials, and manufacturing processes? | Relationship traversal |
| Query 4 | Which artifacts from different classifications share the same materials? | Shared-material matching, `WHERE` |
| Query 5 | How many relationships of each type are recorded in the database? | `COUNT()` aggregation |

Together, these queries support the exploration, comparison, and verification of collection records through Neo4j.

## 2. Query Results and Supporting Files

This folder contains **one Cypher script, two CSV result files, and seven PNG visualizations or result screenshots**.

### Query 1 — Artifact Entity Associations

**Research Question:** Which artists, materials, and manufacturing processes are associated with each artifact?

**File:**

`Q1_Figure_1_Artifact_Entity_Associations.png`

This visualization demonstrates how artifact nodes connect to their documented artists, materials, and manufacturing processes.

The query uses `OPTIONAL MATCH` to preserve artifacts in the results even when some associated information is unavailable.

### Query 2 — Artifact Descriptive Metadata

**Research Question:** What descriptive information is recorded for each artifact?

**File:**

`Q2_Table_2_Artifact_Descriptive_Metadata.csv`

This CSV contains the descriptive metadata retrieved for the 30 selected artifacts.

The results include the following properties:

- Artifact identifier
- Title
- Classification
- Artifact date
- Culture
- Geographic location
- Current location
- Museum source URL
- Material source labels
- Manufacturing-process source labels
- Maker source label

The CSV provides a structured output that can be opened in Excel or another spreadsheet application for further inspection.

### Query 3 — Graph Relationships

**Research Question:** What relationships connect artists, artifacts, materials, and manufacturing processes?

**Files:**

| File | Description |
|---|---|
| `Q3_Figure_3.1_Artist_Artifact_Relationships.png` | Visualization of `CREATES` relationships |
| `Q3_Figure_3.2_Artifact_Material_Relationships.png` | Visualization of `MADE_OF` relationships |
| `Q3_Figure_3.3_Artifact_Manufacturing_Process_Relationships.png` | Visualization of `UNDERGOES` relationships |

These visualizations demonstrate how the three relationship types connect the four node categories in the graph database.

### Query 4 — Shared Materials Across Classifications

**Research Question:** Which artifacts from different classifications share the same materials?

**File:**

`Q4_Table_4_Shared_Materials_Across_Classifications.csv`

This CSV contains the results of a Cypher query that identifies artifacts belonging to different classifications but connected to the same material nodes.

The result includes:

- First artifact title
- First artifact classification
- Second artifact title
- Second artifact classification
- Shared material catalog label

This query demonstrates how graph databases can reveal relationships among museum objects that belong to different artifact categories.

**Note:** The query may return both directions of an artifact pair because the original matching conditions do not explicitly eliminate reversed pairs.

### Query 5 — Relationship Count Verification

**Research Question:** How many relationships of each type are recorded in the database?

**Files:**

| File | Description |
|---|---|
| `Q5_Table_5.1_CREATES_Relationship_Count.png` | Count results for `CREATES` relationships |
| `Q5_Table_5.2_MADE_OF_Relationship_Count.png` | Count results for `MADE_OF` relationships |
| `Q5_Table_5.3_UNDERGOES_Relationship_Count.png` | Count results for `UNDERGOES` relationships |

The query uses the Cypher `COUNT()` aggregation function to compare the actual relationship counts with the expected counts from the prepared CSV dataset.

## 3. Relationship Count Verification

The results documented in Query 5 are:

| Relationship Type | Actual Count | Expected Count |
|---|---:|---:|
| `CREATES` | 8 | 8 |
| `MADE_OF` | 45 | 45 |
| `UNDERGOES` | 70 | 70 |
| **Total** | **123** | **123** |

The actual counts match the expected values from the prepared relationship CSV files.

This provides evidence that the three types of relationships were successfully created in the Neo4j database.

## 4. Folder Contents

The complete folder contains the following files:

```text
Data Retrieval Queries/
│
├── 00_Data_Retrieval_Queries.cypher
│
├── Q1_Figure_1_Artifact_Entity_Associations.png
│
├── Q2_Table_2_Artifact_Descriptive_Metadata.csv
│
├── Q3_Figure_3.1_Artist_Artifact_Relationships.png
├── Q3_Figure_3.2_Artifact_Material_Relationships.png
├── Q3_Figure_3.3_Artifact_Manufacturing_Process_Relationships.png
│
├── Q4_Table_4_Shared_Materials_Across_Classifications.csv
│
├── Q5_Table_5.1_CREATES_Relationship_Count.png
├── Q5_Table_5.2_MADE_OF_Relationship_Count.png
├── Q5_Table_5.3_UNDERGOES_Relationship_Count.png
│
└── README.md
```

## 5. Running the Cypher Queries

To reproduce the retrieval results:

1. Set up the Neo4j database using the seven CSV files available in the main project repository.
2. Execute the database-building commands in `spurlock.cypher`.
3. Verify that the four node types and three relationship types have been created.
4. Open `00_Data_Retrieval_Queries.cypher` in Neo4j Browser or another compatible Cypher interface.
5. Execute the five retrieval queries individually.
6. Compare the outputs with the provided CSV result files and PNG visualizations.

The queries assume that the database contains the node labels and relationship types defined in the project conceptual model.

## 6. Query Coverage and Project Requirements

The five retrieval questions demonstrate the following Neo4j capabilities:

| Capability | Relevant Queries |
|---|---|
| Retrieving artifact properties | Query 2 |
| Navigating graph relationships | Queries 1, 3, 4 |
| Handling missing relationships | Query 1 |
| Identifying shared materials | Query 4 |
| Aggregating relationship counts | Query 5 |
| Visualizing graph connections | Queries 1 and 3 |

The query set meets the IS 515 requirement to include at least five realistic retrieval questions, at least three relationship-based queries, and at least one aggregation query.

## 7. Related Project Files

The main repository also contains:

- **`4 node CSV files/`** — Artifact, artist, material, and manufacturing-process node data.
- **`3 relationship CSV files/`** — Relationship data connecting the nodes.
- **`spurlock.cypher`** — Neo4j database-building and import commands.
- **Master Excel workbook** — Consolidated dataset containing all seven tables.
- **Selected Artifacts PDF** — Documentation of the 30 selected artifacts.
- **Final Project Memo** — Description of the conceptual model, implementation, retrieval queries, challenges, results, and group contributions.

## 8. Sources

- [Spurlock Museum — Whitten Collection](https://www.spurlock.illinois.edu/collections/notable-collections/profiles/whitten.html)
- [Spurlock Museum — Collection Search](https://www.spurlock.illinois.edu/collections/search-collection/)
- [Getty Art & Architecture Thesaurus (AAT)](https://www.getty.edu/research/tools/vocabularies/aat/)

---

*Prepared for IS 515 Group 3 coursework, University of Illinois Urbana-Champaign, Fall 2026.*

*The Cypher queries, data tables, and visualizations are based on the group's selected 30-artifact dataset from the Whitten Collection.*
