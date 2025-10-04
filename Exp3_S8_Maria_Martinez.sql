--Actividad Sumativa S8. Caso MiniMarket “Doña Marta”.

 

--Creacion Tabla Region
CREATE TABLE Region (
    id_region NUMBER (4) NOT NULL, 
    nom_region VARCHAR2 (255) NOT NULL,
    CONSTRAINT pk_idregion PRIMARY KEY (id_region)
);

--Creacion de Tabla Comuna
CREATE TABLE Comuna (
    id_comuna NUMBER (4) NOT NULL,
    nom_comuna VARCHAR2 (100) NOT NULL,
    id_region NUMBER (4) NOT NULL, 
    CONSTRAINT pk_idcomuna PRIMARY KEY (id_comuna),
    CONSTRAINT fk_comuna_region FOREIGN KEY (id_region) REFERENCES Region (id_region)
);

--Creacion Tabla Proveedor
CREATE TABLE Proveedor (
    id_proveedor NUMBER (5) NOT NULL,
    nombre_proveedor VARCHAR2 (150) NOT NULL,
    rut_proveedor VARCHAR2 (10) NOT NULL,
    telefono VARCHAR2 (10) NOT NULL,
    email VARCHAR2 (200) NOT NULL,
    direccion VARCHAR2 (200) NOT NULL,
    id_comuna NUMBER (4) NOT NULL,
    CONSTRAINT pk_idproveedor PRIMARY KEY (id_proveedor),
    CONSTRAINT fk_proveedor_comuna FOREIGN KEY (id_comuna) REFERENCES Comuna (id_comuna)
);

--Creacion de la tabla Marca
CREATE TABLE Marca (
    id_marca NUMBER (3) NOT NULL, 
    nombre_rmarca VARCHAR2 (25) NOT NULL,
    CONSTRAINT pk_idmarca PRIMARY KEY (id_marca)
);

--Creacion de la tabla Categoria
CREATE TABLE Categoria (
    id_categoria NUMBER (3) NOT NULL, 
    nombre_categoria VARCHAR2 (255) NOT NULL,
    CONSTRAINT pk_idcategoria PRIMARY KEY (id_categoria)
);

--Creacion tabla Producto
CREATE TABLE Producto (
    id_producto NUMBER (4) NOT NULL,
    nombre_producto VARCHAR2 (100) NOT NULL,
    precio_unitario NUMBER NOT NULL,
    origen_nacional CHAR (1) NOT NULL,
    stock_minimo NUMBER (3) NOT NULL,
    activo CHAR (1) NOT NULL,
    id_marca NUMBER (3) NOT NULL,
    id_categoria NUMBER (3) NOT NULL,
    id_proveedor NUMBER (3) NOT NULL,
    CONSTRAINT pk_idproducto PRIMARY KEY (id_producto),
    CONSTRAINT fk_producto_idmarca FOREIGN KEY (id_marca) REFERENCES Marca (id_marca),
    CONSTRAINT fk_producto_idcategoria FOREIGN KEY (id_categoria) REFERENCES Categoria (id_categoria),
    CONSTRAINT fk_producto_idproveedor FOREIGN KEY (id_proveedor) REFERENCES Proveedor (id_proveedor)
);

--Creacion tabla AFP
CREATE TABLE AFP (
    id_afp NUMBER (5) GENERATED ALWAYS AS IDENTITY 
        START WITH 210 INCREMENT BY 6, 
    nom_afp VARCHAR2 (255),
    CONSTRAINT pk_idafp PRIMARY KEY (id_afp)
);

--Creacion tabla Salud
CREATE TABLE Salud (
    id_salud NUMBER (4) NOT NULL, 
    nom_salud VARCHAR2 (40) NOT NULL,
    CONSTRAINT pk_idsalud PRIMARY KEY (id_salud)
);

