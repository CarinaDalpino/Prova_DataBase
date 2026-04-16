
---

# 🗄️ **2. `/sql/script.sql` (PRONTO)**

```sql
CREATE SCHEMA academico;
CREATE SCHEMA seguranca;

-- Tabelas
CREATE TABLE academico.aluno (
    id_matricula INT PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100),
    endereco VARCHAR(100),
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE academico.disciplina (
    cod_disciplina VARCHAR(10) PRIMARY KEY,
    nome VARCHAR(100),
    carga_h INT,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE academico.docente (
    id_docente SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE academico.matricula (
    id_matricula INT,
    ciclo VARCHAR(10),
    ativo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_matricula) REFERENCES academico.aluno(id_matricula)
);

CREATE TABLE academico.matricula_disciplina (
    id_matricula INT,
    cod_disciplina VARCHAR(10),
    id_docente INT,
    nota NUMERIC(3,1),
    data_ingresso DATE,
    operador VARCHAR(10),
    ativo BOOLEAN DEFAULT TRUE,

    FOREIGN KEY (id_matricula) REFERENCES academico.aluno(id_matricula),
    FOREIGN KEY (cod_disciplina) REFERENCES academico.disciplina(cod_disciplina),
    FOREIGN KEY (id_docente) REFERENCES academico.docente(id_docente)
);

-- Roles
CREATE ROLE professor_role;
CREATE ROLE coordenador_role;

GRANT SELECT, UPDATE(nota) ON academico.matricula_disciplina TO professor_role;
REVOKE SELECT(email) ON academico.aluno FROM professor_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA academico TO coordenador_role;

4. Consultas e Relatórios
