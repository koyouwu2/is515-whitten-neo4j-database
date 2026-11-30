# IS 515 — Whitten Collection Neo4j Database

**University of Illinois Urbana-Champaign | Fall 2026 | IS 515 | Group 3**

**Collection:** Whitten Collection of Amazonian Ecuador Cultural Artifacts  
**Museum:** Spurlock Museum of World Cultures

## Group Members

- Emily Barham
- Wenqi Shan
- Koyou Wu

## 1. Project Overview

This project develops a **Neo4j graph database** representing a selected portion of the Whitten Collection of Amazonian Ecuador Cultural Artifacts at the Spurlock Museum of World Cultures, University of Illinois Urbana-Champaign.

The database contains **30 selected artifacts** from the museum's online collection records:

- **10 ceramic artifacts:** Ceramic vessels and effigies
- **10 plant-based artifacts:** Baskets and related objects
- **10 masks:** Objects associated with the paper material group

The collection was selected to explore connections between artifacts through their documented **artists or makers, materials, and manufacturing processes**.

By representing these entities as nodes and relationships, the graph database supports the exploration of shared materials, production techniques, and connections across artifact classifications.

This project models a structured sample of the Whitten Collection rather than its complete holdings.

## 2. Graph Database Structure

The database builds upon the conceptual model developed in the group's first collection-profile assignment.

The updated model contains **four node types** and **three relationship types**.

### 2.1 Node Types

| Node Label | Primary Identifier | Description |
|---|---|---|
| `Artifact` | `artifact_id` | Individual museum artifacts identified by accession number |
| `Artist` | `artist_id` | Documented artists or makers associated with artifacts |
| `Material` | `material_id` | Materials used to create artifacts, with optional Getty AAT identifiers |
| `ManufacturingProcess` | `process_id` | Documented manufacturing techniques and processes |

### 2.2 Relationship Types

The graph database uses the following directed relationships:

```text
(Artist)-[:CREATES]->(Artifact)

(Artifact)-[:MADE_OF]->(Material)

(Artifact)-[:UNDERGOES]->(ManufacturingProcess)
```

| Relationship | Cardinality | Description |
|---|---|---|
| `CREATES` | 1:N | Associates a documented maker with one or more artifacts |
| `MADE_OF` | M:N | Connects artifacts with their recorded materials |
| `UNDERGOES` | M:N | Connects artifacts with their documented manufacturing processes |

The one-to-many maker relationship reflects a modeling assumption for the selected records.

Artifacts without documented artists or manufacturing processes remain in the database without fabricated relationships.

## 3. Repository Structure

The repository organizes the prepared datasets, database-building commands, retrieval queries, supporting visualizations, and source documentation.

```text
is515-whitten-neo4j-database/
│
├── 3 relationship CSV files/
│   ├── 05_artifact_artist.csv
│   ├── 06_artifact_material.csv
│   ├── 07_artifact_process.csv
│   └── README.md
│
├── 4 node CSV files/
│   ├── 01_artifacts.csv
│   ├── 02_artists.csv
│   ├── 03_materials.csv
│   ├── 04_processes.csv
│   └── README.md
│
├── Cypher Queries/
│   └── README.md
│
├── Data Retrieval Queries/
│   ├── Retrieval query commands
│   ├── Artifact association visualization
│   ├── Artist–artifact relationship visualization
│   ├── Artifact–material relationship visualization
│   ├── Artifact–process relationship visualization
│   └── Relationship count results
│
├── spurlock.cypher
│
├── IS 515 Group 3 - 30 selected artifacts.pdf
├── IS515_Whitten_All in one_30_Artifacts_Aligned.xlsx
└── README.md
```

The `Data Retrieval Queries` folder includes individual files containing the retrieval commands, graph visualizations, and relationship-count results.

The repository separates the source data from the Cypher implementation and query outputs to make the project easier to navigate and reproduce.

## 4. Dataset Description

The dataset was prepared in Microsoft Excel and exported into seven CSV files.

### 4.1 Node CSV Files

Located in `4 node CSV files/`.

| File | Node Label | Records |
|---|---|---:|
| `01_artifacts.csv` | `Artifact` | 30 |
| `02_artists.csv` | `Artist` | 7 |
| `03_materials.csv` | `Material` | 9 |
| `04_processes.csv` | `ManufacturingProcess` | 14 |
| **Total** | | **60** |

These files contain the nodes and descriptive properties used to construct the graph database.

### 4.2 Relationship CSV Files

Located in `3 relationship CSV files/`.

