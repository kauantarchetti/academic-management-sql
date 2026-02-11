USE SistemaMatriculas;
GO

CREATE TABLE Curso(
id_curso INT IDENTITY (1,1),
nome_curso VARCHAR(100) NOT NULL,
carga_horaria INT NOT NULL,
status VARCHAR(10) NOT NULL
	CONSTRAINT DF_Curso_Status DEFAULT 'ATIVO',

CONSTRAINT PK_Curso PRIMARY KEY (id_curso),
CONSTRAINT UQ_Curso_Nome UNIQUE (nome_curso),
CONSTRAINT CK_Curso_CargaHoraria CHECK (carga_horaria BETWEEN 30 AND 5000),
CONSTRAINT CK_Curso_Status CHECK (status IN ('ATIVO','INATIVO'))
);


ALTER TABLE Curso
ADD id_departamento INT NOT NULL
	CONSTRAINT DF_Curso_Departamento DEFAULT 1;

ALTER TABLE Curso
ADD CONSTRAINT FK_Curso_Departamento
FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento);