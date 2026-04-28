![PHP](https://img.shields.io/badge/PHP-8-blue)
![MySQL](https://img.shields.io/badge/MySQL-Database-orange)
![License](https://img.shields.io/badge/license-MIT-green)

# 🛒 Sistema de Tienda Online en PHP

Proyecto web de tienda virtual desarrollado en **PHP y MySQL**, utilizando arquitectura MVC básica y gestión de sesiones para autenticación de usuarios.

El sistema permite administrar productos, categorías y pedidos, además de ofrecer una interfaz de compra para los usuarios.

---

# 🚀 Tecnologías utilizadas

* **PHP**
* **MySQL**
* **HTML5**
* **CSS3**
* **Apache**

---

# 📦 Funcionalidades

### 👤 Usuarios

* Registro de usuarios
* Inicio de sesión
* Gestión de perfil

### 🛍️ Productos

* Visualización de catálogo
* Filtrado por categorías
* Visualización de detalles del producto

### 🛒 Carrito de compras

* Agregar productos al carrito
* Eliminar productos
* Modificar cantidades

### 📦 Pedidos

* Generación de pedidos
* Registro de dirección de envío
* Historial de pedidos

### 🔐 Panel de administrador

* Gestión de productos
* Gestión de categorías
* Visualización de pedidos

---

# 🗄️ Estructura de la Base de Datos

El proyecto utiliza las siguientes tablas:

* **usuarios**
* **categorias**
* **productos**
* **pedidos**
* **lineas_pedidos**

---
# 📂 Estructura del proyecto
tienda-master/
│
├── assets/
├── config/
├── controllers/
├── database/
├── helpers/
├── models/
├── screenshots/
├── uploads/
├── views/
├── autoload.php
└── index.php

# ⚙️ Instalación del proyecto

### 1️⃣ Clonar el repositorio

```bash
git clone https://github.com/tuusuario/tienda-master.git
```

### 2️⃣ Importar la base de datos

1. Crear la base de datos en MySQL:

```sql
CREATE DATABASE tienda_master;
```

2. Importar el archivo:

```
database.sql
```

---

### 3️⃣ Configurar conexión a la base de datos

Editar el archivo:

```
config/db.php
```

Ejemplo:

```php
$server = "localhost";
$username = "root";
$password = "";
$database = "tienda_master";
```

---

### 4️⃣ Ejecutar el proyecto

Colocar el proyecto dentro de:

```
htdocs
```

o

```
/var/www/html
```

Luego abrir en el navegador:

```
http://localhost/tienda-master
```

---

# 🔑 Usuario administrador

Para acceder al panel administrador:

Email:

```
kevin@gmail.com
```

Contraseña:

```
123456
```

---

# 📷 Capturas del sistema

* Inicio
![INICIO](screenshots/inicio.png)
![REGISTRO](screenshots/registro_usuario.png)
* Panel administrador
![ADMINISTRADOR](screenshots/panel_administrador.png)
* Gestionar Categorias
![CATEGORIAS](screenshots/gestionar_categorias.png)
![CREAR_CATEGORIAS](screenshots/crear_categorias.png)
* Gestionar Productos
![PRODUCTOS](screenshots/gestionar_productos.png)
![CREAR_PRODUCTOS](screenshots/crear_productos.png)
![EDITAR_PRODUCTOS](screenshots/editar_productos.png)
* Gestionar Pedidos
![PEDIDOS](screenshots/gestionar_pedidos.png)
* Gestión de perfil
![PERFIL](screenshots/gestionar_pedidos.png)
```

---

# 🎯 Objetivo del proyecto

Este proyecto fue desarrollado como práctica para fortalecer conocimientos en:

* Arquitectura **MVC en PHP**
* Gestión de **bases de datos MySQL**
* Desarrollo de **aplicaciones web dinámicas**
* Implementación de **sistemas de comercio electrónico**

---

# 👨‍💻 Autor

**Kevin Torres**

Desarrollador de software con experiencia en:

* PHP
* MySQL
* JavaScript

---

# 📄 Licencia

Este proyecto es de uso educativo y forma parte de mi portafolio de desarrollo.
