# Neo4j Relationship CSV Files

This folder contains three CSV files used to create relationships between nodes in our Neo4j graph database for the **Whitten Collection of Amazonian Ecuador Cultural Artifacts** at the Spurlock Museum.

## Files

| File | Description | Neo4j Relationship |
|---|---|---|
| `05_artifact_artist.csv` | Connects artifacts to their documented artists or makers. | `CREATES` |
| `06_artifact_material.csv` | Connects artifacts to the materials used to create them. | `MADE_OF` |
| `07_artifact_process.csv` | Connects artifacts to their documented manufacturing processes. | `UNDERGOES` |

## Relationship Structure

The database uses three relationship types:

- **Artist → CREATES → Artifact**: Links an artist or maker to an artifact.
- **Artifact → MADE_OF → Material**: Links artifacts to their recorded materials.
- **Artifact → UNDERGOES → Process**: Links artifacts to their manufacturing processes.

## Dataset Summary

The relationship CSV files contain:

| File | Relationship Records |
|---|---:|
| `05_artifact_artist.csv` | 8 |
| `06_artifact_material.csv` | 45 |
| `07_artifact_process.csv` | 70 |
| **Total** | **123** |

These counts represent records in the prepared CSV files, not independently verified Neo4j database results.

## Data Notes

- All relationships reference identifiers in the corresponding node CSV files.
- Artifacts may share materials and manufacturing processes.
- Missing or unknown relationships are not invented.
- The four node CSV files are located in the `4 node CSV files` folder.

## Purpose

These files support the construction of a connected graph representing 30 selected artifacts. The relationships allow Cypher queries to explore shared materials, artists, and manufacturing techniques across the collection.
