#  Exposición 

**Ficha:** 314555

**Instructor:** Jhon Corredor

**Aprendiz:** Mariana Valenzuela Penagos

Este md tiene como finalidad explicar acerca de LinQ y mapeadores.

## Índice

- [LINQ](#LINQ)
- [Características](#Características)
- [Ejemplo 1](#Ejemplo-1)
- [Ejemplo 2](#Ejemplo-2)
- [Ejemplo 3](#Ejemplo-3)
- [Ejemplo 4](#Ejemplo-4)
- [Ejemplo 5](#Ejemplo-5)
- [Mapeadores](#Mapeadores)
- [Tipos de mapeo](#Tipos-de-mapeo)
- [Ejemplo 1 Mapeo Objeto Relacional (ORM)](#Ejemplo-1-Mapeo-Objeto-Relacional (ORM))
- [Ejemplo 2 Mapeo Objeto y Objeto (DTOs)](#Ejemplo-2-Mapeo-Objeto-y-Objeto (DTOs))
- [Ejemplo 3 JSON y Objeto](#Ejemplo-3-JSON-y-Objeto)
- [Ejemplo 4 Mapeo XML y Objeto](#Ejemplo-4-Mapeo-XML-y-Objeto)
- [Ejemplo 5 manual](#Ejemplo-5-manual)
- [Dato especial](#Dato-especial)
- [Glosario y términos](#Glosario-y-términos )

## LINQ

También conocida como (Language Integrated Query) muy importantes en NET (C# y VB.NET) permite realizar consultas desde su propio lenguaje #C a distintas fuentes como; colecciones, bases de datos, XML, DataSets, servicios o entidades remotas. Maneja una sintaxis similas a SQL Server.

### Características
- Su sintaxis es unificada: usa la misma forma de escribir consultas para diferentes fuentes de datos.
- Fuertemente tipado: detecta errores al instante, es decir, en tiempo compilado, no en tiempo de ejecución.
- IntelliSense en Visual Studio: ofrece autocompletado y validación de tipos.
- Consulta diferida (Deferred Execution): la consulta no se ejecuta hasta que itera sobre los resultado como por ejemplo con for each.
- Integración con expresiones lambda: se combina con funciones lambda para escribir consultas más concisas.

### Ejemplo 1

Busca nombre por letra, en este caso la p.

![alt text](image-1.png)

La salida será esta.

> Pedro

> Pablo

### Ejemplo 2

Filtra por longitud del texto, muestra solo los nombres que tengan más de cuatro letras.

![alt text](image-3.png)

La salida será esta.

> Pedro

> Maria

> Pablo

> Luisa

### Ejemplo 3

Ordenar alfabéticamente los nombres, es decir de forma ascendente.

![alt text](image-4.png)

La salida será esta.

> Ana

> Beatriz

> Carlos

> Pedro

### Ejemplo 4

Selecciona y transforma datos, convierte los nombres en mayúsculas.

![alt text](image-5.png)

La salida será esta.

> ANA

> PEDRO

> MARIA

> PABLO

### Ejemplo 5

Mezcla consultas, muestra los nombres que terminan en la vocal a, ordenados de mayor a menor longitud.

List<string> nombres = new List<string> { "Ana", "Camila", "Sofia", "Pablo", "Lucia" };

![alt text](image-6.png)

La salida será esta.

> Camila

> Lucia

> Sofia

> Ana

## Mapeadores 

Los mapeadores o mappers se encargan de traducir datos de un formato a otro para que distintas partes del sistema puedan comunicarse sin problemas. N

## Tipos de mapeo

- Objeto–Relacional (ORM): Mapea clases y objetos del código a tablas de una base de datos, por ejemplo; usuario -> tabla usuario.

- Objeto–Objeto: Mapea una clase a otra dentro del mismo código, por ejemplo; usuario -> usuarioDTO

### Ejemplo 1 Mapeo Objeto Relacional (ORM)

En sql tenemos nuestra tabla usuarios.

![alt text](image-7.png)

Y en #C una clase.

![alt text](image-8.png)

El mapeador ORM (como Entity Framework) se encarga de conectar ambos:
sabe que Usuario.Id corresponde a la columna Id,
Usuario.Nombre a Nombre, etc.

Esto se hace automáticamente al definir el contexto de base de datos.

![alt text](image-9.png)

De esta forma se puede ver.

> var lista = context.Usuarios.ToList();

Y Entity Framework traduce eso a.

> SELECT * FROM Usuarios;

### Ejemplo 2 Mapeo Objeto y Objeto (DTOs)

Supongamos que en tu aplicación no quieres devolver al usuario toda la entidad, sino solo algunos campos.
Para eso se crea un DTO (Data Transfer Object) y usas un mapeador para convertir entre ambos.

![alt text](image-10.png)

El mapeo puede hacerse manualmente.

![alt text](image-11.png)


### Ejemplo 3 Mapeo JSON y Objeto

![alt text](image-13.png)

Y al revés.

> string jsonNuevo = JsonSerializer.Serialize(persona);


### Ejemplo 4 Mapeo XML y Objeto

![alt text](image-14.png)

Archivo XML.

![alt text](image-15.png)

Lectura mapeo.

![alt text](image-16.png)

### Ejemplo 5 manual

Se trabaja a mano especialmente en proyectos pequeños.

![alt text](image-17.png)

Más trabajo pero mayor control.

![alt text](image-20.png)


## Dato especial

Gracias a Dios existe AutoMapper (herramienta popular en .NET) es una librería que simplifica el mapeo entre clases. Solo se debe definir cómo se relacionan los objetos una vez, y luego AutoMapper hace todo automáticamente.

![alt text](image-19.png)

# Glosario y términos 
- LINQ: (Language Integrated Query) o (consulta integrada en el lenguaje).
- XML: (eXtensible Markup Language) o (lenguaje de marcado) sirve para almacenar y transportar datos de una forma estructurada, legible y estandarizada. No se usar par mostrar información como HTML sino para describirla.
- DataSets: un DataSet es una estructura en memoria (RAM) que permite almacenar datos de una o varias tablas provenientes de una base de datos.
- Tipado: define que clase valor puede almacenar una variable.
- Compilado: El código fuente es traducido por un lenguaje que la máquina permite entender.
- IntelliSense: autocompletado inteligente
- Consulta diferida:
- Lambda: forma corta y elegante de escribir una función o es una función sin nombre que se puede definir directamente dentro de otra expresión o instrucción.







