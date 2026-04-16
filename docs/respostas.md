Imagem do DER (Diagrama Entidade-Relacionamento) 
![alt text](<postgres 5 - postgres - academico.png>) 
![alt text](<postgres 5 - postgres - public.png>)

# 📘 Projeto Banco de Dados Acadêmico

## 2. Projeto e Normalização

### 1ª Forma Normal (1NF)
A planilha original apresentava dados repetidos e não atômicos. Foi realizada a separação em registros únicos, garantindo atomicidade.

### 2ª Forma Normal (2NF)
Dependências parciais foram removidas, separando os dados em tabelas distintas: aluno, disciplina, docente e matrícula.

### 3ª Forma Normal (3NF)
Dependências transitivas foram eliminadas. Informações como docente e disciplina passaram a existir em tabelas próprias.

---

## 🧩 Modelo Lógico do Banco de Dados

### Tabela: aluno
- id_matricula INT (PK)
- nome VARCHAR(100)
- email VARCHAR(100)
- endereco VARCHAR(100)
- ativo BOOLEAN

### Tabela: disciplina
- cod_disciplina VARCHAR(10) (PK)
- nome VARCHAR(100)
- carga_h INT
- ativo BOOLEAN

### Tabela: docente
- id_docente SERIAL (PK)
- nome VARCHAR(100)
- ativo BOOLEAN

### Tabela: matricula
- id_matricula INT (FK)
- ciclo VARCHAR(10)
- ativo BOOLEAN

### Tabela: matricula_disciplina
- id_matricula INT (FK)
- cod_disciplina VARCHAR(10) (FK)
- id_docente INT (FK)
- nota NUMERIC(3,1)
- data_ingresso DATE
- operador VARCHAR(10)
- ativo BOOLEAN

---

## 🔐 3. Segurança e Governança

Foi implementado Soft Delete com a coluna `ativo`, evitando exclusão física.

### Perfis:

- professor_role:
  - UPDATE apenas na coluna nota
  - sem acesso ao email

- coordenador_role:
  - acesso total aos schemas

---

## 📊 4. Consultas

### Matriculados
```sql
SELECT a.nome, d.nome, m.ciclo
FROM academico.matricula m
JOIN academico.aluno a ON a.id_matricula = m.id_matricula
JOIN academico.matricula_disciplina md ON md.id_matricula = m.id_matricula
JOIN academico.disciplina d ON d.cod_disciplina = md.cod_disciplina
WHERE m.ciclo = '2026/1';