use garutti

create trigger agenda_trigger
on dbo.agenda
after insert
as 
begin
	print ('Hellow Word!');
End

Insert into agenda
values('Edu', 'av 123', '123456', 'edu@email')

create or alter trigger agenda_trigger
on dbo.agenda
after insert
as
begin
	declare
		@Nome varchar(50),
		@Email varchar(100)

	select
		@Nome = inserted.nome,
		@Email = inserted.email
	from inserted

	print(@Nome+', '+@Email+' Inserido com sucesso')
end

Insert into agenda
values('Eric', 'av 123', '123456', 'ERIC@email')

create or alter Trigger tg_agenda_instead
on agenda
instead of insert
as
begin
	declare
		@Nome varchar(50),
		@Email varchar(100)
	select
		@Nome = inserted.nome,
		@Email = inserted.email
	from inserted

	if Exists(Select nome, email from agenda
			  where nome= @nome)
	  print('Esse nome ja existe na agenda')
	else 
		Insert into agenda(nome, email) values
		(@nome, @email)
end

select * from agenda
