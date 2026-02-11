USE SistemaMatriculas
GO

INSERT INTO Aluno (nome_aluno,sobrenome_aluno,email_aluno,cpf_aluno,data_nascimento_aluno)
VALUES ('Kauan','Tarchetti','kauantarchetti@gmail.com','00000000000','20061004');

INSERT INTO Departamento (nome_departamento,descricao_departamento,status)
VALUES ('Tecnologia da Informação', 'Desenvolvimento de Sistemas e Ciência de Dados','ATIVO');

INSERT INTO Professor (nome_professor, sobrenome_professor, email_professor, cpf_professor, data_nascimento_professor)
VALUES ('Lucas', 'Fernandes', 'lucasfernandes@gmail.com', '00000000001', '19800125');

INSERT INTO Curso (nome_curso, carga_horaria, status)
VALUES ('SQL Server', 90, 'ATIVO');

INSERT INTO Turma (id_curso,id_professor,ano_letivo,semestre,total_vagas)
VALUES (1,1,2026,1,100);

INSERT INTO Matricula(id_aluno, id_turma, status, nota_final)
VALUES (1,1,'ATIVO', NULL);