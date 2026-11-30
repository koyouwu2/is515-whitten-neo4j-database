# Neo4j Data Retrieval Queries & Results

**IS 515 — Group 3 | Whitten Collection of Amazonian Ecuador Cultural Artifacts**

## Overview

This folder contains the **five Cypher data retrieval queries** and supporting visualizations for our Neo4j graph database project.

The queries demonstrate how the database retrieves artifact metadata, explores relationships among entities, identifies shared materials, and performs aggregation.

The graph database contains 30 selected artifacts, represented through four node types:

- `Artifact`
- `Artist`
- `Material`
- `ManufacturingProcess`

The three relationship types are `CREATES`, `MADE_OF`, and `UNDERGOES`.

## 1. Cypher Query File

**`00_Data_Retrieval_Queries.cypher`**

Contains the Cypher queries corresponding to five natural-language retrieval questions documented in the final project memo.

| Query | Retrieval Question | Main Technique |
|---|---|---|
| Query 1 | Which artists, materials, and manufacturing processes are associated with each artifact? | `MATCH`, `OPTIONAL MATCH` |
| Query 2 | What descriptive information is recorded for each artifact? | Property retrieval |
| Query 3 | What relationships connect artists, artifacts, materials, and manufacturing processes? | Relationship traversal |
| Query 4 | Which artifacts from different classifications share the same materials? | Shared-node matching, `WHERE` |
| Query 5 | How many relationships of each type are recorded in the database? | `COUNT()` aggregation |

The queries are designed to demonstrate how graph relationships can support the exploration and comparison of museum collection records.

## 2. Supporting Visualizations and Results

The following PNG files document query outputs and graph visualizations.

| File | Description |
|---|---|
| `Q1_Figure_1_Artifact_Entity_Associations.png` | Graph visualization of artifacts and their associated entities |
| `Q3_Figure_3.1_Artist_Artifact_Relationships.png` | Visualization of `CREATES` relationships between artists and artifacts |
| `Q3_Figure_3.2_Artifact_Material_Relationships.png` | Visualization of `MADE_OF` relationships between artifacts and materials |
| `Q3_Figure_3.3_Artifact_Manufacturing_Process_Relationships.png` | Visualization of `UNDERGOES` relationships between artifacts and manufacturing processes |
| `Q5_Table_5.1_CREATES_Relationship_Count.png` | Count results for `CREATES` relationships |
| `Q5_Table_5.2_MADE_OF_Relationship_Count.png` | Count results for `MADE_OF` relationships |
| `Q5_Table_5.3_UNDERGOES_Relationship_Count.png` | Count results for `UNDERGOES` relationships |

The screenshots serve as supporting evidence for the graph structure and Cypher query results.

Query 2 and Query 4 are additionally documented in the final project memo.

## 3. Relationship Count Verification

Query 5 uses the Cypher `COUNT()` aggregation function to verify the number of relationships recorded in the graph database.

| Relationship Type | Actual Count | Expected Count |
|---|---:|---:|
| `CREATES` | 8 | 8 |
| `MADE_OF` | 45 | 45 |
| `UNDERGOES` | 70 | 70 |
| **Total** | **123** | **123** |

The actual relationship counts match the expected values from the prepared CSV datasets, as documented in the final project memo.

## 4. Running the Queries

To reproduce the retrieval results:

1. Set up the Neo4j database using the seven CSV files and the `spurlock.cypher` database-building script located in the repository root.
2. Verify that the required nodes and relationships have been created.
3. Open `00_Data_Retrieval_Queries.cypher`.
4. Execute the queries individually in Neo4j Browser or another compatible Cypher interface.
5. Compare the results with the supporting PNG files and the final project memo.

The queries assume that the database contains the four node labels and three relationship types defined in the project conceptual model.

## 5. Query Coverage

Together, the five retrieval questions demonstrate:

- Retrieving descriptive artifact metadata.
- Exploring artist, material, and manufacturing-process relationships.
- Handling optional relationships for incomplete museum metadata.
- Comparing artifacts across classifications.
- Applying aggregation functions to verify graph relationships.

At least three retrieval questions use relationships, and Query 5 uses aggregation, consistent with the IS 515 project rubric.

## 6. Related Project Files

Additional project materials are available in the repository:

- **`4 node CSV files/`** — Artifact, artist, material, and manufacturing-process node data.
- **`3 relationship CSV files/`** — Relationship data for the graph.
- **`spurlock.cypher`** — Neo4j database-building and import commands.
- **Master Excel workbook** — Consolidated source dataset.
- **Final Project Memo** — Data model, query explanations, implementation challenges, and results.

## 7. Sources

- [Spurlock Museum — Whitten Collection](https://www.spurlock.illinois.edu/collections/notable-collections/profiles/whitten.html)
- [Spurlock Museum — Collection Search](https://www.spurlock.illinois.edu/collections/search-collection/)
- [Getty Art & Architecture Thesaurus](https://www.getty.edu/research/tools/vocabularies/aat/)

---

*Prepared for IS 515 Group 3 coursework, University of Illinois Urbana-Champaign, Fall 2026.*

*The retrieval queries and visualizations are based on the group's selected 30-artifact dataset.*
