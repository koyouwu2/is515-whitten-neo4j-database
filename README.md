# IS 515 — Whitten Collection Neo4j Database

**University of Illinois Urbana-Champaign · Fall 2026 · IS 515 · Group 3**  
**Collection:** Whitten Collection of Amazonian Ecuador Cultural Artifacts  
**Museum:** Spurlock Museum of World Cultures

## Group members

- Emily Barham
- Wenqi Shan
- Koyou Wu

## Project overview

This course project models a selected portion of the Whitten Collection as a **Neo4j graph database**. We selected **30 artifacts** from the museum's online catalog: 10 ceramic vessels and effigies, 10 baskets and related plant-based objects, and 10 masks. The graph is designed to make connections among artifacts visible through their **recorded makers, materials, and manufacturing processes**.

The dataset represents a selected sample, not the entire museum collection.

## Graph data model

The project builds on our original collection profile and updated conceptual model.

| Node label | Primary identifier | Description |
| --- | --- | --- |
| `Artifact` | `artifact_id` | Museum objects, identified by accession number |
| `Artist` | `artist_id` | Named artists or makers recorded in the catalog |
| `Material` | `material_id` | Cataloged materials, with optional Getty AAT references |
| `ManufacturingProcess` | `process_id` | Recorded manufacturing processes and techniques |

**Relationship directions:**

```text
(Artist)-[:CREATES]->(Artifact)
(Artifact)-[:MADE_OF]->(Material)
(Artifact)-[:UNDERGOES]->(Process)
```

The current conceptual model treats `CREATES` as one-to-many and the other two relationships as many-to-many. Artifacts without a recorded maker or process can still be represented as nodes.

## Repository files

The following files are organized in this repository:

| File | Description | Data rows |
| --- | --- | ---: |
| `IS515_Whitten_All in one_30_Artifacts_Aligned.xlsx` | Consolidated Excel workbook | — |
| `01_artifacts.csv` | Artifact nodes | 30 |
| `02_artists.csv` | Artist nodes | 7 |
| `03_materials.csv` | Material nodes | 9 |
| `04_processes.csv` | Process nodes | 14 |
| `05_artifact_artist.csv` | `CREATES` relationships | 8 |
| `06_artifact_material.csv` | `MADE_OF` relationships | 45 |
| `07_artifact_process.csv` | `UNDERGOES` relationships | 70 |

The counts above describe the **prepared CSV files**, not independently verified Neo4j import results.

## Neo4j import notes

1. **Import node tables first:** `01` through `04`; then import relationship tables `05` through `07`.
2. Preserve IDs as **strings**. Artifact IDs are museum accession numbers; artist IDs are project-assigned; materials use `M001`–`M009`; processes use `P001`–`P014`.
3. Relationship CSVs use `:START_ID(...)`, `:END_ID(...)`, and `:TYPE` columns. Their identifiers refer to the node IDs, **not** the display labels.
4. The CSV headers use Neo4j bulk-import-style annotations. If using `LOAD CSV WITH HEADERS` in Neo4j Browser, refer to header names exactly and write explicit Cypher to create nodes and relationships. Choose an import method compatible with your Neo4j version.
5. After importing, verify the node counts and relationship counts, confirm that relationships connect the intended nodes, and save the database-building Cypher commands for the course submission.

## Data quality and modeling decisions

- We preserve the museum's catalog terminology in the material and process labels.
- Missing maker, cultural association, or process data are **not inferred** from the object's geographic origin.
- Getty Art & Architecture Thesaurus (AAT) identifiers support standardization, but some matches are broad or approximate and may require further verification.
- Approximate dates and accession numbers are stored as text rather than forcing numerical or date types.
- The prepared CSV tables should be checked against source museum records before the final submission.

## Project status

- **Data preparation:** 30 artifacts and seven CSV tables prepared.
- **Updated conceptual model:** prepared separately for the project documentation.
- **Neo4j database import and validation:** to be documented after implementation.
- **Cypher retrieval questions and results:** to be added after queries are tested.

## Sources

- [Spurlock Museum — Whitten Collection](https://www.spurlock.illinois.edu/collections/notable-collections/profiles/whitten.html)
- [Spurlock Museum — Collection Search](https://www.spurlock.illinois.edu/collections/search-collection/)
- [Getty Art & Architecture Thesaurus (AAT)](https://www.getty.edu/research/tools/vocabularies/aat/)

*Prepared for IS 515 Group 3 coursework. Museum collection records and images remain attributable to their original sources.*