| File | Relationship Type | Records |
|---|---|---:|
| `05_artifact_artist.csv` | `CREATES` | 8 |
| `06_artifact_material.csv` | `MADE_OF` | 45 |
| `07_artifact_process.csv` | `UNDERGOES` | 70 |
| **Total** | | **123** |

The relationship files reference identifiers from the corresponding node files.

The expected dataset therefore contains **60 nodes and 123 relationships**, based on the prepared CSV records.

The final project memo includes Neo4j query outputs showing the relationship counts.

### 4.3 Master Dataset

**File:** `IS515_Whitten_All in one_30_Artifacts_Aligned.xlsx`

The master Excel workbook contains seven organized tables used to prepare the Neo4j import files.

The workbook provides a consolidated view of artifact metadata, artists, materials, manufacturing processes, and their relationships.

### 4.4 Artifact Source Documentation

**File:** `IS 515 Group 3 - 30 selected artifacts.pdf`

This document contains the 30 selected artifact records used as the foundation for the graph database.

The selected artifacts were organized into ceramic, plant-based, and mask groups to support comparisons across materials and manufacturing processes.

## 5. Data Preparation and Quality Control

The data preparation process involved collecting, organizing, cleaning, and restructuring the selected museum records.

The main steps included:

1. Selecting 30 artifacts from the museum's online collection.
2. Recording artifact accession numbers and descriptive metadata.
3. Checking for duplicate artifact identifiers.
4. Organizing unique artists, materials, and manufacturing processes.
5. Assigning stable internal identifiers to supporting entities.
6. Separating node attributes from relationship records.
7. Exporting the seven Excel tables as CSV files.
8. Preserving missing or uncertain metadata without introducing unsupported values.

### Data Modeling Decisions

**Artifact identifiers:** Original museum accession numbers are preserved as strings.

**Artists:** Unknown or undocumented makers are not represented as fictional individuals.

**Materials:** An artifact may be connected to multiple material nodes.

**Manufacturing processes:** An artifact may be associated with multiple processes, or none when documentation is unavailable.

**Dates:** Approximate dates and ranges are preserved as strings.

**Getty AAT identifiers:** Getty Art & Architecture Thesaurus identifiers are recorded where available. Approximate mappings require verification.

**Museum terminology:** Catalog labels are preserved where appropriate to maintain consistency with the source records.

These decisions support accurate representation of the selected collection.

## 6. Neo4j Database Implementation

### 6.1 Database-Building Script

**File:** `spurlock.cypher`

The main Cypher script contains the commands used to build and inspect the Neo4j graph database.

The script includes:

- Uniqueness constraints for the four node types.
- Import-directory troubleshooting commands.
- CSV-based node creation.
- Relationship creation using `MATCH` and `MERGE`.
- Visualization queries for nodes, relationships, and database schema.

### 6.2 Creating Uniqueness Constraints

The implementation defines uniqueness constraints for the identifying property of each node type.

```cypher
CREATE CONSTRAINT FOR (a:Artifact)
REQUIRE (a.artifact_id) IS UNIQUE;

CREATE CONSTRAINT FOR (a:Artist)
REQUIRE (a.artist_id) IS UNIQUE;

CREATE CONSTRAINT FOR (m:Material)
REQUIRE (m.material_id) IS UNIQUE;

CREATE CONSTRAINT FOR (p:ManufacturingProcess)
REQUIRE (p.process_id) IS UNIQUE;
```

These constraints prevent the creation of nodes with duplicate identifiers.

### 6.3 Importing Nodes

The four node CSV files are imported using `LOAD CSV WITH HEADERS`.

For example:

```cypher
LOAD CSV WITH HEADERS
FROM 'file:///01_artifacts.csv' AS data

CREATE (a:Artifact {
    artifact_id: data.`artifact_id:ID(Artifact)`,
    title: data.title,
    classification: data.classification,
    artifact_date: data.artifact_date,
    culture: data.culture,
    geographic_location: data.geographic_location,
    current_location: data.current_location,
    source_url: data.source_url,
    material_source_labels: data.material_source_labels,
    process_source_labels: data.process_source_labels,
    maker_source_label: data.maker_source_label
});
```

The complete script imports the following node types:

1. `Artifact`
2. `Artist`
3. `Material`
4. `ManufacturingProcess`

### 6.4 Creating Relationships

After node creation, the three relationship CSV files are imported.

For example, artifact–material relationships are created using:

```cypher
LOAD CSV WITH HEADERS
FROM 'file:///06_artifact_material.csv' AS data

MATCH (a:Artifact {
    artifact_id: data.`:START_ID(Artifact)`
})

MATCH (m:Material {
    material_id: data.`:END_ID(Material)`
})

MERGE (a)-[:MADE_OF]->(m);
```

