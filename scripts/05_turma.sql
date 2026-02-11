USE SistemaMatriculas;
GO

CREATE TABLE Turma (
id_turma INT IDENTITY(1,1),
id_curso INT NOT NULL,
id_professor INT NOT NULL,
ano_letivo SMALLINT NOT NULL
	CONSTRAINT DF_Turma_Ano DEFAULT YEAR(GETDATE()),
semestre TINYINT NOT NULL,
total_vagas INT NOT NULL,

CONSTRAINT PK_Turma PRIMARY KEY (id_turma),
CONSTRAINT FK_Turma_Curso FOREIGN KEY(id_curso) REFERENCES Curso(id_curso),
CONSTRAINT FK_Turma_Professor FOREIGN KEY(id_professor) REFERENCES Professor(id_professor),
CONSTRAINT CK_Turma_Semestre CHECK (semestre IN(1,2)),
CONSTRAINT CK_Turma_Ano CHECK (ano_letivo > 2000)
);