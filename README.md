#  Banco de Dados - TechStore (loja_tech)

Repositório dedicado à resolução das atividades práticas de Banco de Dados, utilizando o MySQL Workbench. O cenário aplicado é o sistema de uma loja de tecnologia (TechStore).

## O que foi desenvolvido
Este projeto contém um script SQL único (`resolucao_atividades.sql`) dividido em duas partes principais:
1. **Consultas SQL (Parte 1):** 10 desafios de extração, filtragem, junção (INNER JOIN) e totalização de dados.
2. **Stored Procedures (Parte 2):** 5 rotinas armazenadas para listar, buscar, inserir e atualizar dados, utilizando parâmetros `IN`, `OUT` e boas práticas (`DROP PROCEDURE IF EXISTS` e `DELIMITER //`).

---

##  Parte 3: Views vs. Stored Procedures
Além da codificação, a atividade propõe a análise de 5 cenários práticos onde a criação de **Views** é mais recomendada do que o uso de **Stored Procedures**:

1. **Camada de Segurança e Ocultação de Dados (Data Masking):** 
   Quando o setor de marketing precisa acessar os clientes para enviar e-mails, mas não pode ter acesso a dados sensíveis (como CPF). Uma View expõe apenas as colunas `nome` e `email`, atuando como uma barreira de segurança, sem a necessidade de executar uma rotina (procedure).

2. **Integração com Ferramentas de BI (Business Intelligence):** 
   Softwares como Power BI, Tableau ou Looker consomem dados muito melhor a partir de tabelas ou Views estruturadas. Eles têm dificuldade em invocar Stored Procedures (especialmente as que usam parâmetros `OUT`), tornando a View a escolha ideal para alimentar dashboards.

3. **Simplificação de Consultas Frequentes com Múltiplos Joins:** 
   Se os desenvolvedores geram relatórios constantes que cruzam dados de `produtos`, `categorias`, `pedidos` e `itens_pedido`, uma View encapsula toda essa complexidade. A aplicação fará apenas um `SELECT * FROM vw_pedidos_detalhados`, facilitando a leitura e manutenção do código na aplicação.

4. **Isolamento de Mudanças de Esquema (Refatoração de Banco):** 
   Se futuramente a tabela `clientes` for dividida estruturalmente no banco, uma View chamada `clientes` pode ser criada para unir os dados antigos e novos. Isso evita que dezenas de sistemas legados que consultam essa base precisem ser reescritos.

5. **Cálculos Padronizados em Tempo Real (on-the-fly):** 
   Quando é necessário exibir métricas frequentes de leitura (como o valor de um item com aplicação de impostos locais). Uma View entrega essa coluna calculada dinamicamente via `SELECT`, sem a necessidade de alterar os dados físicos com um `UPDATE` dentro de uma Procedure.
