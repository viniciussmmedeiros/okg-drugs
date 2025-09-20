// 1 - Encontrar outros medicamentos que tenham o mesmo princípio ativo de um medicamento conhecido.

MATCH (medicamento_conhecido:Medicamento {nome_comercial: 'NOVALGINA'})-[:TEM_PRINCIPIO_ATIVO]->(principio_ativo)<-[:TEM_PRINCIPIO_ATIVO]-(outros_medicamentos)
WHERE medicamento_conhecido <> outros_medicamentos
RETURN
  principio_ativo.nome AS PrincipioAtivo,
  collect(outros_medicamentos.nome_comercial) AS OutrosMedicamentosConhecidos;

MATCH path = (medicamento_conhecido:Medicamento {nome_comercial: 'NOVALGINA'})-[:TEM_PRINCIPIO_ATIVO]->(principio_ativo)<-[:TEM_PRINCIPIO_ATIVO]-(outros_medicamentos)
RETURN path

// 2 - Encontrar interações entre medicamentos de um paciente

WITH ['varfarina sódica', 'AAS', 'captopril'] AS medicamentos_do_paciente
MATCH (m1:Medicamento)-[i:INTERAGE_COM]-(m2:Medicamento)
WHERE m1.nome_comercial IN medicamentos_do_paciente
  AND m2.nome_comercial IN medicamentos_do_paciente
  AND id(m1) < id(m2)
RETURN
  m1.nome_comercial AS MedicamentoA,
  m2.nome_comercial AS MedicamentoB,
  i.severidade AS Severidade,
  i.acao_recomendada AS AçãoRecomendada,
  i.mecanismo AS Motivo;

WITH ['varfarina sódica', 'AAS', 'captopril'] AS medicamentos_do_paciente
MATCH path = (m1:Medicamento)-[i:INTERAGE_COM]-(m2:Medicamento)
WHERE m1.nome_comercial IN medicamentos_do_paciente
  AND m2.nome_comercial IN medicamentos_do_paciente
  AND id(m1) < id(m2)
RETURN path;

// 2b - Exemplo de interação segura: remover o 'AAS' da lista.
WITH ['varfarina sódica', 'captopril'] AS medicamentos_do_paciente
MATCH path = (m1:Medicamento)-[i:INTERAGE_COM]-(m2:Medicamento)
WHERE m1.nome_comercial IN medicamentos_do_paciente
  AND m2.nome_comercial IN medicamentos_do_paciente
  AND id(m1) < id(m2)
RETURN path;