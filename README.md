# desafio-neo4j-juridico
# ⚖️ Neo4j Legal Connection Analytics: Automação de Precedentes

## 📌 Sobre o Projeto
Este repositório contém o desafio de projeto para a **DIO (Digital Innovation One)**, focado em modelagem de dados em grafos utilizando **Neo4j**. 

Como gestora de automação e IA, utilizei o contexto jurídico para demonstrar como o Neo4j pode mapear conexões complexas entre processos, advogados e fundamentações legais (leis/súmulas), algo que bancos de dados tradicionais (SQL) têm dificuldade em realizar com performance.

## 🛠️ Tecnologias Utilizadas
- **Neo4j Database**: Banco de dados orientado a grafos.
- **Cypher Query Language**: Linguagem de consulta para grafos.
- **Conceitos Avançados**: Constraints de unicidade, cláusulas `MERGE` e processamento em lote com `UNWIND`.

## 🧬 Modelo do Grafo (Data Model)
O grafo foi estruturado com os seguintes componentes:
- **Nós (Labels)**: `Processo`, `Advogado`, `Lei`.
- **Relacionamentos**:
  - `(Advogado)-[:REPRESENTA]->(Processo)`
  - `(Processo)-[:CITOU]->(Lei)`

## 🚀 Como Executar
1. Instale o **Neo4j Desktop** ou utilize o **Neo4j Sandbox**.
2. Crie um novo projeto.
3. Copie o conteúdo do arquivo [`script_carga.cypher`](https://github.com/maebc/desafio-neo4j-juridico/blob/main/script_carga.cypher) e execute no seu console.

## 🔍 Exemplo de Insight Gerado
Com este modelo, é possível identificar em milissegundos quais leis são mais citadas por um determinado escritório ou quais teses jurídicas estão sendo mais aceitas em tribunais específicos (ex: TJMG vs TRF3), facilitando a automação de estratégias processuais.

---
Mantenha contato! 
www.linkedin.com/in/mayra-maeb | Juiz de Fora - MG
