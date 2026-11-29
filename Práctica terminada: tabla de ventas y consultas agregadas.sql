CREATE TABLE [dbo].[Clientes] (
    [Id_clientes] INT           IDENTITY (1, 1) NOT NULL,
    [nombre]      NVARCHAR (50) NULL,
    [correo]      NVARCHAR (50) NULL,
    CONSTRAINT [PK_Clientes] PRIMARY KEY CLUSTERED ([Id_clientes] ASC)
);

CREATE TABLE PRODUCTOS ( 
id_producto INT PRIMARY KEY IDENTITY(1,1), 
nombre NVARCHAR(100) NOT NULL, 
precio DECIMAL(10, 2) NOT NULL 
); 

CREATE TABLE PEDIDOS ( 
id_pedido INT PRIMARY KEY IDENTITY(1,1), 
fecha DATETIME DEFAULT GETDATE(), 
id_clientes INT, 
FOREIGN KEY (id_clientes) REFERENCES CLIENTES(id_clientes) 
); 
 
CREATE TABLE DETALLE_PEDIDO ( 
id_pedido INT, 
id_producto INT, 
cantidad INT NOT NULL, 
PRIMARY KEY (id_pedido, id_producto), 
FOREIGN KEY (id_pedido) REFERENCES PEDIDOS(id_pedido), 
FOREIGN KEY (id_producto) REFERENCES PRODUCTOS(id_producto) 
); 


INSERT INTO CLIENTES (nombre, correo) VALUES ('Empresa Tech', 'contacto@t
ech.com'); 

INSERT INTO PRODUCTOS (nombre, precio) VALUES ('Laptop Pro', 1200.00), ('
Mouse Inalámbrico', 25.50); 

INSERT INTO PEDIDOS (id_clientes) VALUES (1); 

INSERT INTO DETALLE_PEDIDO (id_pedido, id_producto, cantidad) VALUES  
(1, 1, 1), 
(1, 2, 2); 

SELECT  
p.id_pedido AS 'Ticket', 
c.nombre AS 'Cliente', 
pr.nombre AS 'Producto', 
d.cantidad AS 'Cant.', 
pr.precio AS 'Precio Unit.', 
(d.cantidad * pr.precio) AS 'Subtotal' 
FROM DETALLE_PEDIDO d 
JOIN PEDIDOS p ON d.id_pedido = p.id_pedido 
JOIN CLIENTES c ON p.id_clientes = c.id_clientes 
JOIN PRODUCTOS pr ON d.id_producto = pr.id_producto;
