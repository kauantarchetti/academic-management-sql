# academic-management-sql
Este projeto foi desenvolvido como um estudo técnico focado na exploração das funcionalidades do Microsoft SQL Server. O objetivo principal foi implementar um Sistema de Registro Acadêmico, utilizando-o como cenário para aplicar recursos de DDL, DML e técnicas de ingestão e consulta de dados.

**O foco deste repositório foi colocar em prática as seguintes capacidades do SQL Server:**

**1. Modelagem Relacional e Integridade (DDL)**
  - Hierarquia de Dados: Estruturação de tabelas respeitando as dependências entre Departamentos, Professores, Cursos e Alunos.

  - Constraints de Negócio: Uso de PRIMARY KEY, FOREIGN KEY e CHECK CONSTRAINTS para garantir que o banco não aceite dados inconsistentes.

  - Auto-incremento: Implementação de IDENTITY para gestão automática de chaves primárias.

**2. Ingestão de Dados**
  - BULK INSERT: Estudo da performance e configuração do provedor OLE DB para importação de arquivos CSV.

**3. Consultas Analíticas (DQL)**
  - Exploração de Joins: Uso de INNER JOIN para consolidar dados de múltiplas tabelas em relatórios legíveis.

  - Subqueries: Aplicação de subconsultas para filtros dinâmicos baseados em estados de outras tabelas.

  - Cláusulas de Ranking: Utilização de TOP WITH TIES para lidar de forma técnica com empates em ordenações de carga horária.

**Organização dos Scripts**
- Os arquivos foram numerados de forma a seguir uma ordem lógica e de hierarquia:


##  Estrutura do Projeto

```bash
academic-management-sql/
│
├── data/
│   ├── departamentos.csv
│   ├── departamentos.xml
│   ├── cursos.csv
│   ├── cursos.xml
│   ├── professores.csv
│   ├── professores.xml
│   ├── alunos.csv
│   ├── alunos.xml
│   ├── turmas.csv
│   ├── turmas.xml
│   ├── matriculas.csv
│   └── matriculas.xml
│
├── scripts/
│   ├── 00_config.sql
│   ├── 01_aluno.sql
│   ├── 02_curso.sql
│   ├── 03_professor.sql
│   ├── 04_departamento.sql
│   ├── 05_turma.sql
│   ├── 06_matricula.sql
│   ├── 07_inserts.sql
│   └── 08_consultas.sql
│
└── README.md
```

