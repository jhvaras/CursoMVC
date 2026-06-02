use DBCARRITO
go

IF OBJECT_ID('sp_RegistrarUsuario', 'P') IS NOT NULL
    DROP PROCEDURE sp_RegistrarUsuario;
GO

create proc sp_RegistrarUsuario(
@Nombres varchar(100),
@Apellidos varchar(100),
@Correo varchar(100),
@Clave varchar(100),
@Activo bit,
@Mensaje varchar(500) output,
@Resultado int output
)
as 
begin 
    SET @Resultado = 0 
    IF NOT EXISTS (SELECT * FROM USUARIO WHERE Correo = @Correo)
    begin 
        insert into USUARIO(Nombres,Apellidos,Correo,Clave,Activo) values
        (@Nombres,@Apellidos,@Correo,@Clave,@Activo)
        set @Resultado = SCOPE_IDENTITY()
    end
    else
        set @Mensaje = 'El Correo del usuario ya existe'
end
go


IF OBJECT_ID('sp_EditarUsuario', 'P') IS NOT NULL
    DROP PROCEDURE sp_EditarUsuario;
GO

create proc sp_EditarUsuario(
@IdUsuario int,
@Nombres varchar(100),
@Apellidos varchar(100),
@Correo varchar(100), 
@Activo bit,
@Mensaje varchar(500) output,
@Resultado int output
)
as 
begin 
    SET @Resultado = 0 
    IF NOT EXISTS (SELECT * FROM USUARIO WHERE Correo = @Correo and IdUsuario !=@IdUsuario)
    begin 
        update top (1) usuario set 
        Nombres = @Nombres,
        Apellidos = @Apellidos,
        Correo = @Correo,
        Activo = @Activo
        where IdUsuario = @IdUsuario 
        set @Resultado = 1
    end
    else
        set @Mensaje = 'El Correo del usuario ya existe'
end
go

IF OBJECT_ID('sp_EliminarUsuario', 'P') IS NOT NULL
    DROP PROCEDURE sp_EliminarUsuario;
GO

create proc sp_EliminarUsuario(
@IdUsuario int,
@Mensaje varchar(500) output,
@Resultado int output
)
as 
begin 
    SET @Resultado = 0 
    IF EXISTS (SELECT * FROM USUARIO WHERE IdUsuario = @IdUsuario )
    begin 
        delete top (1) from usuario where IdUsuario =  @IdUsuario 
        set @Resultado = 1
    end
    else
        set @Mensaje = 'El Correo del usuario ya existe'
end
go