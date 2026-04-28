CREATE DATABASE tienda_master;
USE tienda_master;

CREATE TABLE usuarios(
id              int(255) auto_increment not null,
nombre          varchar(100) not null,
apellidos       varchar(255),
email           varchar(255) not null,
password        varchar(255) not null,
rol             varchar(20),
imagen          varchar(255),
CONSTRAINT pk_usuarios PRIMARY KEY(id),
CONSTRAINT uq_email UNIQUE(email)  
)ENGINE=InnoDb;

CREATE TABLE categorias(
id              int(255) auto_increment not null,
nombre          varchar(100) not null,
CONSTRAINT pk_categorias PRIMARY KEY(id) 
)ENGINE=InnoDb;

CREATE TABLE productos(
id              int(255) auto_increment not null,
categoria_id    int(255) not null,
nombre          varchar(100) not null,
descripcion     text,
precio          float(100,2) not null,
stock           int(255) not null,
oferta          varchar(2),
fecha           date not null,
imagen          varchar(255),
CONSTRAINT pk_categorias PRIMARY KEY(id),
CONSTRAINT fk_producto_categoria FOREIGN KEY(categoria_id) REFERENCES categorias(id)
)ENGINE=InnoDb;


CREATE TABLE pedidos(
id              int(255) auto_increment not null,
usuario_id      int(255) not null,
provincia       varchar(100) not null,
localidad       varchar(100) not null,
direccion       varchar(255) not null,
coste           float(200,2) not null,
estado          varchar(20) not null,
fecha           date,
hora            time,
CONSTRAINT pk_pedidos PRIMARY KEY(id),
CONSTRAINT fk_pedido_usuario FOREIGN KEY(usuario_id) REFERENCES usuarios(id)
)ENGINE=InnoDb;

CREATE TABLE lineas_pedidos(
id              int(255) auto_increment not null,
pedido_id       int(255) not null,
producto_id     int(255) not null,
unidades        int(255) not null,
CONSTRAINT pk_lineas_pedidos PRIMARY KEY(id),
CONSTRAINT fk_linea_pedido FOREIGN KEY(pedido_id) REFERENCES pedidos(id),
CONSTRAINT fk_linea_producto FOREIGN KEY(producto_id) REFERENCES productos(id)
)ENGINE=;

INSERT INTO usuarios VALUES
(NULL,'Kevin','Torres','kevin@gmail.com','123456','admin',NULL),
(NULL,'Maria','Lopez','maria@gmail.com','123456','user',NULL),
(NULL,'Carlos','Ramirez','carlos@gmail.com','123456','user',NULL),
(NULL,'Lucia','Fernandez','lucia@gmail.com','123456','user',NULL);

INSERT INTO categorias VALUES
(NULL,'Manga Corta'),
(NULL,'Tirantes'),
(NULL,'Manga Larga'),
(NULL,'Sudaderas');


INSERT INTO productos VALUES
(NULL,1,'Camiseta básica blanca','Camiseta manga corta algodón',29.90,50,NULL,'2026-01-10','camiseta1.jpg'),
(NULL,1,'Camiseta negra urbana','Camiseta estilo urbano manga corta',34.90,40,'10','2026-02-15','camiseta2.jpg'),
(NULL,2,'Camiseta tirantes deportiva','Ideal para gimnasio',24.90,35,NULL,'2026-03-01','tirantes1.jpg'),
(NULL,2,'Camiseta tirantes verano','Tela ligera para calor',22.90,25,'5','2026-03-05','tirantes2.jpg'),
(NULL,3,'Camiseta manga larga clásica','Algodón premium',39.90,30,NULL,'2026-03-20','mlarga1.jpg'),
(NULL,3,'Camiseta manga larga casual','Perfecta para clima frío',42.50,20,NULL,'2026-03-22','mlarga2.jpg'),
(NULL,4,'Sudadera gris','Sudadera cómoda con capucha',59.90,15,'15','2026-04-01','sudadera1.jpg'),
(NULL,4,'Sudadera negra premium','Sudadera de alta calidad',69.90,10,NULL,'2026-04-03','sudadera2.jpg');

INSERT INTO pedidos VALUES
(NULL,2,'Lima','Miraflores','Av. Larco 123',89.80,'confirmado','2026-04-10','14:30:00'),
(NULL,3,'Lima','San Isidro','Av. Arequipa 456',59.90,'enviado','2026-04-11','10:15:00'),
(NULL,4,'Lima','Surco','Av. Benavides 789',124.80,'pendiente','2026-04-12','18:20:00');

INSERT INTO lineas_pedidos VALUES
(NULL,1,1,2),
(NULL,1,2,1),
(NULL,2,7,1),
(NULL,3,3,2),
(NULL,3,5,1);