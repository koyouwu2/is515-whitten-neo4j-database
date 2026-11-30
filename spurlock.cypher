//IS 515 - Group 3
// 1. Uniqueness Constraint

CREATE CONSTRAINT FOR (a:Artifact)
REQUIRE (a.artifact_id) IS UNIQUE;

CREATE CONSTRAINT FOR (a:Artist)
REQUIRE (a.artist_id) IS UNIQUE;

CREATE CONSTRAINT FOR (m:Material)
REQUIRE (m.material_id) IS UNIQUE;

CREATE CONSTRAINT FOR (p:ManufacturingProcess)
REQUIRE (p.process_id) IS UNIQUE;

// Troubleshooting as we had issues with loading csv, locating import directory

SHOW SETTINGS
YIELD name, value
WHERE name = 'server.directories.import'
RETURN name, value;


//2. Node creation

LOAD CSV WITH HEADERS FROM 'file:///01_artifacts.csv' AS data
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

LOAD CSV WITH HEADERS FROM 'file:///02_artists.csv' AS data
CREATE (a:Artist {
    artist_id: data.`artist_id:ID(Artist)`,
    name: data.name,
    country: data.country,
    role: data.role
});

LOAD CSV WITH HEADERS FROM 'file:///03_materials.csv' AS data
CREATE (m:Material {
    material_id: data.`material_id:ID(Material)`,
    catalog_label: data.catalog_label,
    aat_identifier: data.aat_identifier,
    notes: data.notes
});

LOAD CSV WITH HEADERS FROM 'file:///04_processes.csv' AS data
CREATE (p:ManufacturingProcess {
    process_id: data.`process_id:ID(Process)`,
    catalog_label: data.catalog_label,
    aat_identifier: data.aat_identifier,
    notes: data.notes
});

//3. Creating relationships

LOAD CSV WITH HEADERS FROM 'file:///05_artifact_artist.csv' AS data
MATCH (a:Artist {artist_id: data.`:START_ID(Artist)`})
MATCH (b:Artifact {artifact_id: data.`:END_ID(Artifact)`})
MERGE (a)-[:CREATES]->(b);

LOAD CSV WITH HEADERS FROM 'file:///06_artifact_material.csv' AS data
MATCH (a:Artifact {artifact_id: data.`:START_ID(Artifact)`})
MATCH (m:Material {material_id: data.`:END_ID(Material)`})
MERGE (a)-[:MADE_OF]->(m);

LOAD CSV WITH HEADERS FROM 'file:///07_artifact_process.csv' AS data
MATCH (a:Artifact {artifact_id: data.`:START_ID(Artifact)`})
MATCH (p:ManufacturingProcess {process_id: data.`:END_ID(Process)`})
MERGE (a)-[:UNDERGOES]->(p);

//4. Some visualization 

//All nodes
MATCH (n)
RETURN n;
// Connected nodes and relationships 
MATCH (n)-[r]->(m)
RETURN n, r, m;
//Database schema
CALL db.schema.visualization();

