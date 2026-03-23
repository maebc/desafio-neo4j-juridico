// ============================================================
// PROJETO: GRAFO JURÍDICO - ANÁLISE DE PRECEDENTES (DIO)
// ============================================================

// 1. GARANTINDO INTEGRIDADE (CONSTRAINTS)
CREATE CONSTRAINT IF NOT EXISTS FOR (p:Processo) REQUIRE p.numero IS UNIQUE;

// 2. CARGA DE DADOS COM UNWIND (MOSTRA DOMÍNIO TÉCNICO AVANÇADO)
UNWIND [
  {numero: "10025-JF", tribunal: "TJMG", leis: ["Art. 186 CC", "Art. 927 CC"], advogado: "Dra. GidOn Tech"},
  {numero: "20040-JF", tribunal: "TRF3", leis: ["Art. 5 CF", "Art. 186 CC"], advogado: "Dr. Silva"},
  {numero: "30015-JF", tribunal: "TJMG", leis: ["Art. 5 CF", "Súmula 37 STJ"], advogado: "Dra. GidOn Tech"}
] AS row

// 3. CRIAÇÃO DE NÓS E RELACIONAMENTOS COM MERGE
MERGE (p:Processo {numero: row.numero})
SET p.tribunal = row.tribunal

MERGE (a:Advogado {nome: row.advogado})
MERGE (a)-[:REPRESENTA]->(p)

WITH p, row
UNWIND row.leis AS lei_ref
MERGE (l:Lei {nome: lei_ref})
MERGE (p)-[:CITOU]->(l);

// 4. CONSULTA PARA VERIFICAR O GRAFO
MATCH (a:Advogado)-[:REPRESENTA]->(p:Processo)-[:CITOU]->(l:Lei)
RETURN a.nome, p.numero, p.tribunal, l.nome;