--Creacion tabla Empleado
CREATE TABLE Empleado (
    id_empleado NUMBER (4) NOT NULL,
    rut_empleado VARCHAR2 (10) NOT NULL,
    nombre_empleado VARCHAR2 (25) NOT NULL,
    apellido_paterno VARCHAR2 (25) NOT NULL,
    apellido_materno VARCHAR2 (25) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    sueldo_base NUMBER (10) NOT NULL,
    bono_jefatura  NUMBER (10),
    activo CHAR (1) NOT NULL,
    tipo_empleado VARCHAR2 (25) NOT NULL,
    empleado_id NUMBER (4),
    id_salud NUMBER (4) NOT NULL,
    id_afp NUMBER (5) NOT NULL,
    CONSTRAINT pk_idempleado PRIMARY KEY (id_empleado),
    CONSTRAINT fk__empleadoid FOREIGN KEY (empleado_id) REFERENCES Empleado (id_empleado),
    CONSTRAINT fk_enmpleado_idsalud FOREIGN KEY (id_salud) REFERENCES Salud (id_salud),
    CONSTRAINT fk_empleado_idafp FOREIGN KEY (id_afp) REFERENCES AFP (id_afp) 
);

DROP TABLE Empleado CASCADE CONSTRAINTS

--Creacion tabla Vendedor
CREATE TABLE Vendedor (
    id_empleado NUMBER (4) NOT NULL, 
    comision_venta NUMBER (5,2) NOT NULL,
    CONSTRAINT pk_vendedor_idempleado PRIMARY KEY (id_empleado),
    CONSTRAINT fk_vendedor_idempleado FOREIGN KEY (id_empleado) REFERENCES Empleado (id_empleado)
);

--Creacion tabla Administrativo
CREATE TABLE Administrativo (
    id_empleado NUMBER (4) NOT NULL, 
    CONSTRAINT pk_administrativo_idempleado PRIMARY KEY (id_empleado),
    CONSTRAINT fk_administrativo_idempleado FOREIGN KEY (id_empleado) REFERENCES Empleado (id_empleado)
);

--Creacion tabla Medio_Pago
CREATE TABLE Medio_Pago (
    id_pago NUMBER (3) NOT NULL, 
    nombre_mpago VARCHAR2 (50) NOT NULL,
    CONSTRAINT pk_idpago PRIMARY KEY (id_pago)
);

--Creacion tabla Venta
CREATE TABLE Venta (
    id_venta NUMBER (4) GENERATED ALWAYS AS IDENTITY 
        START WITH 5050 INCREMENT BY 3, 
    fecha_venta DATE NOT NULL,
    total_venta NUMBER (10) NOT NULL,
    id_pago NUMBER (3) NOT NULL,
    id_empleado NUMBER (4) NOT NULL,  
    CONSTRAINT pk_idventa PRIMARY KEY (id_venta),
    CONSTRAINT fk_venta_idempleado FOREIGN KEY (id_empleado) REFERENCES Empleado (id_empleado),
    CONSTRAINT fk_venta_idpago FOREIGN KEY (id_pago) REFERENCES Monto_Pago (id_pago)
);

--Creacion tabla Detalle_Venta
CREATE TABLE Detalle_Venta (
    id_venta NUMBER (4) NOT NULL,
    id_producto NUMBER (4) NOT NULL,
    cantidad NUMBER (6)  NOT NULL,
    CONSTRAINT pk_idventa_idproducto PRIMARY KEY (id_venta, id_producto),
    CONSTRAINT fk_detalleVenta_idventa FOREIGN KEY (id_venta) REFERENCES Venta (id_venta),
    CONSTRAINT fk_detalleVenta_idproducto FOREIGN KEY (id_producto) REFERENCES Producto (id_producto)
);


-------------------------------------------------------------------------------------------------------------------


--Modificaciones del modelo y tablas

ALTER TABLE Empleado ADD CONSTRAINT ck_empleado_suelbase CHECK (sueldo_base >= 400000);

ALTER TABLE Vendedor ADD CONSTRAINT ck_vendedor_comision CHECK (comision_venta BETWEEN 0 AND 0.25);

ALTER TABLE Producto ADD CONSTRAINT ck_producto_stock CHECK (stock_minimo >= 3);

ALTER TABLE Proveedor ADD CONSTRAINT un_proveedor_email UNIQUE (email);

ALTER TABLE Marca ADD CONSTRAINT uq_marca_nombre UNIQUE (nombre_rmarca);

ALTER TABLE Detalle_Venta ADD CONSTRAINT ck_DV_cantidad CHECK (cantidad >= 1);


---------------------------------------------------------------------------------------------------------------------


--Poblamiento de datos


CREATE SEQUENCE 
    seq_salud 
    START WITH 2050 INCREMENT BY 10;
    
CREATE SEQUENCE 
    seq_empleado 
    START WITH 750 INCREMENT BY 3;

DROP SEQUENCE seq_empleado
    


--Poblamiento de la tabla AFP

SELECT * FROM AFP;

INSERT INTO AFP (nom_afp) VALUES ('AFP Habitat');
INSERT INTO AFP (nom_afp) VALUES ('AFP Cuprum');
INSERT INTO AFP (nom_afp) VALUES ('AFP Provida');
INSERT INTO AFP (nom_afp) VALUES ('AFP PlanVital');
INSERT INTO AFP (nom_afp) VALUES ('AFP Modelo');
INSERT INTO AFP (nom_afp) VALUES ('AFP UNO');


--Poblamiento de la tabla Salud

SELECT * FROM Salud;

INSERT INTO Salud VALUES (seq_salud.nextval,'Fonasa');
INSERT INTO Salud VALUES (seq_salud.nextval,'Isapre Colmena');
INSERT INTO Salud VALUES (seq_salud.nextval,'Isapre Banmedica');
INSERT INTO Salud VALUES (seq_salud.nextval,'Isapre Cuz Blanca');
INSERT INTO Salud VALUES (seq_salud.nextval,'Isapre Consalud');
INSERT INTO Salud VALUES (seq_salud.nextval,'Isapre Esencial');


--Poblamiento de la tabla Medio_Pago

SELECT * FROM Medio_Pago;

INSERT INTO Medio_pago (id_pago, nombre_mpago) VALUES (5,'Tarjeta Debito');
INSERT INTO Medio_pago (id_pago, nombre_mpago) VALUES (10,'Tarjeta Credito');
INSERT INTO Medio_pago (id_pago, nombre_mpago) VALUES (15,'Efectivo');
INSERT INTO Medio_pago (id_pago, nombre_mpago) VALUES (20,'Transferencia');
INSERT INTO Medio_pago (id_pago, nombre_mpago) VALUES (25,'Tarjeta Alimentacion');
INSERT INTO Medio_pago (id_pago, nombre_mpago) VALUES (30,'Cheque');


--Poblamiento de la tabla Empleado

SELECT * FROM Empleado;

INSERT INTO Empleado VALUES (seq_empleado.nextval,'12354789-1','Marcela','Gonzalez','Perez',TO_DATE('15-03-2022'),950000,80000,'S','Administrativo', NULL, 2050, 210);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'18704099-3','Maria','Martinez','Reverol',TO_DATE('13-02-2019'),550000,NULL,'S','Vendedor', NULL, 2070, 228);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'12345678-9','Carlos','Pérez','Gómez',TO_DATE('18-10-2021'),850000,100000,'S','Administrativo', NULL, 2060, 210);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'11111111-1','Jose','Muñoz','Ramirez',TO_DATE('25-04-2022'),900000,175000,'S','Administrativo', NULL, 2060, 216);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'22222222-2','Veronica','Soto','Alarcon',TO_DATE('14-07-2020'),750000,NULL,'S','Vendedor', NULL, 2100, 222);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'4444444-4','Luis','Reyes','Fuentes',TO_DATE('21-09-2020'),550000,NULL,'S','Vendedor', 750, 2090, 228);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'33333333-3','Claudia','Fernandez','Lagos',TO_DATE('18-01-2022'),450000,NULL,'S','Vendedor', 753, 2070, 222);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'5555555-5','Pedro','Perez','Ramirez',TO_DATE('02-04-2024'),580000,NULL,'S','Vendedor', 750, 2100, 210);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'6666666-6','Marta','Sanchez','Rivero',TO_DATE('16-06-2023'),670000,NULL,'S','Vendedor', 750, 2090, 216);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'7777777-7','Laura','Cordova','Sangria',TO_DATE('25-04-2023'),650000,NULL,'S','Vendedor', 753, 2080, 222);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'8888888-8','Marcia','Valencia','rodriguez',TO_DATE('17-03-2022'),800000,100000,'S','Vendedor', 750, 2070, 222);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'9999999-9','Jorge','Ringo','McAddams',TO_DATE('15-04-2025'),775000,90000,'S','Vendedor', 753, 2060, 210);
INSERT INTO Empleado VALUES (seq_empleado.nextval,'10101010-8','Taylor','Swift','Perez',TO_DATE('15-05-2024'),485000,75000,'S','Vendedor', NULL, 2050, 216);


--Poblamiento de la tabla Venta

SELECT * FROM Venta;

INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('01-10-2025'),2980,5,768);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('01-10-2025'),5990,10,777);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('01-10-2025'),25000,25,753);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('01-10-2025'),8990,25,753);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('02-10-2025'),14990,10,762);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('02-10-2025'),7500,15,771);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('03-10-2025'),105990,30,768);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('03-10-2025'),87666,20,771);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('04-10-2025'),35990,25,777);
INSERT INTO Venta (fecha_venta, total_venta,id_pago, id_empleado) VALUES (TO_DATE('05-10-2025'),3990,10,762);

--Poblamiento de tabla Vendedor

SELECT * FROM Vendedor;

INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (750,0.25);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (759,0.25);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (756,0.25);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (765,0.10);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (774,0.10);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (768,0.05);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (771,0.05);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (753,0);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (762,0);
INSERT INTO Vendedor (id_empleado, comision_venta) VALUES (777,0);


--------------------------------------------------------------------------------------------------------------------------------------

--Recuperacion de datos

/*Informe 1: Entrega un listado con el nombre completo del empleado, su sueldo base, el bono de jefatura y el total estimado (sueldo + bono). Solo considera empleados activos (activo = 'S') y que tienen bono (bono distinto de NULL). 
El informe debe mostrar las siguientes columnas con alias adecuados:
·	IDENTIFICADOR: id del empleado
·	NOMBRE COMPLETO: nombre completo del empleado
·	SALARIO: sueldo base del empleado
·	BONIFICACION: bono entregado por la jefatura
·	SALARIO SIMULADO: sueldo estimado después agregar la bonificación
Ordena por los datos por el salario simulado de forma descendente. En caso de empate, ordena descendentemente por apellido paterno.*/
    
    
SELECT 
    id_empleado AS "IDENTIFICADOR",
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "NOMBRE COMPLETO",
    sueldo_base AS "SALARIO",
    bono_jefatura AS "BONIFICACION",
    sueldo_base + bono_jefatura AS "SUELDO SIMULADO"
FROM Empleado
WHERE 
    activo = 'S' AND bono_jefatura IS NOT NULL
ORDER BY 
    "SUELDO SIMULADO" DESC, 
    apellido_paterno DESC;
    

/*Informe 2: La administración desea identificar empleados cuyo sueldo base está en el rango medio definido entre $550.000 y $800.000. Esta revisión será usada para ajustar beneficios futuros.
Entrega un listado con el nombre completo del empleado, su sueldo base y un posible aumento del 8%. Solo incluye a los empleados cuyo sueldo esté entre 550.000 y 800.000 (inclusive). 
El informe debe mostrar las siguientes columnas con alias adecuados:
·	EMPLEADO: nombre completo del empleado
·	SUELDO: sueldo base del empleado
·	POSIBLE AUMENTO: porcentaje de aumento del sueldo base
·	SALARIO SIMULADO: sueldo estimado después agregar el aumento
Ordena por sueldo base de forma ascendente. */

    
SELECT 
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "EMPLEADO",
    sueldo_base AS "SUELDO",
    sueldo_base * 0.08 AS "POSIBLE AUMENTO",
    sueldo_base + (sueldo_base * 0.08) AS "SALARIO SIMULADO"
FROM Empleado
WHERE 
    sueldo_base BETWEEN 550000 AND 800000
ORDER BY 
    sueldo_base ASC;
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    

