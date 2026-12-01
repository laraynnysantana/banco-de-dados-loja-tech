# Sistema de Gestão de Vendas — TechStore (`loja_tech`)

Projeto prático de Banco de Dados Relacional desenvolvido em **MySQL**, focado na manipulação, consulta avançada e automação de rotinas para o ecossistema de uma loja de varejo de tecnologia (**TechStore**).

---

##  Contextualização e Cenário

A operação de um e-commerce ou loja física de eletrônicos exige agilidade na consulta de estoque, rastreamento de pedidos e segurança no acesso às informações cadastrais dos clientes. Sem uma camada estruturada de consultas e rotinas automatizadas no banco de dados, a operação enfrenta gargalos como:

- Lentidão na geração de relatórios gerenciais e cruzamento de vendas;
- Exposição desnecessária de dados sensíveis (como CPF) para equipes que precisam apenas de dados de contato;
- Repetição de regras de negócio na aplicação (como cálculos de impostos e inserção padronizada de registros).

---

## Objetivo do Projeto

Implementar soluções em SQL no banco de dados `loja_tech` para resolver problemas reais de negócio, dividindo a entrega em três pilares técnicos:

1. **Extração e Análise de Dados:** Consultas complexas com filtros, agrupamentos e junções (`INNER JOIN`).
2. **Automação de Rotinas:** Criação de *Stored Procedures* parametrizadas (`IN` e `OUT`) para operações de CRUD e regras de negócio.
3. **Arquitetura e Boas Práticas:** Análise comparativa entre *Views* e *Stored Procedures* aplicada a cenários corporativos.

---

## Tecnologias Utilizadas

- **MySQL 8.0+:** Sistema Gerenciador de Banco de Dados Relacional (SGBD).
- **MySQL Workbench:** Ambiente utilizado para escrita, execução e validação dos scripts SQL.

---

## Estrutura do Repositório

```text
banco-de-dados-loja-tech/
├── resolucao_atividades.sql   # Script completo contendo as Consultas (Parte 1) e Procedures (Parte 2)
└── README.md                  # Documentação técnica e análise teórica (Parte 3)
```

---

## Como Executar o Projeto

### Pré-requisitos
- Ter o **MySQL Server** instalado e em execução.
- Ter o **MySQL Workbench** (ou outro cliente SQL de sua preferência).
- Ter a estrutura base e os dados populados do banco `loja_tech`.

### Passo a passo
1. Clone este repositório ou baixe o arquivo `resolucao_atividades.sql`.
2. Abra o **MySQL Workbench** e conecte-se à sua instância local.
3. Certifique-se de que o banco `loja_tech` está selecionado como padrão:
   ```sql
   USE loja_tech;
   ```
4. Vá em **File → Open SQL Script**, selecione o arquivo `resolucao_atividades.sql` e execute os blocos desejados utilizando o ícone de raio (``).

> **Nota sobre as Procedures:** O script utiliza `DROP PROCEDURE IF EXISTS` e altera temporariamente o delimitador padrão para `//` (`DELIMITER //`), garantindo que o código possa ser reexecutado sem erros de conflito ou sintaxe.

---

## Detalhamento Técnico das Entregas

### Parte 1: Consultas Analíticas (DQL)
Desenvolvimento de **10 consultas SQL** voltadas para a tomada de decisão, explorando:
- **Junções de Tabelas (`INNER JOIN`):** Cruzamento relacional entre clientes, pedidos, itens de pedido, produtos e categorias.
- **Filtros Avançados (`WHERE`, `LIKE`, `HAVING`):** Segmentação de dados específicos e filtragem pós-agrupamento.
- **Funções de Agregação (`COUNT`, `SUM`, `AVG`):** Cálculo de faturamento, ticket médio e volume de vendas.

---

### Parte 2: Rotinas Armazenadas (*Stored Procedures*)
Implementação de **5 rotinas armazenadas** no banco de dados para encapsular operações frequentes e garantir integridade:

| Tipo de Operação | Recursos SQL Utilizados | Finalidade |
| :--- | :--- | :--- |
| **Listagem e Busca** | Parâmetros `IN`, `SELECT`, `JOIN` | Consultar registros específicos de forma otimizada e reutilizável. |
| **Inserção de Dados** | Parâmetros `IN`, `INSERT INTO` | Padronizar o cadastro de novos registros no sistema. |
| **Atualização** | Parâmetros `IN`, `UPDATE` | Modificar estados ou valores existentes com segurança. |
| **Retorno de Métricas** | Parâmetros `OUT`, `INTO` | Processar cálculos internos e devolver o resultado diretamente em variáveis de saída. |

---

### Parte 3: Estudo de Caso — *Views* vs. *Stored Procedures*

Análise arquitetural de **5 cenários práticos** onde o uso de **Views** é tecnicamente superior ao de *Stored Procedures*:

1. **Segurança e Ocultação de Dados (*Data Masking*):**
   - *Cenário:* O time de marketing precisa acessar nomes e e-mails para campanhas, mas não deve visualizar documentos como o CPF.
   - *Solução:* Uma `VIEW` expõe apenas as colunas permitidas, funcionando como uma camada de abstração e segurança sem exigir a execução de rotinas.

2. **Integração com Ferramentas de BI (*Business Intelligence*):**
   - *Cenário:* Conexão do banco com plataformas como Power BI, Tableau ou Looker.
   - *Solução:* Ferramentas de BI consomem tabelas e `VIEWS` nativamente como fontes de dados, enquanto a chamada de *Procedures* (especialmente com parâmetros `OUT`) exige configurações complexas ou não é suportada.

3. **Simplificação de Consultas com Múltiplos `JOINs`:**
   - *Cenário:* Relatórios recorrentes que cruzam `produtos`, `categorias`, `pedidos` e `itens_pedido`.
   - *Solução:* Encapsular os `JOINs` em uma `VIEW` (ex: `vw_pedidos_detalhados`) permite que a aplicação faça apenas um `SELECT` simples, reduzindo a duplicação de código.

4. **Isolamento contra Refatoração de Esquema:**
   - *Cenário:* Necessidade futura de dividir ou normalizar a tabela `clientes` sem quebrar sistemas legados.
   - *Solução:* Cria-se uma `VIEW` com o nome original da tabela unindo as novas estruturas, mantendo a compatibilidade transparente para as aplicações consumidoras.

5. **Cálculos Padronizados em Tempo Real (*On-the-fly*):**
   - *Cenário:* Exibição constante do valor final de produtos já com impostos locais aplicados.
   - *Solução:* A `VIEW` entrega a coluna calculada dinamicamente no momento da leitura (`SELECT`), dispensando rotinas de atualização (`UPDATE`) que alterariam os dados físicos armazenados.

---

##  Conceitos Praticados

- Modelagem Relacional e Integridade Referencial;
- Manipulação e Consulta de Dados (DML / DQL);
- Encapsulamento de Regras de Negócio no SGBD;
- Controle de Delimitadores e Boas Práticas de Scripting SQL.

---

## Autoria

Desenvolvido por **Laraynny Santana** como atividade prática da disciplina de Banco de Dados.
