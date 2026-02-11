USE SistemaMatriculas;
GO

CREATE TABLE Departamento(
id_departamento INT IDENTITY(1,1),
nome_departamento VARCHAR(100) NOT NULL,
descricao_departamento VARCHAR(255) NOT NULL,
status VARCHAR(10) NOT NULL
	CONSTRAINT DF_Departamento_Status DEFAULT 'ATIVO',

CONSTRAINT PK_Departamento PRIMARY KEY (id_departamento),
CONSTRAINT UQ_Departamento_Nome UNIQUE (nome_departamento),
CONSTRAINT CK_Departamento_Status CHECK (status in('ATIVO','INATIVO'))
);

