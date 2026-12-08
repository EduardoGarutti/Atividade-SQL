use matricula_garutti;

CREATE TABLE Aluno(
	ra int identity(1,1) not null,
	nome varchar(150) not null,
	cpf varchar(11) not null,

	constraint pk_aluno primary key (ra),
	constraint uq_Aluno_cpf unique (cpf)
);

CREATE TABLE Aluno_fone(
	ra int not null,
	telefone varchar(15) not null,
	tipo varchar(20)

	constraint pk_Aluno_fone primary key (ra, telefone),
	constraint fk_AlunoFone_Aluno foreign key (ra) references Aluno(ra)
);

CREATE TABLE Matricula(
	ra int not null,
	id int identity (1,1) not null,
	ano int not null,
	semestre int not null,
	situacao char(1) default 'A',

	constraint pk_Matricula primary key (ra, ano, semestre),
	constraint fk_Matricula_Aluno foreign key (ra) references Aluno(ra),
	constraint uq_Matricula_id unique (id)
);

CREATE TABLE Disciplina(
	id int identity (1,1) not null,
	nome varchar(50) not null,
	ementa varchar(100) not null,
	carga_horaria int not null,

	constraint pk_Disciplina primary key (id)
);

CREATE TABLE Disciplina_Matricula(
	id_matricula int not null,
	id_disciplina int not null,
	id_disciplina_matricula int identity (1,1) not null,
	nota1 float,
	nota2 float,
	faltas int,
	sub float,
	media float,
	situacao varchar(10) default ('cursando'),

	constraint pk_disciplina_matricula primary key (id_matricula, id_disciplina),
	constraint fk_dm_matricula foreign key (id_matricula) references Matricula(id),
	constraint fk_dm_disciplina foreign key (id_disciplina) references Disciplina(id),
	constraint uq_disciplina_matricula unique (id_disciplina_matricula)
);

insert into aluno (nome, cpf) -- 3
values('Eduardo', '12332145688'),
('Eric', '45678912344'),
('Raul', '33322211100')

Insert into Aluno_fone
values(1 , '12332123434', 'Comercial'),
(2, '444333225', 'residencial'),
(3, '7474646463', 'pessoal');

insert into matricula(ra, ano, semestre) -- 3 matriculas
values(1, 2026, 1),
(2, 2026, 1),
(3, 2027, 1)


insert into Disciplina (nome, ementa, carga_horaria) -- 7 disciplinas
values ('Banco de dados', 'Banco de dados relacional', 40),
('Engenharia de software', 'Engenharia de Software', 60),
('Estrutura de dados', 'Estrutura de dados avançados', 30),
('P.O.O. C#', 'programação orientada a objetos com c#', 50),
('I.A. Avançada', 'Inteligencia artificial avançada', 60),
('Projeto Integrado III', 'Projeto Integrado III', 30),
('Arquitetura de Microprocessadores II', 'Arquitetura de microprocessadores parte 2', 60)

insert into Disciplina_Matricula(id_matricula, id_disciplina, nota1, nota2, sub, faltas, media, situacao)
values (1,4,10,10,null ,0, 10, 'aprovado'),
(1,2,5,7,9,3,6, 'Reprovado'),
(1,6,4,9,9,0,9, 'aprovado'),
(2,3, 1, 10, 6, 5, 8, 'aprovado'),
(2,7, 10,4,null,8, 7, 'aprovado'),
(2,6,5,8,null,2,6.5, 'aprovado'),
(3,4,7,8,9,0,8.5, 'aprovado'),
(3,5,10,10,null,0,10, 'aprovado')

Select 
	a.ra as RA, 
	a.nome as Aluno,
	a.cpf as CPF,
	m.id as 'Codigo Matricula', 
	m.ano , 
	m.semestre, m.situacao,
	d.id as 'Sigla Disciplina', 
	d.nome as Disciplina, 
	d.carga_horaria as 'Carga Horaria',
	dm.faltas as Faltas,
	(d.carga_horaria - dm.faltas) as Presença ,
	dm.nota1 as 'Nota 1', dm.nota2 as 'Nota 2',
	dm.sub as Substitutiva, 
	dm.media as 'Média final', 
	dm.situacao
from Aluno a 
join Matricula m 
	on a.ra = m.ra
join Disciplina_Matricula dm 
	on m.id = dm.id_matricula
join Disciplina d 
	on d.id = dm.id_disciplina

Select ra, nome, cpf from Aluno

Select a.nome, af.telefone, af.tipo
from Aluno a
right join Aluno_fone af on a.ra = af.ra;

Select m.id as Matricula, a.nome, m.ano, m.semestre, m.situacao
from matricula m
left join aluno a on m.ra=a.ra

Select id, nome, ementa, carga_horaria
from Disciplina