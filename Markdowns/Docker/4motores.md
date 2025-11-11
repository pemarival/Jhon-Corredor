# Markdown

**Ficha:** 3145555

**Instructor:** Jhon Corredor

**Aprendiz:** Mariana Valenzuela Penagos

Este md tiene la finalidad de ir explicando con una serie de instrucciones el paso a paso del proceso que se llevará a cabo para la creación de entornos aislados con diferentes mapeos. Antes de iniciar me gustaría aclarar que todo lo trabajaremos desde Linux con el sistema operativo ubuntu y wsl2. 

Guía oficial de Microsoft: https://learn.microsoft.com/es-es/windows/wsl/install

## Índice
- [Instalación](#Instalación)
- [Creación de contenedores](#Creación-de-contenedores)
- [1. Docker + 4motores](#1.-Docker-+-4motores)
- [2. Ubuntu + 4motores](#2.-Ubuntu-+-4motores)
- [3. Ubuntu + docker + 4motores](#3.-Ubuntu-+-docker-+-4motores)
- [Creación de bases de datos](#Creación-de-bases-de-datos)
- [Creación de esquemas](#Creación-de-esquemas)
- [Inserciones por tablas con un SP](#Inserciones-por-tablas-con-un-SP)
- [Usuarios y permisos](#Usuarios-y-permisos)
- [Glosario y términos](#Glosario-y-términos)
- [Comandos](#Comandos)

## Instalación 

Abrir PowerShell como administrador.

![alt text](image-50.png)

Todas estas son las distribuciones con las que se puede trabajar, puedes elegir cualquiera a tu gusto.
> wsl --list --online

![alt text](image-52.png)


En lo personal usaré esta.
> wsl --list

![alt text](image-53.png)

Instalar wsl
> wsl --install

![alt text](image-55.png)

Si escogiste otra distribución diferente a la mía te servirá esto.

> wsl --install -d (DistroName)

Después de la instalación nos pedirá un nombre de usuario y contraseña, si se nos llega a olvidar este comando es de ayuda.
> wsl -u root

> passwd

![alt text](image-56.png)

Podemos comprobar la versión de wsl de esta manera.

> wsl --version

![alt text](image-49.png)

si no tenemos wsl2 debemos actualizarlo a esa última versión. Ahora si podemos empezar, pongamoslo en marcha! 

## Creación de contenedores 
### 1. Docker + 4motores 

En nuestro Docker Desktop irán los cuatro motores SQL Server, MySQL, PostgreSql y MongoDB.

Ya teniendo nuestro Linux - Ubuntu, abriremos nuestra consola.

![alt text](image-57.png)

Estando dentro es necesario saber dónde estamos ubicados. En terminal se ve así.
> pwd

![alt text](image-58.png)

En interfaz así.

![alt text](image-2.png)

![alt text](image-4.png)

![alt text](image-59.png)

![alt text](image-60.png)

![alt text](image-17.png)

Para empezar debemos crear una carpeta en la cual trabajaremos, le asignaremos este nombre.

> mkdir docker-motores

![alt text](image-7.png)

En terminal se ve así.
> ls

![alt text](image-62.png)

De manera visual se verá así.

![alt text](image-63.png)
Para acceder a ella entramos de la siguiente manera.
> cd docker-motores 

![alt text](image-9.png)

Una vez dentro, debemos crear nuestro docker-compose.
> nano docker-compose.yml

![alt text](image-10.png)

Ya creado deberá ir esto en él.

`version: "3.9"`

`services:`

  `sqlserver:
    image: mcr.microsoft.com/mssql/server:2022-latest
    container_name: sqlserver
    restart: always
    environment:
      - ACCEPT_EULA=Y
      - SA_PASSWORD=Sqlserver1!
    ports:
      - "1441:1433"
    volumes:
      - ./data/sqlserver:/var/opt/mssql
    networks:
      - db_network`

  `mysql:
    image: mysql:8
    container_name: mysql
    restart: always
    environment:
      - MYSQL_ROOT_PASSWORD=mysql
      - MYSQL_DATABASE=feria
    ports:
      - "3333:3306"
    volumes:
      - ./data/mysql:/var/lib/mysql
    networks:
      - db_network`

  `postgres:
    image: postgres:16
    container_name: postgres
    restart: always
    environment:
      - POSTGRES_USER=postgres
      - POSTGRES_PASSWORD=postgresql
      - POSTGRES_DB=feria
    ports:
      - "5445:5432"
    volumes:
      - ./data/postgres:/var/lib/postgresql/data
    networks:
      - db_network`

  `mongodb:
    image: mongo:latest
    container_name: mongodb
    restart: always
    environment:
      - MONGO_INITDB_ROOT_USERNAME=valen
      - MONGO_INITDB_ROOT_PASSWORD=mongodb
    ports:
      - "27072:27017"
    volumes:
      - ./data/mongodb:/data/db
    networks:
      - db_network`

`networks:
  db_network:
    driver: bridge`

![alt text](image-28.png)

Pasos para guardarlo:
1. Ctrl + o
2. Ctrl + enter
3. Ctrl + x

En la misma carpeta en donde creamos nuestro docker-compose, irán los permisos.

> mkdir -p ./data/sqlserver
sudo chown -R 10001:0 ./data/sqlserver
sudo chmod -R 770 ./data/sqlserver

Deberá verse así en nuestra terminal.

> ls

![alt text](image-20.png) 

Y así en nuestra interfaz.

![alt text](image-64.png)

![alt text](image-21.png)

![alt text](image-22.png)

Para iniciarlo debemos ejecutar este comando, aquel nos permitirá levantar todos los contenedores a la vez.
> docker-compose up -d

![alt text](image-12.png)

Para salir de nuestra carpeta hacemos lo siguiente.
> cd ..

![alt text](image-69.png)

En nuestra terminal se verá así.
> docker ps

![alt text](image-30.png)

En nuestro Docker Desktop así.

![alt text](image-29.png)

![alt text](image-70.png)

Y listo! hemos terminado nuestro docker + 4motores.
Para que podamos entrar a cada uno de ellos se usan los suguientes comandos.

*SQL Server*
> sudo docker exec -it sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U SA -P 'Sqlserver1!' -C

![alt text](image-24.png)

*MySQL*
> sudo docker exec -it mysql bash

> mysql -u root -p

> passwd: mysql

![alt text](image-25.png)

*PostgreSQL*
> sudo docker exec -it postgres bash

> psql -U postgres

![alt text](image-26.png)

*MongoDB*
> sudo docker exec -it mongodb bash

> mongosh

Si tengo una contraseña configurada se usa.
>mongosh -u valen -p 'mongodb'

![alt text](image-27.png)

### 2. Ubuntu + 4motores

Ahora crearemos un Ubuntu en nuestro Docker Desktop, dentro de ese Ubuntu irán los 4 motores.

Como primer paso debemos crear nuestra carpeta ubuntu-motores.
> mkdir ubuntu-motores

![alt text](image-31.png)

En nuestra terminal tendrá que verse así.

![alt text](image-67.png)

Y en nuestro escritorio así.

![alt text](image-68.png)

Accedemos a ella.
> cd ubuntu-motores

![alt text](image-32.png)

Dentro crear un Dockerfile con lo siguiente.
> nano Dockerfile

![alt text](image-38.png)

`FROM ubuntu:22.04`

`ENV DEBIAN_FRONTEND=noninteractive
ENV ACCEPT_EULA=Y
ENV MSSQL_SA_PASSWORD="Sqlserver1!"`

`RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y curl wget gnupg apt-transport-https software-properties-common ca-certificates lsb-release sudo nano net-tools iputils-ping`

`RUN curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | apt-key add - && \
    add-apt-repository "$(curl -fsSL https://packages.microsoft.com/config/ubuntu/22.04/mssql-server-2022.list)" && \
    apt-get update && apt-get install -y mssql-server`

`RUN curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | apt-key add - && \
    curl -fsSL https://packages.microsoft.com/config/ubuntu/22.04/prod.list -o /etc/apt/sources.list.d/mssql-tools.list && \
    apt-get update && apt-get install -y mssql-tools unixodbc-dev && \
    echo 'export PATH="$PATH:/opt/mssql-tools/bin"' >> ~/.bashrc`

`RUN apt-get install -y mysql-server`

`RUN apt-get install -y postgresql postgresql-contrib`

`RUN curl -fsSL https://pgp.mongodb.com/server-6.0.asc | gpg --dearmor -o /usr/share/keyrings/mongodb-server-6.0.gpg && \
    echo "deb [ signed-by=/usr/share/keyrings/mongodb-server-6.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/6.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-6.0.list && \
    apt-get update && apt-get install -y mongodb-org && \
    mkdir -p /data/db && chown -R mongodb:mongodb /data/db`

`RUN echo '#!/bin/bash\n\
set -e\n\
echo \"Iniciando servicios...\"\n\
service mysql start\n\
service postgresql start\n\
mongod --fork --logpath /var/log/mongodb.log --dbpath /data/db\n\
\n\`

`if [ ! -f /var/opt/mssql/mssql.conf ]; then\n\
    echo \"Configurando SQL Server por primera vez...\"\n\
    /opt/mssql/bin/mssql-conf set-sa-password --set-password $MSSQL_SA_PASSWORD --accept-eula\n\
fi\n\
\n\`

`/opt/mssql/bin/sqlservr &\n\
\n\
echo \"Todos los servicios están activos.\"\n\
bash' > /start-databases.sh && chmod +x /start-databases.sh`

`EXPOSE 1433 3306 5432 27017`

`CMD ["/bin/bash", "-c", "/start-databases.sh"]`

![alt text](image-39.png)

Pasos para guardarlo:

1. Ctrl + o
2. Ctrl + enter
3. Ctrl + x

Debemos construir la imagen.
> docker build -t ubuntu-motores .

![alt text](image-40.png)


Ahora debemos ejecutar el contenedor. Los puertos de anfitrión o también conocido como nuestra máquina host deben cambiarse, estos son los primeros números antes del :, con esto evitamos inconvenientes a futuro.

> docker run -d -it --name ubuntu-motores \
  -p 1442:1433 -p 3334:3306 -p 5446:5432 -p 27072:27017 \
  ubuntu-motores

Tenemos que salirnos de nuestra carpeta.
> cd ..

Nuestros contenedores se verán así en terminal.

![alt text](image-71.png)

Y así en Docker Desktop hasta el momento.

![alt text](image-72.png)

![alt text](image-73.png)

Y listo! lo hemos hecho. Secuencialmente debemos entrar a nuestro contenedor de Ubuntu. 

> docker exec -it ubuntu-motores bash

Para poder entrar después a cada motor.

*SQL Server*
> sqlcmd -S localhost -U SA -P 'Sqlserver1!'

![alt text](image-41.png)

*MySQL*
> mysql -u root

![alt text](image-42.png)

*PostgreSQL*
> su - postgres

![alt text](image-43.png)

*MongoDB*
> mongosh

![alt text](image-44.png)

### 3. Ubuntu + docker + 4motores
Por último pero no menos importante tendremos a nuestro ubuntu y dentro de ese ubuntu un docker y dentro de ese docker los cuatro motores.

Crearemos una carpeta.
> mkdir ubuntu-docker

![alt text](image-79.png)

Se verá así en terminal.
> ls

![alt text](image-80.png)

Y así en interfaz.

![alt text](image-81.png)

Entraremos a ella.

> cd ubuntu-docker

![alt text](image-82.png)

Dentro crearemos un dockerfile.dind
> nano Dockerfile.dind

![alt text](image-83.png)

Con el siguiente contenido.

`FROM docker:dind`

`RUN apk add --no-cache bash curl nano git`

`USER root`

`CMD ["dockerd-entrypoint.sh"]`

Contruiremos la imagen.
>docker build -t ubuntu-dockrer -f Dockerfile.dind .

Ejecutamos el contenedor con privilegios para que pueda correr su propio docker.

>docker run -d --privileged --name ubuntu-docker \
  -p 2332:2375 \
  docker:dind

Para entrar a nuestro contenedor lo hacemos de la siguiente manera.
> docker exec -it ubuntu-docker sh

![alt text](image-89.png)

Dentro del contenedor debemos instalar cada motor.

> docker run -d --name sqlserver \
  -e 'ACCEPT_EULA=Y' -e 'SA_PASSWORD=Sqlserver1!' \
  -p 1443:1433 \
  mcr.microsoft.com/mssql/server:2022-latest

>docker run -d --name mysql \
  -e MYSQL_ROOT_PASSWORD=mysql \
  -p 3335:3306 \
  mysql:8.0

>docker run -d --name postgres \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=feria \
  -p 5432:5432 \
  postgres:15

>docker run -d --name mongodb \
  -p 27017:27017 \
  mongo:6.0

En le terminal dentro de nuestro ubuntu-docker debe verse así.
> docker ps

![alt text](image-90.png)

Y en Docker Desktop así.

![alt text](image-91.png)

![alt text](image-92.png)

Por fin terminamos! Para entrar a los motores debemos hacer lo siguiente.

*SQL Server*

Se debe entrar como usuario root, ya que por defecto sqlcmd ya no viene instalado en versiones recientes del contenedor oficial de SQL Server 2022.

> docker exec -u 0 -it sqlserver bash

![alt text](image-85.png)

Dentro debemos instalar herramientas necesarias y (sqlcmd).

>apt-get update && apt-get install -y curl apt-transport-https gnupg
curl https://packages.microsoft.com/keys/microsoft.asc | apt-key add -
curl https://packages.microsoft.com/config/debian/12/prod.list > /etc/apt/sources.list.d/mssql-release.list
apt-get update && ACCEPT_EULA=Y apt-get install -y mssql-tools18 unixodbc-dev

![alt text](image-86.png)

Agregar herramientas PATH para poder usar el sqlcmd.

> echo 'export PATH="$PATH:/opt/mssql-tools18/bin"' >> ~/.bashrc
source ~/.bashrc

![alt text](image-87.png)

Una vez echo esto podemos acceder a nuestro motor.

> sqlcmd -S localhost -U SA -P 'Sqlserver1!' -C

![alt text](image-88.png)

*MySQL*
> docker exec -it mysql mysql -u root -p

![alt text](image-78.png)

*PostgreSQL*
> docker exec -it postgres psql -U postgres

![alt text](image-77.png)

*MongoDB*
> docker exec -it mongodb mongosh

![alt text](image-76.png)

## Creación de bases de datos 
A continuación crearemos nustras bases de datos en cada uno de los motores, todos manejan una sintaxis diferente, pero tienen la misma funcionalidad.

*SQL Server*

Creamos nuestra base de datos llamada feria.
> CREATE DATABASE feria;

> GO

![alt text](image-93.png)



Comprobamos que se haya creado.
> SELECT name * sys.databases;

![alt text](image-153.png)

>GO

Usamos la base de datos.
> USE feria;

> GO

![alt text](image-154.png)

Crearemos nuestra 14 tablas de feria.

> CREATE TABLE Feria(
id_feria INT PRIMARY KEY,
ciudad VARCHAR(100),
fecha_inicio DATE,
fecha_fin DATE
);

![alt text](image-201.png)

> CREATE TABLE Persona(
id_persona INT PRIMARY KEY,
nombre VARCHAR(100),
apellido VARCHAR(100),
dni VARCHAR(100),
correo VARCHAR(50),
telefono VARCHAR(50)
);

![alt text](image-202.png)

> CREATE TABLE TipoVisitante(
id_tipo_visitante INT PRIMARY KEY,
entrada VARCHAR(100)
);

![alt text](image-203.png)

> CREATE TABLE Tematica(
id_tematica INT PRIMARY KEY,
tipo_de_tematica VARCHAR(100)
);

![alt text](image-204.png)

> CREATE TABLE Empresa(
id_empresa INT PRIMARY KEY,
nombre VARCHAR(100)
);

![alt text](image-205.png)

> CREATE TABLE Demostracion(
id_demostracion INT PRIMARY KEY,
nombre VARCHAR(100)
);

![alt text](image-206.png)

> CREATE TABLE Charla(
id_charla INT PRIMARY KEY,
nombre VARCHAR(100)
);

![alt text](image-207.png)

> CREATE TABLE Responsable(
id_responsable INT PRIMARY KEY,
id_persona INT,
FOREIGN KEY (id_persona) REFERENCES Persona (id_persona)
);

![alt text](image-208.png)

> CREATE TABLE Ponente(
id_ponente INT PRIMARY KEY,
id_persona INT,
FOREIGN KEY (id_persona) REFERENCES Persona (id_persona)
);

![alt text](image-209.png)

> CREATE TABLE Visitante(
id_visitante INT PRIMARY KEY,
id_persona INT,
id_tipo_visitante INT,
FOREIGN KEY(id_persona) REFERENCES Persona(id_persona),
FOREIGN KEY(id_tipo_visitante) REFERENCES TipoVisitante (id_tipo_visitante) 
);

![alt text](image-210.png)

> CREATE TABLE Pabellon(
id_pabellon INT PRIMARY KEY,
id_tematica INT,
id_feria INT,
FOREIGN KEY(id_tematica) REFERENCES Tematica (id_tematica),
FOREIGN KEY (id_feria) REFERENCES Feria (id_feria)
);

![alt text](image-211.png)

> CREATE TABLE Stand(
id_stand INT PRIMARY KEY,
id_empresa INT,
id_pabellon INT,
FOREIGN KEY(id_empresa) REFERENCES Empresa(id_empresa),
FOREIGN KEY (id_pabellon) REFERENCES Pabellon (id_pabellon)
);

![alt text](image-212.png)

> CREATE TABLE Producto(
id_producto INT PRIMARY KEY,
nombre VARCHAR(100),
id_stand INT,
id_responsable INT,
FOREIGN KEY(id_stand) REFERENCES Stand (id_stand),
FOREIGN KEY(id_responsable) REFERENCES Responsable (id_responsable)
);

![alt text](image-213.png)

> CREATE TABLE Registro(
id_registro INT PRIMARY KEY,
en_linea VARCHAR(50),
id_feria INT,
id_charla INT,
id_visitante INT,
id_ponente INT,
id_empresa INT,
id_demostracion INT,
FOREIGN KEY(id_feria) REFERENCES Feria (id_feria),
FOREIGN KEY (id_charla) REFERENCES Charla (id_charla),
FOREIGN KEY (id_visitante) REFERENCES Visitante (id_visitante),
FOREIGN KEY(id_ponente) REFERENCES Ponente (id_ponente),
FOREIGN KEY (id_empresa) REFERENCES Empresa (id_empresa),
FOREIGN KEY (id_demostracion) REFERENCES Demostracion (id_demostracion)
);

![alt text](image-214.png)

*Mysql*

Creamos nuestra base de datos llamada feria.
> CREATE DATABASE Feria;

![alt text](image-97.png)

Comprobamos que se haya creado.

> SHOW DATABASES;

![alt text](image-152.png)

Usamos la base de datos.

> USE feria;

![alt text](image-99.png)

Crearemos nuestras 14 tablas de nuestra base de datos feria.

> CREATE TABLE Feria (
  id_feria INT AUTO_INCREMENT PRIMARY KEY,
  ciudad VARCHAR(100),
  fecha_inicio DATE,
  fecha_fin DATE
) ENGINE=InnoDB;

![alt text](image-215.png)

> CREATE TABLE Persona (
  id_persona INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  apellido VARCHAR(100),
  dni VARCHAR(100),
  correo VARCHAR(50),
  telefono VARCHAR(50)
) ENGINE=InnoDB;

![alt text](image-216.png)

> CREATE TABLE TipoVisitante (
  id_tipo_visitante INT AUTO_INCREMENT PRIMARY KEY,
  entrada VARCHAR(100)
) ENGINE=InnoDB;

![alt text](image-217.png)

> CREATE TABLE Tematica (
  id_tematica INT AUTO_INCREMENT PRIMARY KEY,
  tipo_de_tematica VARCHAR(100)
) ENGINE=InnoDB;

![alt text](image-218.png)

> CREATE TABLE Empresa (
  id_empresa INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100)
) ENGINE=InnoDB;

![alt text](image-219.png)

> CREATE TABLE Demostracion (
  id_demostracion INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100)
) ENGINE=InnoDB;

![alt text](image-220.png)

> CREATE TABLE Charla (
  id_charla INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100)
) ENGINE=InnoDB;

![alt text](image-221.png)

> CREATE TABLE Responsable (
  id_responsable INT AUTO_INCREMENT PRIMARY KEY,
  id_persona INT,
  FOREIGN KEY (id_persona) REFERENCES Persona(id_persona)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

![alt text](image-222.png)

> CREATE TABLE Ponente (
  id_ponente INT AUTO_INCREMENT PRIMARY KEY,
  id_persona INT,
  FOREIGN KEY (id_persona) REFERENCES Persona(id_persona)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

![alt text](image-223.png)

> CREATE TABLE Visitante (
  id_visitante INT AUTO_INCREMENT PRIMARY KEY,
  id_persona INT,
  id_tipo_visitante INT,
  FOREIGN KEY (id_persona) REFERENCES Persona(id_persona)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_tipo_visitante) REFERENCES TipoVisitante(id_tipo_visitante)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

![alt text](image-224.png)

> CREATE TABLE Pabellon (
  id_pabellon INT AUTO_INCREMENT PRIMARY KEY,
  id_tematica INT,
  id_feria INT,
  FOREIGN KEY (id_tematica) REFERENCES Tematica(id_tematica)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_feria) REFERENCES Feria(id_feria)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

![alt text](image-225.png)

> CREATE TABLE Stand (
  id_stand INT AUTO_INCREMENT PRIMARY KEY,
  id_empresa INT,
  id_pabellon INT,
  FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_pabellon) REFERENCES Pabellon(id_pabellon)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

![alt text](image-226.png)

> CREATE TABLE Producto (
  id_producto INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  id_stand INT,
  id_responsable INT,
  FOREIGN KEY (id_stand) REFERENCES Stand(id_stand)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_responsable) REFERENCES Responsable(id_responsable)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

![alt text](image-227.png)

> CREATE TABLE Registro (
  id_registro INT AUTO_INCREMENT PRIMARY KEY,
  en_linea VARCHAR(50),
  id_feria INT,
  id_charla INT,
  id_visitante INT,
  id_ponente INT,
  id_empresa INT,
  id_demostracion INT,
  FOREIGN KEY (id_feria) REFERENCES Feria(id_feria)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_charla) REFERENCES Charla(id_charla)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_visitante) REFERENCES Visitante(id_visitante)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_ponente) REFERENCES Ponente(id_ponente)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_demostracion) REFERENCES Demostracion(id_demostracion)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

![alt text](image-228.png)

*PostgreSQL*

Creamos nuestra base de datos feria.
> CREATE DATABASE feria;

![alt text](image-100.png)

Comprobamos que se haya creado.
> \l

![alt text](image-151.png)

Nos conectamos a la base de datos.
> \c feria;

![alt text](image-102.png)

Crearemos nuestras 14 tablas de nuestra base de datos feria.

> CREATE TABLE Feria (
    id_feria SERIAL PRIMARY KEY,
    ciudad VARCHAR(100),
    fecha_inicio DATE,
    fecha_fin DATE
);

![alt text](image-229.png)

> CREATE TABLE Persona (
    id_persona SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    dni VARCHAR(100),
    correo VARCHAR(50),
    telefono VARCHAR(50)
);

![alt text](image-230.png)

> CREATE TABLE TipoVisitante (
    id_tipo_visitante SERIAL PRIMARY KEY,
    entrada VARCHAR(100)
);

![alt text](image-231.png)

> CREATE TABLE Tematica (
    id_tematica SERIAL PRIMARY KEY,
    tipo_de_tematica VARCHAR(100)
);

![alt text](image-232.png)

> CREATE TABLE Empresa (
    id_empresa SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

![alt text](image-233.png)

> CREATE TABLE Demostracion (
    id_demostracion SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

![alt text](image-234.png)

> CREATE TABLE Charla (
    id_charla SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

![alt text](image-235.png)

> CREATE TABLE Responsable (
    id_responsable SERIAL PRIMARY KEY,
    id_persona INT,
    FOREIGN KEY (id_persona) REFERENCES Persona (id_persona)
);

![alt text](image-236.png)

> CREATE TABLE Ponente (
    id_ponente SERIAL PRIMARY KEY,
    id_persona INT,
    FOREIGN KEY (id_persona) REFERENCES Persona (id_persona)
);

![alt text](image-237.png)

> CREATE TABLE Visitante (
    id_visitante SERIAL PRIMARY KEY,
    id_persona INT,
    id_tipo_visitante INT,
    FOREIGN KEY (id_persona) REFERENCES Persona (id_persona),
    FOREIGN KEY (id_tipo_visitante) REFERENCES TipoVisitante (id_tipo_visitante)
);

![alt text](image-238.png)

> CREATE TABLE Pabellon (
    id_pabellon SERIAL PRIMARY KEY,
    id_tematica INT,
    id_feria INT,
    FOREIGN KEY (id_tematica) REFERENCES Tematica (id_tematica),
    FOREIGN KEY (id_feria) REFERENCES Feria (id_feria)
);

![alt text](image-240.png)

> CREATE TABLE Stand (
    id_stand SERIAL PRIMARY KEY,
    id_empresa INT,
    id_pabellon INT,
    FOREIGN KEY (id_empresa) REFERENCES Empresa (id_empresa),
    FOREIGN KEY (id_pabellon) REFERENCES Pabellon (id_pabellon)
);

![alt text](image-241.png)

> CREATE TABLE Producto (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    id_stand INT,
    id_responsable INT,
    FOREIGN KEY (id_stand) REFERENCES Stand (id_stand),
    FOREIGN KEY (id_responsable) REFERENCES Responsable (id_responsable)
);

![alt text](image-242.png)

> CREATE TABLE Registro (
    id_registro SERIAL PRIMARY KEY,
    en_linea VARCHAR(50),
    id_feria INT,
    id_charla INT,
    id_visitante INT,
    id_ponente INT,
    id_empresa INT,
    id_demostracion INT,
    FOREIGN KEY (id_feria) REFERENCES Feria (id_feria),
    FOREIGN KEY (id_charla) REFERENCES Charla (id_charla),
    FOREIGN KEY (id_visitante) REFERENCES Visitante (id_visitante),
    FOREIGN KEY (id_ponente) REFERENCES Ponente (id_ponente),
    FOREIGN KEY (id_empresa) REFERENCES Empresa (id_empresa),
    FOREIGN KEY (id_demostracion) REFERENCES Demostracion (id_demostracion)
);

![alt text](image-243.png)

*MongoDB*

A diferencia de los demás motores MongoDB crea las bases de datos automáticamente cuando se insertan datos por primera vez.

> use feria

![alt text](image-103.png)

Crearemos nuestras 14 colecciones (tablas) en nuestra base de datos feria.

> db.ferias.insertOne({
  _id: 1,
  ciudad: "Bogotá",
  fecha_inicio: ISODate("2025-08-01"),
  fecha_fin: ISODate("2025-08-05")
});

![alt text](image-244.png)

> db.personas.insertOne({
  _id: 1,
  nombre: "Juan",
  apellido: "Pérez",
  dni: "123456789",
  correo: "juan@example.com",
  telefono: "3001234567"
});

![alt text](image-246.png)

> db.tipos_visitante.insertOne({
  _id: 1,
  entrada: "General"
});

![alt text](image-247.png)

> db.tematicas.insertOne({
  _id: 1,
  tipo_de_tematica: "Tecnología"
});

![alt text](image-248.png)

> db.empresas.insertOne({
  _id: 1,
  nombre: "TechCorp"
});

![alt text](image-249.png)

> db.demostraciones.insertOne({
  _id: 1,
  nombre: "Robotica avanzada"
});

![alt text](image-250.png)

> db.charlas.insertOne({
  _id: 1,
  nombre: "Innovación Digital"
});

![alt text](image-251.png)

> db.responsables.insertOne({
  _id: 1,
  persona_id: 1 
});

![alt text](image-252.png)

> db.ponentes.insertOne({
  _id: 1,
  persona_id: 1 
});

![alt text](image-253.png)

> db.visitantes.insertOne({
  _id: 1,
  persona_id: 1,          
  tipo_visitante_id: 1   
});

![alt text](image-254.png)

> db.pabellones.insertOne({
  _id: 1,
  tematica_id: 1, 
  feria_id: 1     
});

![alt text](image-255.png)

> db.stands.insertOne({
  _id: 1,
  empresa_id: 1,   
  pabellon_id: 1   
});

![alt text](image-256.png)

> db.productos.insertOne({
  _id: 1,
  nombre: "Impresora 3D",
  stand_id: 1,        
  responsable_id: 1   
});

![alt text](image-257.png)

> db.registros.insertOne({
  _id: 1,
  en_linea: "Sí",
  feria_id: 1,
  charla_id: 1,
  visitante_id: 1,
  ponente_id: 1,
  empresa_id: 1,
  demostracion_id: 1
});

![alt text](image-258.png)

Podemos ver nuestras bases de datos de la siguiente forma.
> show dbs

![alt text](image-245.png)

## Creación de esquemas

Después de haber creado nuestras bases de datos, crearemos nuestros esquemas.

*SQL Server*

> CREATE SHEMA salas;

> GO

![alt text](image-105.png)

> CREATE SHEMA seguridad;

> GO

![alt text](image-106.png)

> CREATE SHEMA ubicacion;

> GO

![alt text](image-107.png)

*MySQL*

En MySQL los esquemas y bases de datos son lo mismo.

> CREATE SHEMA salas;

![alt text](image-108.png)

> CREATE SHEMA seguridad;

![alt text](image-109.png)

> CREATE SHEMA ubicacion;

![alt text](image-110.png)

*PostgreSQL*

> CREATE SHEMA salas;

![alt text](image-111.png)

> CREATE SHEMA seguridad;

![alt text](image-112.png)

> CREATE SHEMA ubicacion;

![alt text](image-113.png)

*MongoDB*

En MongoDb los esquemas tradicionales no exiten ya que todo está dentro de la base de datos, dentro de colecciones (tablas) y cada colección está guardada en formato JSON. 

Lo que si existen son las llamadas reglas de validación a una colección, estas le dan una estructura más controlada. Similar a los esquemas, a continuación mostraré un pequeño ejemplo de cómo se implenta.

> $jsonSchema

![alt text](image-114.png)

## Inserciones por tablas con un SP

Para insertar datos en nuestras tablas crearemos un procedimiento almacenado, nos facilitará hacerlo manualmente y más cuando estamos hablando de 1000 registros por cada una.

*SQL Server*

`USE feria;`
`GO`

`CREATE OR ALTER PROCEDURE mil_inserciones`
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @i INT = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Feria (id_feria, ciudad, fecha_inicio, fecha_fin)
        VALUES (
            @i,
            CONCAT('Ciudad_', @i),
            DATEADD(DAY, @i, '2024-01-01'),
            DATEADD(DAY, @i + 5, '2024-01-01')
        );
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Persona (id_persona, nombre, apellido, dni, correo, telefono)
        VALUES (
            @i,
            CONCAT('Nombre_', @i),
            CONCAT('Apellido_', @i),
            CONCAT('DNI_', @i),
            CONCAT('persona', @i, '@correo.com'),
            CONCAT('300000', @i)
        );
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO TipoVisitante (id_tipo_visitante, entrada)
        VALUES (@i, CONCAT('Entrada_Tipo_', @i));
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Tematica (id_tematica, tipo_de_tematica)
        VALUES (@i, CONCAT('Tematica_', @i));
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Empresa (id_empresa, nombre)
        VALUES (@i, CONCAT('Empresa_', @i));
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Demostracion (id_demostracion, nombre)
        VALUES (@i, CONCAT('Demo_', @i));
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Charla (id_charla, nombre)
        VALUES (@i, CONCAT('Charla_', @i));
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Responsable (id_responsable, id_persona)
        VALUES (@i, @i);
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Ponente (id_ponente, id_persona)
        VALUES (@i, @i);
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Visitante (id_visitante, id_persona, id_tipo_visitante)
        VALUES (@i, @i, @i);
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Pabellon (id_pabellon, id_tematica, id_feria)
        VALUES (@i, @i, @i);
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Stand (id_stand, id_empresa, id_pabellon)
        VALUES (@i, @i, @i);
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Producto (id_producto, nombre, id_stand, id_responsable)
        VALUES (@i, CONCAT('Producto_', @i), @i, @i);
        SET @i += 1;
    END;

    SET @i = 1;

    WHILE @i <= 1000
    BEGIN
        INSERT INTO Registro (
            id_registro, en_linea, id_feria, id_charla,
            id_visitante, id_ponente, id_empresa, id_demostracion
        )
        VALUES (
            @i, 
            CASE WHEN @i % 2 = 0 THEN 'SI' ELSE 'NO' END,
            @i, @i, @i, @i, @i, @i
        );
        SET @i += 1;
    END;

`END;`

`GO`

Ejecutamos nuestro procedimiento almacenado

> EXEC mil_inserciones;

Para crear nuestro SP lo haremos en un archivo, como sabemos SQL Server en terminal molesta por líneas, así que no queremos complicarnos copiando y pregando cada una de ellas.

Creamos nuestro archivo mil-inserciones.sql

> nano mil-inserciones.sql

![alt text](image-266.png)

En pantalla se verá de la siguiente manera.

![alt text](image-267.png)

Copiamos nuestro archivo de nuestra máquina a nuestro contenedor.

> docker cp mil-inserciones.sql sqlserver:/home/mssql

![alt text](image-259.png)

Entramos a nuestro contenedor desde la ruta que creamos, inmediatamente nuestro SP ya se habrá ejecutado.

> sudo docker exec -it sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U SA -P 'Sqlserver1!' -C -i /home/mssql/mil-inserciones.sql

![alt text](image-260.png)

Ahora entramos a SQL Server como lo hacemos normalmente.

> sudo docker exec -it sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U SA -P 'Sqlserver1!' -C

![alt text](image-261.png)

Comprobamos que nuestras inserciones hayan sido creadas.

![alt text](image-262.png)

![alt text](image-263.png)

Y así con cada una de ellas...

![alt text](image-264.png)

Ya lo hicimos con las tres primeras, lo mismo saldrá para las demás.

![alt text](image-265.png)

*Mysql*

Este motor es muy flexible, así que no habrá problema si lo copiamos de manera directa.

`USE feria;`

`DELIMITER $$`

`CREATE PROCEDURE mil_inserciones()
BEGIN
    DECLARE i INT DEFAULT 1;`

    -- Feria
    WHILE i <= 1000 DO
        INSERT INTO Feria (id_feria, ciudad, fecha_inicio, fecha_fin)
        VALUES (
            i,
            CONCAT('Ciudad_', i),
            DATE_ADD('2024-01-01', INTERVAL i DAY),
            DATE_ADD('2024-01-01', INTERVAL i + 5 DAY)
        );
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Persona
    WHILE i <= 1000 DO
        INSERT INTO Persona (id_persona, nombre, apellido, dni, correo, telefono)
        VALUES (
            i,
            CONCAT('Nombre_', i),
            CONCAT('Apellido_', i),
            CONCAT('DNI_', i),
            CONCAT('persona', i, '@correo.com'),
            CONCAT('300000', i)
        );
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- TipoVisitante
    WHILE i <= 1000 DO
        INSERT INTO TipoVisitante (id_tipo_visitante, entrada)
        VALUES (i, CONCAT('Entrada_Tipo_', i));
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Tematica
    WHILE i <= 1000 DO
        INSERT INTO Tematica (id_tematica, tipo_de_tematica)
        VALUES (i, CONCAT('Tematica_', i));
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Empresa
    WHILE i <= 1000 DO
        INSERT INTO Empresa (id_empresa, nombre)
        VALUES (i, CONCAT('Empresa_', i));
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Demostracion
    WHILE i <= 1000 DO
        INSERT INTO Demostracion (id_demostracion, nombre)
        VALUES (i, CONCAT('Demo_', i));
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Charla
    WHILE i <= 1000 DO
        INSERT INTO Charla (id_charla, nombre)
        VALUES (i, CONCAT('Charla_', i));
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Responsable
    WHILE i <= 1000 DO
        INSERT INTO Responsable (id_responsable, id_persona)
        VALUES (i, i);
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Ponente
    WHILE i <= 1000 DO
        INSERT INTO Ponente (id_ponente, id_persona)
        VALUES (i, i);
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Visitante
    WHILE i <= 1000 DO
        INSERT INTO Visitante (id_visitante, id_persona, id_tipo_visitante)
        VALUES (i, i, i);
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Pabellon
    WHILE i <= 1000 DO
        INSERT INTO Pabellon (id_pabellon, id_tematica, id_feria)
        VALUES (i, i, i);
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Stand
    WHILE i <= 1000 DO
        INSERT INTO Stand (id_stand, id_empresa, id_pabellon)
        VALUES (i, i, i);
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Producto
    WHILE i <= 1000 DO
        INSERT INTO Producto (id_producto, nombre, id_stand, id_responsable)
        VALUES (i, CONCAT('Producto_', i), i, i);
        SET i = i + 1;
    END WHILE;

    SET i = 1;

    -- Registro
    WHILE i <= 1000 DO
        INSERT INTO Registro (
            id_registro, en_linea, id_feria, id_charla,
            id_visitante, id_ponente, id_empresa, id_demostracion
        )
        VALUES (
            i,
            IF(MOD(i, 2) = 0, 'SI', 'NO'),
            i, i, i, i, i, i
        );
        SET i = i + 1;
    END WHILE;
    

`END$$`

`DELIMITER ;`

-- Ejecutar el procedimiento

> CALL mil_inserciones();

![alt text](<Captura de pantalla 2025-11-04 001459.png>)

Para comprobar las inserciones simplemente buscamos nuestra tabla.

![alt text](image-268.png)

![alt text](image-269.png)

Y así con las demás...

![alt text](image-270.png)

![alt text](image-271.png)

Una más para que me crean.

![alt text](image-272.png)

![alt text](image-273.png)

*PostgreSQL*

En postgresql tampoco tenemos inconvenientes, así que podemos pegar el código con tranquilidad.

```-- Conectarse a la base de datos
\c feria;

-- Crear o reemplazar la función
CREATE OR REPLACE PROCEDURE mil_inserciones()
LANGUAGE plpgsql
AS $$
DECLARE
    i INTEGER := 1;
BEGIN
    -- Feria
    WHILE i <= 1000 LOOP
        INSERT INTO Feria (id_feria, ciudad, fecha_inicio, fecha_fin)
        VALUES (
            i,
            'Ciudad_' || i,
            DATE '2024-01-01' + i,
            DATE '2024-01-01' + (i + 5)
        );
        i := i + 1;
    END LOOP;

    -- Persona
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Persona (id_persona, nombre, apellido, dni, correo, telefono)
        VALUES (
            i,
            'Nombre_' || i,
            'Apellido_' || i,
            'DNI_' || i,
            'persona' || i || '@correo.com',
            '300000' || i
        );
        i := i + 1;
    END LOOP;

    -- TipoVisitante
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO TipoVisitante (id_tipo_visitante, entrada)
        VALUES (i, 'Entrada_Tipo_' || i);
        i := i + 1;
    END LOOP;

    -- Tematica
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Tematica (id_tematica, tipo_de_tematica)
        VALUES (i, 'Tematica_' || i);
        i := i + 1;
    END LOOP;

    -- Empresa
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Empresa (id_empresa, nombre)
        VALUES (i, 'Empresa_' || i);
        i := i + 1;
    END LOOP;

    -- Demostracion
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Demostracion (id_demostracion, nombre)
        VALUES (i, 'Demo_' || i);
        i := i + 1;
    END LOOP;

    -- Charla
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Charla (id_charla, nombre)
        VALUES (i, 'Charla_' || i);
        i := i + 1;
    END LOOP;

    -- Responsable
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Responsable (id_responsable, id_persona)
        VALUES (i, i);
        i := i + 1;
    END LOOP;

    -- Ponente
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Ponente (id_ponente, id_persona)
        VALUES (i, i);
        i := i + 1;
    END LOOP;

    -- Visitante
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Visitante (id_visitante, id_persona, id_tipo_visitante)
        VALUES (i, i, i);
        i := i + 1;
    END LOOP;

    -- Pabellon
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Pabellon (id_pabellon, id_tematica, id_feria)
        VALUES (i, i, i);
        i := i + 1;
    END LOOP;

    -- Stand
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Stand (id_stand, id_empresa, id_pabellon)
        VALUES (i, i, i);
        i := i + 1;
    END LOOP;

    -- Producto
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Producto (id_producto, nombre, id_stand, id_responsable)
        VALUES (i, 'Producto_' || i, i, i);
        i := i + 1;
    END LOOP;

    -- Registro
    i := 1;
    WHILE i <= 1000 LOOP
        INSERT INTO Registro (
            id_registro, en_linea, id_feria, id_charla,
            id_visitante, id_ponente, id_empresa, id_demostracion
        )
        VALUES (
            i,
            CASE WHEN MOD(i, 2) = 0 THEN 'SI' ELSE 'NO' END,
            i, i, i, i, i, i
        );
        i := i + 1;
    END LOOP;

END;
$$;

-- Ejecutar el procedimiento
CALL mil_inserciones();
```

![alt text](image-274.png)

Comprobamos cambios.

![alt text](image-275.png)

![alt text](image-276.png)

y lo mismo con las demás...

![alt text](image-277.png)

![alt text](image-278.png)

Una más.

![alt text](image-279.png)

![alt text](image-280.png)

*MongoDB*

En Mongo no existen procedimientos almacenados, pero se puede lograr el mismo comportamiento con JavaScript usando Mongo Shell o directamente dentro de un script, se trabaja completamente diferente.

Crear un archivo mil-inserciones.js.

> nano mil-inserciones.js

![alt text](image-284.png)

Debe cerse así en nuestro escritorio.

![alt text](image-283.png)


Copiamos el archivo de nuestra máquina a el contendor.

> docker cp mil-inserciones.js mongodb:/home/ubuntu

![alt text](image-282.png)

Entramos a MongoDb.

> sudo docker exec -it mongodb bash

![alt text](image-285.png)

Es obligatorio que nos autentiquemos.

![alt text](image-286.png)

Estando dentro escribimos.

> load('/home/ubuntu/mil-inserciones.js')

![alt text](image-287.png)

Comprobamos con.

> db.Feria.find()

![alt text](image-289.png)

![alt text](image-290.png)

> db.Persona.find()

![alt text](image-288.png)

> db.TipoVisitante.find()

![alt text](image-292.png)

## Usuarios y permisos 
*SQL Server*

Primero se debe crear el login.
> CREATE LOGIN pirulosalas WITH PASSWORD = 'Feriapirulo1!';

> GO

![alt text](image-115.png)

> CREATE LOGIN motitaseguridad WITH PASSWORD = 'Feriamota1!';

> GO

![alt text](image-116.png)

> CREATE LOGIN brunoubicacion WITH PASSWORD = 'Feriabruno1!';

> GO

![alt text](image-117.png)

> CREATE LOGIN jefeadministrador WITH PASSWORD = 'Feriaadmin1!';

> GO

![alt text](image-118.png)

Comprobar que nuestros logins hayan quedado guardados.

> SELECT name FROM sys.server_principals;

> GO

![alt text](image-119.png)

Para poder crear después los usuarios.
> CREATE USER pirulo FOR LOGIN pirulosalas;

> GO

![alt text](image-120.png)

> CREATE USER motita FOR LOGIN motitaseguridad;

> GO

![alt text](image-121.png)


> CREATE USER bruno FOR LOGIN brunoubicacion;

> GO

![alt text](image-122.png)



> CREATE USER administrador FOR LOGIN jefeadministrador;

> GO

![alt text](image-123.png)

A continuación mostraré los permisos o roles existentes.

*Roles a nivel del servidor*

![alt text](image-126.png)

*Roles a nivel de base de datos*

![alt text](image-125.png)

Le otorgaremos a cada uno de nuestros usuarios sus respectivos roles.

Pirulo solo podrá leer los datos.

> ALTER ROLE db_datareader ADD MEMBER pirulo

> GO

![alt text](image-128.png)

Motita podrá insetar, actualizar o borrar datos.
> ALTER ROLE db_datawriter ADD MEMBER motita;

>GO

![alt text](image-129.png)

Bruno tiene permisos tanto de lectura como de escritura.
> ALTER ROLE db_datareader ADD MEMBER bruno;

>ALTER ROLE db_datawriter ADD MEMBER bruno;

> GO

![alt text](image-130.png)



El administrador tendrá permisos totales sobre la base de datos.

> ALTER ROLE db_owner ADD MEMBER administrador;

> GO

![alt text](image-127.png)

Para poder mirar los roles que hemos creado.

> EXEC sp_helprolmember;

> GO

![alt text](image-150.png)

*MySQL*

El usuario y el login son la misma cosa, en MySql los usuarios se crean directamente, a diferencia de SQL Server.

> CREATE USER 'pirulo'@'%' IDENTIFIED BY 'Feriapirulo1!';

![alt text](image-133.png)



> CREATE USER 'motita'@'%' IDENTIFIED BY 'Feriamota1!';

![alt text](image-134.png)

> CREATE USER 'bruno'@'%' IDENTIFIED BY 'Feriabruno1!';

![alt text](image-135.png)

> CREATE USER 'administrador'@'%' IDENTIFIED BY 'Feriaadmin1!';

![alt text](image-136.png)

Otorgaremos permisos.

Solo lectura para pirulo.

> GRANT SELECT ON feria.* TO 'pirulo'@'%';

> FLUSH PRIVILEGES;

![alt text](image-137.png)

Crear y modificar tablas para motita.

> GRANT CREATE, ALTER, DROP ON feria.* TO 'motita'@'%';

> FLUSH PRIVILEGES;

![alt text](image-138.png)

Lectura y escritura para bruno.

> GRANT SELECT, INSERT, UPDATE, DELETE ON feria.* TO 'bruno'@'%';

> FLUSH PRIVILEGES;

![alt text](image-139.png)

Acceso completo a la base de datos para el administrador.

> GRANT ALL PRIVILEGES ON feria.* TO 'administrador'@'%';

> FLUSH PRIVILEGES;

![alt text](image-140.png)

También está la opción de crear roles (opcional).

Crear roles.

> CREATE ROLE lector;

![alt text](image-142.png)

> CREATE ROLE escritor;

![alt text](image-143.png)

Dar permisos a los roles.

> GRANT SELECT ON feria.* TO lector;

![alt text](image-144.png)

> GRANT INSERT, UPDATE, DELETE ON feria.* TO escritor;

![alt text](image-145.png)


Asignar roles a usuarios.

> GRANT lector, escritor TO 'pirulo'@'%';

![alt text](image-146.png)

Activar roles por defecto, es decir, cada vez que el usuario inicie sección se active automáticamente.

> SET DEFAULT ROLE ALL TO 'pirulo'@'%';

![alt text](image-147.png)

Ver los usuarios o roles que hemos creado.

> SELECT user, host FROM mysql.user;

![alt text](image-149.png)

*PostgreSQL*
En PostgreSQL tampo existe la diferencia entre usuarios y roles. Todo es un rol, estos pueden ser.

![alt text](image-155.png)

Así que...

![alt text](image-156.png)

Creamos roles con permiso de login.

> CREATE USER pirulo WITH PASSWORD 'Feriapirulo1!';

![alt text](image-157.png)

> CREATE USER motita WITH PASSWORD 'Feriamota1!';

![alt text](image-158.png)

> CREATE USER bruno WITH PASSWORD 'Feriabruno1!';

![alt text](image-159.png)

> CREATE USER administrador WITH PASSWORD 'Feriaadmin1!';

![alt text](image-160.png)

Otorgar permisos a los usuarios o roles para nuestra base de datos.

> GRANT CONNECT ON DATABASE feria TO pirulo;

![alt text](image-161.png)

> GRANT CONNECT ON DATABASE feria TO motita;

![alt text](image-162.png)


> GRANT CONNECT ON DATABASE feria TO bruno;

![alt text](image-163.png)


> GRANT CONNECT ON DATABASE feria TO administrador;
![alt text](image-164.png)

Otorgar permisos en tablas y esquemas.

Permite al usuario usar el esquema.

> GRANT USAGE ON SCHEMA salas TO pirulo;

![alt text](image-165.png)

> GRANT USAGE ON SCHEMA seguridad TO motita;

![alt text](image-168.png)

> GRANT USAGE ON SCHEMA ubicacion TO bruno;

![alt text](image-169.png)

Permite que vea todas la tablas existentes del esquema. 

> GRANT SELECT ON ALL TABLES IN SCHEMA salas TO pirulo;

![alt text](image-166.png)

> GRANT SELECT ON ALL TABLES IN SCHEMA seguridad TO motita;

![alt text](image-170.png)

> GRANT SELECT ON ALL TABLES IN SCHEMA ubicacion TO bruno;

![alt text](image-171.png)

Permite ver objetos a futuro, es decir la creación de nuevas entidades.

> ALTER DEFAULT PRIVILEGES IN SCHEMA salas
GRANT SELECT ON TABLES TO pirulo;

![alt text](image-167.png)

> ALTER DEFAULT PRIVILEGES IN SCHEMA seguridad
GRANT SELECT ON TABLES TO motita;

![alt text](image-172.png)

> ALTER DEFAULT PRIVILEGES IN SCHEMA ubicacion
GRANT SELECT ON TABLES TO bruno;

![alt text](image-173.png)


Otorgar poderes administrativos (opcional).

Crear bases de datos.
> ALTER ROLE administrador CREATEDB;

![alt text](image-174.png)

Crear otros usuarios.
> ALTER ROLE administrador CREATEROLE;

![alt text](image-175.png)

Máximo permiso.
> ALTER ROLE administrador SUPERUSER;

![alt text](image-176.png)

Crear grupo de roles.

> CREATE ROLE editor;

![alt text](image-177.png)

> GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA salas TO editor;

![alt text](image-178.png)

> GRANT editor TO pirulo;

![alt text](image-179.png)

Ver todos los roles.
> \du

![alt text](image-180.png)

Podemos ver que nuestro administrador tiene los poderes administrativos que le dimos, pero el rol editor no tiene el permiso de inicio de sessión porque no se lo creamos. 

*MongoDB*

Roles a nivel de base de datos.

![alt text](image-181.png)

Roles a nivel del cluster (globales o administrativos).

![alt text](image-182.png)

Roles especiales (internos o de soporte).

![alt text](image-183.png)

Crearemos los usuarios, Pirulo solo podrá leer la base de datos feria.

> db.createUser({
  user: "pirulo",
  pwd: "Feriapirulo1!", 
  roles: [ { role: "read", db: "feria" } ]
})

![alt text](image-190.png)

Motita podrá escribir.

> db.createUser({
  user: "motita",
  pwd: "Feriamota1!",
  roles: [
    { role: "readWrite", db: "feria" }
  ]
})

![alt text](image-191.png)

Y Bruno igual.

> db.createUser({
  user: "bruno",
  pwd: "Feriabruno1!", 
  roles: [ { role: "readWrite", db: "feria" } ]
})

![alt text](image-192.png)

También podemos crear roles personalizados, pero cuando hacemos esto o creamos usuarios poderosos, siempre debemos ingresar a la base admin y trabajar desde allí.

> use admin

![alt text](image-200.png)

Una vez dentro podemos empezar con nustras creaciones.

> db.createRole({
  role: "gestionSalas",
  privileges: [
    {
      resource: { db: "feria", collection: "salas" },
      actions: [ "find", "insert", "remove", "update", "createCollection" ]
    }
  ],
  roles: []
})

![alt text](image-195.png)

> use feria

>db.createUser({
  user: "personalizado",
  pwd: "Feriapirulo1!",
  roles: [
    { role: "gestionSalas", db: "admin" }
  ]
})

![alt text](image-196.png)

Ahora crearemos un usuario a nivel cluster.

> db.createUser({
  user: "administrador",
  pwd: "Feriaadmin1!",
  roles: [ { role: "clusterAdmin", db: "admin" } ]
})

![alt text](image-197.png)

y por último crearemos un usuario especial. Este podrá leer todas las bases de datos y realizar respaldos pero no podrá modificar datos.

> db.createUser({
  user: "supervisor",
  pwd: "Supervisor1!", 
  roles: [
    { role: "readAnyDatabase", db: "admin" },
    { role: "backup", db: "admin" }
  ]
})

![alt text](image-199.png)

Para ver los roles existentes.

> db.getRoles({ showBuiltinRoles: true })


![alt text](image-189.png)



## Glosario y términos
- wsl2 (Windows Subsystem for Linux 2).
- Anfitrión: es la misma máquina host, es decir, nuestra computadora.
- cluster: computadoras que trabajan juntas como si fueran una sola.
- colecciones: grupo de documentos, en mongo db hace alución a tablas.
- JSON: (JavaScript Object Notation) notación de objetos JavaScript. Es un formato ligero de intercambio de datos.
- BJSON: (Binary json) soporta tipos de datos adicionales, como fechas, identificadores únicos de dcumentos, datos binarios (archivos, imágenes).
- root: usuario administrador del sistema.


## Comandos
- u = (user)
- pwd = (Print Work Directory) imprimir directorio de trabajo.
- mkdir = (Make Directory) crear un directorio.
- ls = (List) listar el contenido de un directorio.
- cd = (Change Directory) cambiar de directorio.
- nano = editor simple.
- docker build = construir una imagen.
- -t = (Tag) darle un nombre a esa imagen.
- -p = (Parents) (Preserve) (Process id) (Passwd) (publish) puede cambiar con el comando que se use antes de él. Crea directorios intermedios sino existen, preserva los atributos originales de un archivo, especifíca el id de procesos en ejecución, contraseñas o mapear puertos.
- -R = (Recursive) la acción se aplique a todos los subdirectorios y archivos dentro de una carpeta.
- up = crea y levanta contenedores.
- -d = (Detached mode) desacoplado o en segundo plano.
- cd .. = cambiar al directorio padre
- docker ps = (Process Status) muestra los contenedores en ejecución.
- i = (Interactive)
- t = (Terminal)
- it = interactuar con contenedores desde la terminal.
- --name = definir un nombre.
- exec = ejecutar un comando dentro de un contenedor que ya está en ejecución.
- SA = (System Administrator) (Service Account) administrador del sistema o cuenta de servicio, permite interactuar con el sistema o cluster.
- su = (Substitute User) (Switch User) cambiar de usuario dentro de la terminal, normalmente como root.
- sudo = (SuperUser Do) hacer como usuario. Ejecutar comandos como usuario root desde un usuario normal
- -e = (Enviroment) definir variables de entorno.
- bash = (Bourne Again SHell) intérprete de comandos o shell.
- sh = intérprete de comandos más básico que bash.
- --privileged = otorgar permisos especiales a un contenedor sobre el host.

## Agradecimientos 

Si llegaste al final de este documento, podrás con esto y mucho más! :)








