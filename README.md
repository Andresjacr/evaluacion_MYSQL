# 1 Archivo SQL de la Estructura: Este archivo contendrá la definición completa de la base de datos, incluyendo la creación de todas las tablas, así como las claves primarias y foráneas necesarias para mantener la integridad referencial. Se asegurará que la estructura sea implementable en un entorno MySQL.

La pizzería actualmente no tiene un sistema centralizado para gestionar sus productos y pedidos, lo que genera confusión al manejar inventarios, combos y opciones de pedidos. También resulta difícil hacer un seguimiento de los productos más vendidos o personalizar pedidos. Por lo tanto, se requiere un sistema que permita gestionar de manera eficiente el menú, las combinaciones de productos, las ventas, y los pedidos.



# Modelo de datos
El sistema incluye las siguientes entidades principales:

// Producto:
Representa cualquier producto individual del menú.
id_producto (PK), nombre,tipo (pizza, panzarotti, bebida, postre, otro),precio_base

//Ingrediente:
Ingredientes que componen un producto elaborado.
id_ingrediente (PK), nombre,tipo_ingrediente

//Producto_Ingrediente
Relación N:M entre producto y sus ingredientes.
id_producto (FK), id_ingrediente (FK)

//Adicion
Extras opcionales que se pueden añadir (queso extra, salsas, etc.).
id_adicion (PK), nombre, precio

//Combo
Conjunto de productos con precio especial.
id_combo (PK), nombre, precio_combo

//Combo_Producto
Relación N:M entre combo y productos.
id_combo (FK),id_producto (FK)

Cliente
Información básica de los clientes.
id_cliente (PK), nombre, telefono,correo

Pedido
Registro de cada pedido realizado.
id_pedido (PK), fecha_pedido,tipo_pedido (recoger/en lugar), id_cliente (FK)

//Detalle_Pedido
Relación N:M entre pedido y productos.
id_detalle (PK), id_pedido (FK),id_producto (FK),antidad, subtotal

//Detalle_Adicion
Adiciones asociadas a un producto dentro de un pedido.
id_detalle (FK), id_adicion (FK)

![alt text](image.png)


Consultas SQL solicitadas

A continuación se presentan las consultas pedidas en la evaluación, con su explicación y SQL correspondiente.

1. Productos más vendidos


