# 🗺️ Pipeline Cloud Serverless: Balança Comercial do Polo Industrial de Manaus (SUFRAMA)

## 📌 Visão Geral do Projeto
Este projeto implementa uma arquitetura de dados moderna, escalável e de **baixo custo (FinOps)** utilizando a nuvem AWS para auditar e monitorar o fluxo de importações e exportações do município de Manaus (polo tecnológico e industrial estratégico do Brasil). 

Os dados analíticos foram extraídos das bases oficiais de Dados Abertos de Comércio Exterior do Governo Federal (**MDIC/Comex Stat**).

---

## 🖼️ Dashboard Executivo
![Visualização do Painel](./dashboard_preview.png)

---

## 🏗️ Arquitetura da Solução e Boas Práticas de FinOps
O pipeline foi desenhado para ser **100% serverless**, eliminando custos com servidores ligados 24/7 e mantendo a infraestrutura totalmente dentro do **AWS Free Tier (Custo Zero)**:

1. **Data Lakehouse (Amazon S3):** Armazenamento dos arquivos brutos organizados por estruturas de partição (`Tipo_Operacao=.../ano=.../`). Isso garante que futuras consultas escaneiem apenas o volume estritamente necessário de dados.
2. **Catálogo & Consultas (Amazon Athena DDL):** Criação das tabelas analíticas externas via código SQL nativo, eliminando a dependência de ferramentas automáticas pagas de varredura (Glue Crawlers) e reduzindo o consumo de DPUs de processamento.
3. **Analytics Engineering (Power BI & DAX):** Conexão direta via driver ODBC ao Athena. Tratamento de tipos primitivos de dados e resolução de ordenações temporais cronológicas a nível de modelo.

---

## 📊 Diagnóstico e Insights de Negócio
O dashboard aponta um saldo comercial líquido de **-$15,03 Bilhões**. Esse indicador reflete fielmente o ecossistema econômico real da Zona Franca de Manaus (SUFRAMA):
* **Alta Importação:** O polo atua fortemente na compra internacional de componentes e insumos industriais de alta tecnologia para manufatura local (representada pelo volume em azul nas barras).
* **Distribuição Nacional:** Após a industrialização, os produtos finais (eletrodomésticos, eletrônicos, motocicletas) são escoados para o mercado de consumo interno brasileiro (comércio interestadual), o que não gera registros de exportação internacional nas bases do MDIC (justificando as pequenas barras verdes de exportação externa).

---

## 🛠️ Tecnologias Utilizadas
* **Cloud Provider:** AWS (S3, Athena, IAM Cloud Security)
* **Linguagem:** SQL Avançado (Presto/Athena Engine)
* **Engenharia de Negócios:** Power BI Desktop & Fórmulas DAX Otimizadas
* **Modelagem de Dados:** Star Schema (Tabela Fato `fComex`)

---

## 🚀 Como Executar as Consultas no Athena
Os códigos completos de infraestrutura como código (DDL) e as Views otimizadas estão disponíveis na pasta `/scripts_sql` deste repositório.

---
✉️ **Contato:**
* **LinkedIn:** https://www.linkedin.com/in/adson-coelho/
* **E-mail:** adson.coelho@gmail.com
