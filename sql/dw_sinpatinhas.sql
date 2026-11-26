-- ============================================================================
-- PROJETO: Data Mart SinPatinhas - Censo Demográfico Animal (SAD - UFRPE/UAST)
-- SCRIPT:  dw_sinpatinhas.sql
-- OBJETIVO: Criação do schema dw, tabelas dimensionais, tabela fato e índices
-- ============================================================================

CREATE SCHEMA IF NOT EXISTS dw;

-- 1. Dimensão Tempo (hierarquia: Ano -> Semestre -> Trimestre -> Mês -> Dia)
CREATE TABLE dw.dim_tempo (
    sk_tempo INTEGER PRIMARY KEY,          -- Formato YYYYMMDD (ex: 20250514)
    data_completa DATE NOT NULL UNIQUE,
    ano INTEGER NOT NULL,
    semestre INTEGER NOT NULL,
    trimestre INTEGER NOT NULL,
    mes INTEGER NOT NULL,
    nome_mes VARCHAR(20) NOT NULL,
    dia INTEGER NOT NULL,
    dia_semana VARCHAR(20) NOT NULL,
    flag_fim_semana VARCHAR(3) NOT NULL    -- 'Sim' ou 'Não'
);

-- 2. Dimensão Município (hierarquia: Região -> UF -> Município)
CREATE TABLE dw.dim_municipio (
    sk_municipio SERIAL PRIMARY KEY,
    id_municipio_ibge INTEGER NOT NULL UNIQUE,
    nome_municipio VARCHAR(150) NOT NULL,
    uf CHAR(2) NOT NULL,
    regiao VARCHAR(30) NOT NULL
);

-- 3. Dimensão Perfil do Animal
CREATE TABLE dw.dim_perfil_animal (
    sk_perfil_animal SERIAL PRIMARY KEY,
    especie VARCHAR(30) NOT NULL,
    sexo VARCHAR(30) NOT NULL,
    cor_pelagem VARCHAR(50) NOT NULL,
    faixa_etaria VARCHAR(30) NOT NULL,
    UNIQUE (especie, sexo, cor_pelagem, faixa_etaria)
);

-- 4. Tabela Fato Cadastros (id_animal = Dimensão Degenerada; qtd_cadastros = Métrica Aditiva)
CREATE TABLE dw.fato_cadastros (
    id_fato SERIAL PRIMARY KEY,
    sk_tempo INTEGER NOT NULL REFERENCES dw.dim_tempo(sk_tempo),
    sk_municipio INTEGER NOT NULL REFERENCES dw.dim_municipio(sk_municipio),
    sk_perfil_animal INTEGER NOT NULL REFERENCES dw.dim_perfil_animal(sk_perfil_animal),
    id_animal BIGINT NOT NULL UNIQUE,
    qtd_cadastros INTEGER NOT NULL DEFAULT 1
);

-- 5. Índices nas chaves estrangeiras para otimização de consultas OLAP
CREATE INDEX idx_fato_tempo ON dw.fato_cadastros(sk_tempo);
CREATE INDEX idx_fato_municipio ON dw.fato_cadastros(sk_municipio);
CREATE INDEX idx_fato_perfil ON dw.fato_cadastros(sk_perfil_animal);