# Neo4j Node CSV Files

This folder contains four CSV files used to create nodes in our Neo4j graph database for the **Whitten Collection of Amazonian Ecuador Cultural Artifacts** at the Spurlock Museum, University of Illinois Urbana-Champaign.

## Files

| File | Description | Neo4j Node Label | Records |
|---|---|---|---:|
| `01_artifacts.csv` | Contains the 30 selected artifacts, including their identifiers, titles, dates, cultures, classifications, and geographic locations. | `Artifact` | 30 |
| `02_artists.csv` | Contains unique artists or makers identified in the selected collection records. | `Artist` | 7 |
| `03_materials.csv` | Contains unique materials, their catalog labels, and available Getty AAT identifiers. | `Material` | 9 |
| `04_processes.csv` | Contains manufacturing techniques, catalog labels, and available Getty AAT identifiers. | `Process` | 14 |
| **Total** | | | **60** |

## Node Structure

The graph database includes four node types:

- **Artifact:** Represents individual museum objects, identified by unique accession numbers.
- **Artist:** Represents documented artists or makers associated with the artifacts.
- **Material:** Represents substances used to create the artifacts.
- **Process:** Represents manufacturing techniques used to produce the artifacts.

## Data Preparation

The dataset was prepared and cleaned in Excel before being exported as individual CSV files.

- Unique identifiers were assigned to artists, materials, and manufacturing processes.
- Museum accession numbers were preserved as artifact identifiers.
- Missing or unknown metadata was not inferred.
- Dates and Getty AAT identifiers were stored as strings.
- Original museum catalog labels were preserved where appropriate.

## Relationships

These node files are linked through three relationship types:

| Relationship | Description |
|---|---|
| `Artist → CREATES → Artifact` | Connects artifacts with their documented makers. |
| `Artifact → MADE_OF → Material` | Connects artifacts with their recorded materials. |
| `Artifact → UNDERGOES → Process` | Connects artifacts with their manufacturing techniques. |

The corresponding relationship CSV files are available in the **`3 relationship CSV files`** folder.

## Purpose

Together, these four node CSV files and the three relationship CSV files provide the structured dataset for creating and querying a Neo4j graph containing 30 selected artifacts from the Whitten Collection.
