# Neo4j Relationship CSV Files

This folder contains three CSV files used to establish relationships between nodes in our Neo4j database for the **Whitten Collection of Amazonian Ecuador Cultural Artifacts**.

## Files

| File | Description | Relationship |
|---|---|---|
| `05_artifact_artist.csv` | Connects artifacts to their recorded artists or makers. | `CREATES` |
| `06_artifact_material.csv` | Connects artifacts to the materials used to create them. | `MADE_OF` |
| `07_artifact_process.csv` | Connects artifacts to their documented manufacturing processes. | `UNDERGOES` |

## Purpose

These files connect the 30 selected artifacts to their associated artists, materials, and manufacturing processes.

Together with the four node CSV files, they support the creation of our Neo4j graph database and allow us to explore relationships across the collection.

**Note:** Missing or unknown relationships are not invented. Only relationships supported by the museum's available metadata are included.
