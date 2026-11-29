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
PRIMARY KEY (Id_pedido, id_producto), 
FOREIGN KEY (Id_pedido) REFERENCES PEDIDOS(Id_pedido), 
FOREIGN KEY (Id_producto) REFERENCES PRODUCTOS(Id_producto) 
); 

