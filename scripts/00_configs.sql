DECLARE @BasePath VARCHAR(500) = 'C:\SQL\data\';
DECLARE @SQL NVARCHAR(MAX);

SET @SQL = 'INSERT INTO Departamento (nome_departamento,descricao_departamento,status)
SELECT 
    nome_departamento,descricao_departamento,status
FROM OPENROWSET(
    BULK ''' + @BasePath + 'departamentos.csv'',
    FORMATFILE = ''' + @BasePath + 'departamentos.xml'',
CODEPAGE = ''65001'',
FIRSTROW = 2
) AS DepartamentosCSV;
';

EXEC(@SQL);


SET @SQL = 'INSERT INTO Curso (nome_curso,carga_horaria,status,id_departamento)
SELECT 
    nome_curso,carga_horaria,status,id_departamento
FROM OPENROWSET(
    BULK ''' + @BasePath + 'cursos.csv'',
    FORMATFILE = ''' + @BasePath + 'cursos.xml'',
CODEPAGE = ''65001'',
FIRSTROW = 2
) AS CursosCSV;
';

EXEC(@SQL);

SET @SQL = 'INSERT INTO Professor(nome_professor,sobrenome_professor,email_professor,cpf_professor,data_nascimento_professor,id_departamento)
SELECT 
    nome_professor,sobrenome_professor,email_professor,cpf_professor,data_nascimento_professor,id_departamento
FROM OPENROWSET(
    BULK ''' + @BasePath + 'professores.csv'',
    FORMATFILE = ''' + @BasePath + 'professores.xml'',
CODEPAGE = ''65001'',
FIRSTROW = 2
) AS ProfessoresCSV;
';

EXEC(@SQL);

SET @SQL = 'INSERT INTO Aluno(nome_aluno,sobrenome_aluno,email_aluno,cpf_aluno,data_nascimento_aluno)
SELECT 
    nome_aluno,sobrenome_aluno,email_aluno,cpf_aluno,data_nascimento_aluno
FROM OPENROWSET(
    BULK ''' + @BasePath + 'alunos.csv'',
    FORMATFILE = ''' + @BasePath + 'alunos.xml'',
CODEPAGE = ''65001'',
FIRSTROW = 2
) AS AlunosCSV;
';

EXEC(@SQL);

SET @SQL = 'INSERT INTO Turma(id_curso,id_professor,ano_letivo,semestre,total_vagas)
SELECT 
    id_curso,id_professor,ano_letivo,semestre,total_vagas
FROM OPENROWSET(
    BULK ''' + @BasePath + 'turmas.csv'',
    FORMATFILE = ''' + @BasePath + 'turmas.xml'',
CODEPAGE = ''65001'',
FIRSTROW = 2
) AS TurmasCSV;
';

EXEC(@SQL);

SET @SQL = 'INSERT INTO Matricula(id_aluno,id_turma,data_matricula,status,nota_final)
SELECT 
    id_aluno,id_turma,data_matricula,status,nota_final
FROM OPENROWSET(
    BULK ''' + @BasePath + 'matriculas.csv'',
    FORMATFILE = ''' + @BasePath + 'matriculas.xml'',
CODEPAGE = ''65001'',
FIRSTROW = 2
) AS MatriculasCSV;
';

EXEC(@SQL);

