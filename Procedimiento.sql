/*Crear un procedimiento almacenado que permita registrar un pago
realizado por un cliente. Este procedimiento debe validar que el cliente
exista en la base de datos y que el monto del pago sea positivo. Si alguna
de estas validaciones falla, se debe usar una transacción con ROLLBACK
para revertir los cambios. En caso contrario, se debe ejecutar un
COMMIT para guardar el registro de forma permanente.*/

create or replace procedure 