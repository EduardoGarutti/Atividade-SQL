use matricula_garutti;

create or alter trigger calculo_media
on Disciplina_matricula
after update
as
begin
	declare
		@Nota1 float,
		@Nota2 float,
		@sub float,
		@id int,
		@faltas int,
		@media float
	Select 
		@Nota1 = inserted.nota1,
		@Nota2 = inserted.nota2,
		@sub = inserted.sub,
		@id = inserted.id_disciplina_matricula,
		@faltas = inserted.faltas
	from inserted  

	if(@Nota1 is not null or @Nota2 is not null)
	begin
		if(@Nota1 is null)
		begin
			Set @Nota1 = 0
		end

		else if (@Nota2 is null)
		begin
			Set @Nota2 = 0
		end

		if(@sub is not null)
		begin
			if (@nota1 > @nota2)
				Set @Nota2 = @sub
			else
				Set @Nota1 = @sub
		end
	end

	Set @media = (@nota1+@nota2) / 2
	Update Disciplina_matricula
	set media = @media
	where id_disciplina_matricula = @id

	if(@faltas >= (Select d.carga_horaria 
					from disciplina d 
					join inserted i 
						on d.id = i.id_disciplina) 
						* 0.25)
	begin
		Update Disciplina_matricula
		set situacao = 'REPFALTA'
		where id_disciplina_matricula = @id
	end

	else
	begin
		if(@media is not null)
		begin
			if (@media >= 6)
			begin
				Update Disciplina_matricula
				set situacao = 'Aprovado'
				where id_disciplina_matricula = @id
			end
		else
		begin
			Update Disciplina_matricula
			set situacao = 'Reprovado'
			where id_disciplina_matricula = @id
		end
	end
	end
end

select * from Disciplina_Matricula;

insert into Disciplina_Matricula (id_matricula, id_disciplina, faltas)values
(2,2,7)

update Disciplina_Matricula
set faltas = 20
where id_disciplina_matricula = 13;