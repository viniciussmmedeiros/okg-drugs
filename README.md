# Grafo de Conhecimento Farmacológico - Prova de Conceito

Este projeto é uma **Prova de Conceito (PoC)** desenvolvida para demonstrar a aplicação de Grafos de Conhecimento na área da saúde. O objetivo é criar um grafo que integra dados públicos de medicamentos do Brasil (ANVISA) com um conjunto curado de interações medicamentosas, permitindo a realização de consultas de forma intuitiva e visual.

---

## Propósito

O objetivo principal é responder a perguntas críticas para a segurança do paciente, tais como:

- **Quais medicamentos de marcas diferentes possuem o mesmo princípio ativo?**
- **Existe alguma interação perigosa entre os medicamentos que um paciente está utilizando?**

---

## Estrutura do Projeto

Este repositório está organizado da seguinte forma:

- `/dados_brutos/DADOS_ABERTOS_MEDICAMENTOS.csv`:  
  Dataset original e completo de medicamentos registrados, baixado do portal de Dados Abertos do Governo Federal.

- `/dados_processados/medicamentos_anvisa_extracao.csv`:  
  Extração a partir do arquivo original, contendo apenas as linhas de medicamentos selecionados para o exemplo inicial.

- `/dados_processados/medicamentos.csv`:  
  Arquivo final de medicamentos, com ID único e nome genérico internacional para mapeamento.
  **Arquivo usado na importação no Neo4j.**

- `/dados_processados/interacoes_medscape.txt`:  
  Anotações da pesquisa de interações realizada no portal Medscape, para preenchimento do arquivo de interações.

- `/dados_processados/interacoes.csv`:  
  Pequeno dataset de interações medicamentosas extraído a partir de consultas a ferramenta [Drug Interaction Checker](https://reference.medscape.com/drug-interactionchecker) do Medscape, modelado para importação.  
  **Arquivo usado na importação no Neo4j.**

- `script_import.cypher`:  
  Script Cypher completo para limpar o banco, criar as constraints e importar os dados dos arquivos CSV para o Neo4j.

- `queries.cypher`:  
  Coleção de consultas de exemplo para demonstrar a utilidade do grafo construído.

## Schema do Grafo
### 1. **Nós (Labels)**
- **`(:Medicamento)`**
  - **Descrição:** Representa um medicamento, seja de marca ou genérico.
  - **Propriedades:**
    - `id` *(Integer)*: Identificador único criado para facilitar as relações.
    - `nome_comercial` *(String)*: Nome do produto como registrado na ANVISA (ex: "NOVALGINA").
    - `nome_generico_en` *(String)*: Nome genérico internacional em inglês, usado para consulta no Medscape.

- **`(:PrincipioAtivo)`**
  - **Descrição:** Substância química responsável pelo efeito farmacológico do medicamento.
  - **Propriedades:**
    - `nome` *(String)*: Nome do princípio ativo (ex: "DIPIRONA MONOIDRATADA").

- **`(:ClasseTerapeutica)`**
  - **Descrição:** Categoria à qual o medicamento pertence.
  - **Propriedades:**
    - `nome` *(String)*: Nome da classe terapêutica (ex: "ANALGESICOS NAO NARCOTICOS").

---

### 2. **Relacionamentos (Tipos)**
- **`(m:Medicamento)-[:TEM_PRINCIPIO_ATIVO]->(pa:PrincipioAtivo)`**
  - Conecta um medicamento ao seu componente ativo principal.

- **`(m:Medicamento)-[:PERTENCE_A]->(ct:ClasseTerapeutica)`**
  - Classifica um medicamento dentro de sua categoria de tratamento.

- **`(m1:Medicamento)-[i:INTERAGE_COM]->(m2:Medicamento)`**
  - Representa uma interação medicamentosa conhecida entre dois medicamentos.
  - **Propriedades do relacionamento:**
    - `severidade` *(String)*: Nível de risco da interação (ex: "Séria", "Significativa").
    - `acao_recomendada` *(String)*: Conduta clínica sugerida (ex: "Usar Alternativa").
    - `mecanismo` *(String)*: Breve descrição do porquê a interação ocorre.

---

## Como Executar

1. **Setup do Neo4j:**  
   Certifique-se de ter o Neo4j Desktop instalado, ou acesso à versão web, e uma instância de banco de dados criada e ativa.

2. **Copiar os CSVs:**  
   Importe os arquivos `medicamentos.csv` e `interacoes.csv`. No neo4j desktop, é possível abrir a pasta 'import' da instância e colar os arquivos dentro.

3. **Executar o Script de Importação:**  
   Abra a ferramenta "Query", copie e cole todo o conteúdo do arquivo `script_import.cypher` e execute-o.

4. **Explorar:**  
   Use as consultas do arquivo `queries.cypher` explorar o grafo.

---

## 📚 Fonte de Dados Principal
- **ANVISA - Agência Nacional de Vigilância Sanitária**, via [dados.gov.br](https://dados.gov.br/dados/conjuntos-dados/medicamentos-registrados-no-brasil)