/* Crear la base de datos (solo una vez) */
CREATE DATABASE techsolutions;

/* Seleccionar la base de datos para trabajar */
USE techsolutions;

/*Tabla DEPARTAMENTO
--Contiene los departamentos de la empresa.
--Cada departamento tiene un ID único y un nombre.
*/

CREATE TABLE departamento (
  id_departamento INT PRIMARY KEY,     /*Identificador único del departamento */
  nombre VARCHAR(50)                   /* Nombre del departamento (ej: TI, marketing */
);

/* Tabla CARGO
Define los cargos o posiciones laborales
Incluye nombre del cargo y el salario base
*/

CREATE TABLE cargo (
   id_cargo INT PRIMARY KEY,            /* Identificador único del cargo */
   nombre VARCHAR (50),                 /* Nombre del cargo (ej: desarrollador) */
   salario_base DECIMAL(10,2)           /* El salario base asociador al cargo */
);


/*Tabla EMPLEADO
Almacena la información personal y laboral de cada empleado.
Incluye relaciones con DEPARTAMENTO Y EL CARGO
*/

CREATE TABLE cargo (
   id_empleado INT PRIMARY KEY,            /* Identificador único del empleado */
   primer_nombre VARCHAR (50),             /* Primer nombre del empleado */
   segundo_nombre VARCHAR (50),            /* Segundo nombre del empleado */
   primer_apellido VARCHAR (50),           /* Primer apellido del empleado */
   segundo_apellido VARCHAR (50),          /* Segundo apellido del empleado */
   correo VARCHAR (100),                   /* Correo electronico del empleado */
   fecha_nacimiento DATE,                  /* Fecha de nacimiento del empleado */
   genero VARCHAR (10),                     /* Género (ej: femenino o masculino */
   id_departamento INT,                    /* Departamento al que pertenece el empleado */
   id_cargo INT,                           /* Cargo que ocupa el empleado */               
   foreign key (id_departamento) references departamento(id_departamento),          /* Relación con departamento */
   foreign key (id_cargo) references cargo(id_cargo)                                /* Relación con cargo */
);


/* Tabla PROYECTO 
Contiene los proyectos en los que tyrabajan los empleados
*/

CREATE TABLE proyecto (
   id_proyecto INT PRIMARY KEY,            /* Identificador único del proyecto */
   nombre VARCHAR (100),                    /* Nombre del proyecto */
   descripcion TEXT                        /* Descripción del proyecto */
);


/* Tabla EMPLEADO_PROYECTO
Relación N:M entre empleados y proyectos
Un empleado puede trabajar en varios proyectos y viceversa
*/

CREATE TABLE cargo (
   id_empleado INT,                         /* Identificador del empleado */
   id_proyecto INT,                         /* Identificador del proyecto */         
   PRIMARY KEY (id_empleado, id_proyecto),  /* Clave compuesta para evitar duplicados */
   foreign key (id_empleado) references empleado(id_empleado),          /* Relación con empleado */
   foreign key (id_proyecto) references proyecto(id_proyecto)           /* Relación con proyecto */
);

