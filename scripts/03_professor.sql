USE SistemaMatriculas;
GO

CREATE TABLE Professor (
id_professor INT IDENTITY(1,1),
nome_professor VARCHAR(50) NOT NULL,
sobrenome_professor VARCHAR(50) NOT NULL,
email_professor VARCHAR(150) NOT NULL,
cpf_professor VARCHAR(11) NOT NULL,
data_nascimento_professor DATE NOT NULL,

CONSTRAINT PK_Professor PRIMARY KEY (id_professor),
CONSTRAINT UQ_Email_Professor UNIQUE (email_professor),
CONSTRAINT UQ_CPF_Professor UNIQUE (cpf_professor),
CONSTRAINT CK_Professor_CPF CHECK (LEN(cpf_professor) = 11),
CONSTRAINT CK_Professor_CPF_NUM CHECK (cpf_professor NOT LIKE '%[^0-9]%')
);

ALTER TABLE Professor
ADD id_departamento INT NOT NULL
	CONSTRAINT DF_Professor_Departamento DEFAULT 1;

ALTER TABLE Professor
ADD CONSTRAINT FK_Professor_Departamento
FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento);