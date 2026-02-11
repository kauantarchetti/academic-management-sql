USE SistemaMatriculas;
GO

CREATE TABLE Aluno(
id_aluno INT IDENTITY(1,1),
nome_aluno VARCHAR(50) NOT NULL,
sobrenome_aluno VARCHAR(50) NOT NULL,
email_aluno VARCHAR(150) NOT NULL,
cpf_aluno VARCHAR(11) NOT NULL,
data_nascimento_aluno DATE NOT NULL,

CONSTRAINT PK_Aluno PRIMARY KEY (id_aluno),
CONSTRAINT UQ_Aluno_Email UNIQUE (email_aluno),
CONSTRAINT UQ_Aluno_CPF UNIQUE (cpf_aluno),
CONSTRAINT CK_Aluno_CPF CHECK (LEN(cpf_aluno) = 11),
CONSTRAINT CK_Aluno_CPF_NUM CHECK (cpf_aluno NOT LIKE '%[^0-9]%')
);