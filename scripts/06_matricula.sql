USE SistemaMatriculas
GO

CREATE TABLE Matricula(
id_matricula INT IDENTITY(1,1),
id_aluno INT NOT NULL,
id_turma INT NOT NULL,
data_matricula DATE NOT NULL
	CONSTRAINT DF_Data_Matricula DEFAULT GETDATE(),
status VARCHAR(15) NOT NULL
	CONSTRAINT DF_Status_Matricula DEFAULT 'ATIVO',
nota_final DECIMAL(4,2) NULL,

CONSTRAINT PK_Matricula PRIMARY KEY(id_matricula),
CONSTRAINT FK_Matricula_Aluno FOREIGN KEY(id_aluno) 
REFERENCES Aluno(id_aluno),
CONSTRAINT FK_Matricula_Turma FOREIGN KEY(id_turma)
REFERENCES Turma(id_turma),
CONSTRAINT UQ_Aluno_Turma UNIQUE (id_aluno,id_turma),
CONSTRAINT CK_Matricula_Status CHECK (status IN('ATIVO','TRANCADO','CONCLUIDO', 'CANCELADO')),
CONSTRAINT CK_Matricula_Nota CHECK (nota_final BETWEEN 0 AND 10)
);