The same general approach is used for the `CREATES` and `UNDERGOES` relationships.

Using `MATCH` identifies existing nodes, while `MERGE` prevents duplicate relationships between the matched nodes.

### 6.5 Database Visualization

The database can be inspected using the following queries.

**Display all nodes:**

```cypher
MATCH (n)
RETURN n;
```

**Display connected nodes and relationships:**

```cypher
MATCH (n)-[r]->(m)
RETURN n, r, m;
```

**Visualize the database schema:**

```cypher
CALL db.schema.visualization();
```

The final project memo includes visualizations of the database and its relationship structure.

## 7. Reproducing the Database

The database can be reconstructed from the repository's CSV files and Cypher script using a compatible Neo4j environment.

### Requirements

- Neo4j with support for the Cypher commands used in the project.
- Access to the database's configured import directory.
- Seven CSV files from the repository.
- The `spurlock.cypher` database-building script.

### Step 1 — Download the Data

Download the four node CSV files and three relationship CSV files from their respective folders.

### Step 2 — Locate the Neo4j Import Directory

The project used the following command to identify the configured import directory:

```cypher
SHOW SETTINGS
YIELD name, value
WHERE name = 'server.directories.import'
RETURN name, value;
```

Place the seven CSV files in the import directory accessible to the Neo4j database.

The import commands use paths such as:

```text
file:///01_artifacts.csv
```

These refer to the Neo4j import directory rather than the folders on GitHub.

### Step 3 — Run the Database-Building Commands

Open `spurlock.cypher` and execute the commands in the following order:

1. Create uniqueness constraints.
2. Import the four node CSV files.
3. Import the three relationship CSV files.
4. Execute verification and visualization queries.

The import commands use `CREATE` for nodes, so they are intended to be run against an appropriately prepared database without conflicting existing records.

### Step 4 — Verify the Results

The expected node counts are:

| Node Type | Expected Count |
|---|---:|
| Artifact | 30 |
| Artist | 7 |
| Material | 9 |
| ManufacturingProcess | 14 |

The expected relationship counts are:

| Relationship | Expected Count |
|---|---:|
| CREATES | 8 |
| MADE_OF | 45 |
| UNDERGOES | 70 |

To count nodes:

```cypher
MATCH (n)
RETURN labels(n) AS NodeLabels,
       COUNT(n) AS NodeCount;
```

To count relationships:

```cypher
MATCH ()-[r]->()
RETURN type(r) AS RelationshipType,
       COUNT(r) AS RelationshipCount;
```

These checks can be compared with the prepared CSV counts and the verification results documented in the project memo.

## 8. Data Retrieval Questions and Cypher Queries

The project provides five data retrieval questions to demonstrate the graph database's ability to retrieve descriptive information, traverse relationships, and perform aggregation.

The corresponding query files and supporting results are stored in the **`Data Retrieval Queries`** folder.

### Query 1 — Artifact Associations

**Question:** Which artists, materials, and manufacturing processes are associated with each artifact?

This query uses `MATCH` and `OPTIONAL MATCH` to retrieve associations between artifact nodes and their documented artists, materials, and manufacturing processes.

`OPTIONAL MATCH` allows artifacts without certain recorded relationships to remain in the results.

**Supporting output:** Figure 1 — Artifact associations.

### Query 2 — Artifact Descriptive Metadata

**Question:** What descriptive information is recorded for each artifact?

This query returns artifact properties such as:

- Artifact ID and title.
- Classification and date.
- Culture and geographic location.
- Current location.
- Museum source URL.
- Recorded material, process, and maker labels.

**Supporting output:** Table 2 — Artifact Descriptive Metadata, documented in the final memo.

### Query 3 — Graph Relationships

**Question:** What relationships connect artists, artifacts, materials, and manufacturing processes?

This query section examines the three relationship types:

- `CREATES`
- `MADE_OF`
- `UNDERGOES`

The separate relationship queries illustrate how the graph connects the four entity types.

**Supporting outputs:**

- Figure 3.1 — Artist–Artifact relationships.
- Figure 3.2 — Artifact–Material relationships.
- Figure 3.3 — Artifact–Manufacturing Process relationships.

### Query 4 — Shared Materials Across Classifications

**Question:** Which artifacts from different classifications share the same materials?

This query matches artifact pairs connected to a common material node and filters for different artifact classifications.

It demonstrates how graph relationships can be used to identify connections between objects belonging to different categories.

**Supporting output:** Table 4 — Shared Materials Across Classifications, documented in the final memo.

### Query 5 — Relationship Counts

**Question:** How many relationships of each type are recorded in our database?

This query section uses the Cypher `COUNT()` aggregation function to count relationships and compare actual totals with expected totals.

The documented results are:

| Relationship Type | Actual Count | Expected Count |
|---|---:|---:|
| CREATES | 8 | 8 |
| MADE_OF | 45 | 45 |
| UNDERGOES | 70 | 70 |

**Supporting outputs:**

- Table 5.1 — `CREATES` relationship counts.
- Table 5.2 — `MADE_OF` relationship counts.
- Table 5.3 — `UNDERGOES` relationship counts.

### Query Coverage

Together, the five retrieval questions demonstrate:

- Property retrieval.
- Relationship traversal.
- Optional relationships.
- Shared-material comparisons.
- Aggregation using `COUNT()`.
- Graph visualization and data verification.

## 9. Import Challenges and Resolutions

During the project, the group encountered several challenges related to importing CSV files into Neo4j.

### Challenge 1 — CSV File Accessibility

The seven CSV files were initially uploaded using the Neo4j Desktop graphical import interface.

However, the `LOAD CSV` commands could not locate the files.

**Resolution:** The group used `SHOW SETTINGS` to identify the database's configured import directory and manually placed the CSV files in the appropriate location.

A read-only CSV query was then used to confirm file accessibility before creating nodes.

### Challenge 2 — CSV Header Syntax

Several CSV headers contain special characters associated with Neo4j import annotations.

For example:

```text
artifact_id:ID(Artifact)
```

These headers could not be referenced as ordinary unquoted property names in Cypher.

**Resolution:** Backticks were used to reference the exact CSV column names:

```cypher
data.`artifact_id:ID(Artifact)`
```

### Challenge 3 — Incomplete Museum Metadata

Some artifact records contain unknown artists, missing cultural associations, or unavailable manufacturing-process information.

**Resolution:** Missing data was preserved without inferring unsupported information, and relationships were created only where source metadata supported them.

## 10. Project Deliverables

The project documentation includes:

| Deliverable | Location |
|---|---|
| 30 selected artifact records | `IS 515 Group 3 - 30 selected artifacts.pdf` |
| Master Excel workbook | Repository root |
| Four node CSV files | `4 node CSV files/` |
| Three relationship CSV files | `3 relationship CSV files/` |
| Database-building Cypher script | `spurlock.cypher` |
| Five retrieval queries | `Data Retrieval Queries/` |
| Query visualizations and results | `Data Retrieval Queries/` |
| Updated conceptual model | Final Project Memo |
| Database implementation and explanations | Final Project Memo |
| Import challenges and group contributions | Final Project Memo |

The Final Project Memo documents the graph model, database implementation, Cypher retrieval questions, visualizations, query explanations, and individual contributions.

## 11. Group Contributions

### Koyou Wu — Data Preparation and Modeling

- Selected and organized 30 museum artifacts.
- Cleaned and structured the master Excel dataset.
- Prepared four node CSV files and three relationship CSV files.
- Updated the conceptual model.
- Documented the database structure and data preparation process.
- Prepared the collection introduction for the showcase.

### Wenqi Shan — Neo4j Database Implementation

- Set up the Neo4j database.
- Imported the prepared CSV datasets.
- Created nodes and relationships.
- Verified graph relationships and generated database visualizations.
- Prepared the database-building Cypher commands.
- Documented import challenges and resolutions.
- Prepared the example graph for the showcase.

### Emily Barham — Queries and Documentation

- Developed five data retrieval questions.
- Prepared and tested the corresponding Cypher queries.
- Documented query explanations and results.
- Organized supporting visualizations and query outputs.
- Compiled and formatted the final project memo.
- Prepared the challenges and lessons learned for the showcase.

## 12. References and Data Sources

### Museum Sources

- [Spurlock Museum — Whitten Collection of Amazonian Ecuador Cultural Artifacts](https://www.spurlock.illinois.edu/collections/notable-collections/profiles/whitten.html)
- [Spurlock Museum — Search the Collection](https://www.spurlock.illinois.edu/collections/search-collection/)

### Controlled Vocabulary

- [Getty Art & Architecture Thesaurus (AAT)](https://www.getty.edu/research/tools/vocabularies/aat/)

### Project Repository

- [IS 515 Group 3 — Whitten Collection Neo4j Database](https://github.com/koyouwu2/is515-whitten-neo4j-database)

---

*Prepared for IS 515 Group 3 coursework at the University of Illinois Urbana-Champaign, Fall 2026.*

*Museum collection records and images remain attributable to the Spurlock Museum of World Cultures and their original sources.*
