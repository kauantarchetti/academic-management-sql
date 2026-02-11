USE SistemaMatriculas
GO

-- Selecionar aluno com a nota final 0 utilizando subconsulta
SELECT nome_aluno,sobrenome_aluno
FROM Aluno
Where id_aluno IN (
	SELECT id_aluno
	FROM Matricula
	WHERE nota_final = 0
)
ORDER BY nome_aluno;

-- Selecionar os 3 Cursos com maiores Cargas Horarias
SELECT TOP 3 WITH TIES nome_curso,carga_horaria
FROM Curso
ORDER BY carga_horaria DESC;

-- Selecionar O Nome do Curso, ano letivo, data matricula e nome do aluno Inscrito Usando O JOIN
SELECT
	C.nome_curso,
	T.ano_letivo,
	M.data_matricula,
	A.nome_aluno
FROM Matricula M
JOIN Turma T ON M.id_turma = T.id_turma
JOIN Curso C ON T.id_curso = C.id_curso
JOIN Aluno A ON M.id_aluno = A.id_aluno

-- Consultar pelo(s) Aluno(s) que estão com o status do curso TRANCADO
SELECT
	A.nome_aluno,
	M.status
FROM Aluno A
JOIN Matricula M ON M.id_aluno = A.id_aluno
WHERE M.status = 'TRANCADO';

-- View de Relatório acadêmico
CREATE VIEW vw_ResumoAcademico AS
SELECT 
	A.nome_aluno + ' ' + A.sobrenome_aluno AS Aluno,
	C.nome_curso AS Curso,
	D.nome_departamento AS Departamento
FROM Matricula M
JOIN Aluno A ON M.id_aluno = A.id_aluno
JOIN Turma T ON M.id_turma = T.id_turma
JOIN Curso C ON T.id_curso = C.id_curso
JOIN Departamento D ON C.id_departamento = D.id_departamento;

SELECT * FROM vw_ResumoAcademico;





