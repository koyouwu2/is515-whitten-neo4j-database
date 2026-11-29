# Neo4j Node CSV Files

This folder contains four CSV files used to create nodes in our Neo4j graph database for the **Whitten Collection of Amazonian Ecuador Cultural Artifacts** at the Spurlock Museum.

## Files

| File | Description | Neo4j Node Label |
|---|---|---|
| `01_artifacts.csv` | Contains information about the 30 selected artifacts, including their IDs, titles, dates, cultures, classifications, and geographic locations. | `Artifact` |
| `02_artists.csv` | Contains unique artists or makers identified in the collection. | `Artist` |
| `03_materials.csv` | Contains unique materials used in the artifacts, including their catalog labels and available Getty AAT identifiers. | `Material` |
| `04_processes.csv` | Contains documented manufacturing processes and their available Getty AAT identifiers. | `ManufacturingProcess` |

## Purpose

These four files provide the nodes and their attributes for our Neo4j graph database.

Together with the three relationship CSV files, they allow us to represent connections between artifacts, artists, materials, and manufacturing processes.

## Data Notes

- Each artifact is identified by its unique museum accession number.
- Missing or unknown values are preserved rather than invented.
- Material and manufacturing-process names follow the museum's catalog terminology.
- Getty AAT identifiers are included where verified and available.
