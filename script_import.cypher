// Limpa o banco de dados
MATCH (n) DETACH DELETE n;

// Cria as constraints
CREATE CONSTRAINT med_id IF NOT EXISTS FOR (m:Medicamento) REQUIRE m.id IS UNIQUE;
CREATE CONSTRAINT pa_nome IF NOT EXISTS FOR (pa:PrincipioAtivo) REQUIRE pa.nome IS UNIQUE;
CREATE CONSTRAINT ct_nome IF NOT EXISTS FOR (ct:ClasseTerapeutica) REQUIRE ct.nome IS UNIQUE;

// Importa os dados de medicamentos
LOAD CSV WITH HEADERS FROM 'file:///medicamentos.csv' AS row
MERGE (m:Medicamento {id: toInteger(row.id)})
  ON CREATE SET m.nome_comercial = row.nome_produto,
                m.nome_generico_en = row.nome_generico_en
MERGE (pa:PrincipioAtivo {nome: row.principio_ativo})
MERGE (ct:ClasseTerapeutica {nome: row.classe_terapeutica})
MERGE (m)-[:TEM_PRINCIPIO_ATIVO]->(pa)
MERGE (m)-[:PERTENCE_A]->(ct);

// Importa as interações
LOAD CSV WITH HEADERS FROM 'file:///interacoes.csv' AS row
MATCH (m1:Medicamento {id: toInteger(row.id_med1)})
MATCH (m2:Medicamento {id: toInteger(row.id_med2)})
CREATE (m1)-[r:INTERAGE_COM]->(m2)
SET r.severidade = row.severidade, 
    r.acao_recomendada = row.acao_recomendada,
    r.mecanismo = row.mecanismo;
