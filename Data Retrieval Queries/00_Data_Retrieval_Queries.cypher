// QUERY 1

MATCH (a:Artifact)
OPTIONAL MATCH (ar:Artist)-[:CREATES]->(a)
OPTIONAL MATCH (m:Material)<-[:MADE_OF]-(a)
OPTIONAL MATCH (mp:ManufacturingProcess)<-[:UNDERGOES]-(a)
RETURN a, ar, m, mp;

// QUERY 2

MATCH (a:Artifact)
RETURN a.artifact_id,
       a.title,
       a.classification,
       a.artifact_date,
       a.culture,
       a.geographic_location,
       a.current_location,
       a.source_url,
       a.material_source_labels,
       a.process_source_labels,
       a.maker_source_label;

// QUERY 3

MATCH (x:Artist)-[r1:CREATES]->(y:Artifact)
RETURN x, r1, y;

MATCH (x:Artifact)-[r2:MADE_OF]->(y:Material)
RETURN x, r2, y;

MATCH (x:Artifact)-[r3:UNDERGOES]->(y:ManufacturingProcess)
RETURN x, r3, y;
QUERY 4 
MATCH (a1:Artifact)-[:MADE_OF]->(m:Material)
MATCH (a2:Artifact)-[:MADE_OF]->(m:Material)
WHERE a1.classification <> a2.classification
RETURN a1.title,
       a1.classification,
       a2.title,
       a2.classification,
       m.catalog_label;

// QUERY 5 

MATCH (x:Artist)-[r1:CREATES]->(y:Artifact)
RETURN type(r1), COUNT(r1) AS ActualCount, 8 AS ExpectedCount;


MATCH (x:Artifact)-[r2:MADE_OF]->(y:Material)
RETURN type(r2), COUNT(r2) AS ActualCount, 45 AS ExpectedCount;


MATCH (x:Artifact)-[r3:UNDERGOES]->(y:ManufacturingProcess)
RETURN type(r3), COUNT(r3) AS ActualCount, 70 AS ExpectedCount;
