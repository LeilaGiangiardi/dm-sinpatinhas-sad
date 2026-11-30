# Data Mart SinPatinhas — SAD (UFRPE / UAST)

Data Mart desenvolvido para a disciplina de **Sistemas de Apoio à Decisão (SAD)** da **UFRPE / UAST** (Profa. Ellen Souza), analisando os **930.442 cadastros** de cães e gatos do **SinPatinhas (MMA)** em **5.398 municípios brasileiros** (2025), cruzados com a base do **IBGE**.

**Autores:**
* Leila Giangiardi (`leila.giangiardi@ufrpe.br`)
* Gabriel Michalski (`gabriel.michalski@ufrpe.br`)

---

## Tecnologias Utilizadas

* **Banco de Dados:** PostgreSQL (`dw_sinpatinhas` / `schema dw` — Esquema Estrela)
* **ETL:** Pentaho Data Integration (PDI / Spoon)
* **OLAP e Dashboard:** Microsoft Power BI Desktop

---

## Estrutura do Projeto

```text
├── README.md
├── dicionario-de-dados-sinpatinhas.pdf
├── simulacao_10_fatos.xlsx
├── sql/
│   └── ddl_dw_sinpatinhas.sql
├── etl/
│   ├── 01_carga_dim_tempo.ktr
│   ├── 02_carga_dim_municipio.ktr
│   ├── 03_carga_dim_perfil.ktr
│   └── 04_carga_fato_cadastros.ktr
├── olap/
│   ├── painel_sinpatinhas.pbix
│   └── painel_sinpatinhas.pdf
└── docs/
    └── documentacao-projeto-sinpatinhas.pptx
```

---

## Como Executar

1. **Power BI (OLAP):** abra o arquivo `olap/painel_sinpatinhas.pbix` no Power BI Desktop (todos os dados já estão embarcados em modo Importar).
2. **Banco + ETL:** crie o banco `dw_sinpatinhas` no PostgreSQL, execute `sql/ddl_dw_sinpatinhas.sql`, coloque os CSVs na pasta `etl/` e rode as transformações no Pentaho na ordem `01` → `04`.