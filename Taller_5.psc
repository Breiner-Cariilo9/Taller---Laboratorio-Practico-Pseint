Algoritmo CarritoCompras
    Definir i, opcion, continuar, producto, cantidad, metodoPago Como Entero;
    Definir nombre1, nombre2, nombre3, nombre4 Como Cadena;
    Definir precio1, precio2, precio3, precio4 Como Real;
    Definir stock1, stock2, stock3, stock4 Como Entero;
    Definir subtotal, iva, total, descuento Como Real;
    
    // Registro inicial de productos
    Escribir "=== REGISTRO DE PRODUCTOS ===";
    
    Para i <- 1 Hasta 4 Hacer
        Escribir "Producto ", i, ":";
        Segun i Hacer
           caso 1:
                Escribir "Ingrese el nombre del producto 1: ";
                Leer nombre1;
                Escribir "Ingrese el precio del producto 1: ";
                Leer precio1;
                Escribir "Ingrese la cantidad en stock del producto 1: ";
                Leer stock1;
            caso 2:
                Escribir "Ingrese el nombre del producto 2: ";
                Leer nombre2;
                Escribir "Ingrese el precio del producto 2: ";
                Leer precio2;
                Escribir "Ingrese la cantidad en stock del producto 2: ";
                Leer stock2;
            caso 3:
                Escribir "Ingrese el nombre del producto 3: ";
                Leer nombre3;
                Escribir "Ingrese el precio del producto 3: ";
                Leer precio3;
                Escribir "Ingrese la cantidad en stock del producto 3: ";
                Leer stock3;
            caso 4:
                Escribir "Ingrese el nombre del producto 4: ";
                Leer nombre4;
                Escribir "Ingrese el precio del producto 4: ";
                Leer precio4;
                Escribir "Ingrese la cantidad en stock del producto 4: ";
                Leer stock4;
        FinSegun;
    FinPara;
    
    continuar <- 1;
    
    // Menú principal de compras
    Mientras continuar = 1 Hacer
        subtotal <- 0;
        
        Escribir "";
        Escribir "=== TIENDA EN LÍNEA ===";
        Escribir "INVENTARIO ACTUAL:";
        Escribir "1. ", nombre1, " - Precio: $", precio1, " - Stock: ", stock1;
        Escribir "2. ", nombre2, " - Precio: $", precio2, " - Stock: ", stock2;
        Escribir "3. ", nombre3, " - Precio: $", precio3, " - Stock: ", stock3;
        Escribir "4. ", nombre4, " - Precio: $", precio4, " - Stock: ", stock4;
        Escribir "5. Finalizar sesión";
        Escribir "Seleccione un producto para agregar al carrito: ";
        Leer opcion;
        
        Segun opcion Hacer
            caso 1:
                Si stock1 > 0 Entonces
                    Repetir
                        Escribir "Cantidad disponible de ", nombre1, ": ", stock1;
                        Escribir "Ingrese la cantidad deseada: ";
                        Leer cantidad;
                        Si cantidad > stock1 Entonces
                            Escribir "ERROR: No hay suficiente stock. Máximo disponible: ", stock1;
                        FinSi;
                    Hasta Que cantidad <= stock1 Y cantidad > 0;
                    
                    stock1 <- stock1 - cantidad;
                    subtotal <- subtotal + (precio1 * cantidad);
                    Escribir "Agregado al carrito: ", cantidad, " x ", nombre1;
                    Escribir "Stock actualizado: ", stock1;
                SiNo
                    Escribir "ERROR: Producto agotado.";
                FinSi;
                
            caso 2:
                Si stock2 > 0 Entonces
                    Repetir
                        Escribir "Cantidad disponible de ", nombre2, ": ", stock2;
                        Escribir "Ingrese la cantidad deseada: ";
                        Leer cantidad;
                        Si cantidad > stock2 Entonces
                            Escribir "ERROR: No hay suficiente stock. Máximo disponible: ", stock2;
                        FinSi;
                    Hasta Que cantidad <= stock2 Y cantidad > 0;
                    
                    stock2 <- stock2 - cantidad;
                    subtotal <- subtotal + (precio2 * cantidad);
                    Escribir "Agregado al carrito: ", cantidad, " x ", nombre2;
                    Escribir "Stock actualizado: ", stock2;
                SiNo
                    Escribir "ERROR: Producto agotado.";
                FinSi;
                
            caso 3:
                Si stock3 > 0 Entonces
                    Repetir
                        Escribir "Cantidad disponible de ", nombre3, ": ", stock3;
                        Escribir "Ingrese la cantidad deseada: ";
                        Leer cantidad;
                        Si cantidad > stock3 Entonces
                            Escribir "ERROR: No hay suficiente stock. Máximo disponible: ", stock3;
                        FinSi;
                    Hasta Que cantidad <= stock3 Y cantidad > 0;
                    
                    stock3 <- stock3 - cantidad;
                    subtotal <- subtotal + (precio3 * cantidad);
                    Escribir "Agregado al carrito: ", cantidad, " x ", nombre3;
                    Escribir "Stock actualizado: ", stock3;
                SiNo
                    Escribir "ERROR: Producto agotado.";
                FinSi;
                
            caso 4:
                Si stock4 > 0 Entonces
                    Repetir
                        Escribir "Cantidad disponible de ", nombre4, ": ", stock4;
                        Escribir "Ingrese la cantidad deseada: ";
                        Leer cantidad;
                        Si cantidad > stock4 Entonces
                            Escribir "ERROR: No hay suficiente stock. Máximo disponible: ", stock4;
                        FinSi;
                    Hasta Que cantidad <= stock4 Y cantidad > 0;
                    
                    stock4 <- stock4 - cantidad;
                    subtotal <- subtotal + (precio4 * cantidad);
                    Escribir "Agregado al carrito: ", cantidad, " x ", nombre4;
                    Escribir "Stock actualizado: ", stock4;
                SiNo
                    Escribir "ERROR: Producto agotado.";
                FinSi;
                
            caso 5:
                continuar <- 0;
                Escribir "¡Gracias por visitar nuestra tienda!";
            De Otro Modo:
                Escribir "Opción inválida. Intente nuevamente.";
        FinSegun;
        
        // Proceso de compra si se agregó algo al carrito
        Si subtotal > 0 Y continuar = 1 Entonces
            iva <- subtotal * 0.19; // IVA del 19%
            total <- subtotal + iva;
            
            Escribir "";
            Escribir "=== RESUMEN DE COMPRA ===";
            Escribir "Subtotal: $", subtotal;
            Escribir "IVA (19%): $", iva;
            Escribir "Total antes de descuento: $", total;
            
            // Selección método de pago
            Escribir "";
            Escribir "=== MÉTODOS DE PAGO ===";
            Escribir "1. Efectivo (descuento 10%)";
            Escribir "2. Tarjeta (descuento 5%)";
            Escribir "3. Transferencia (sin descuento)";
            Escribir "Seleccione método de pago: ";
            Leer metodoPago;
            
            Segun metodoPago Hacer
               caso 1:
                    descuento <- total * 0.10;
                    total <- total - descuento;
                    Escribir "Descuento por efectivo: $", descuento;
                    Escribir "TOTAL A PAGAR: $", total;
               caso 2:
                    descuento <- total * 0.05;
                    total <- total - descuento;
                    Escribir "Descuento por tarjeta: $", descuento;
                    Escribir "TOTAL A PAGAR: $", total;
                caso 3:
                    Escribir "TOTAL A PAGAR: $", total;
                De Otro Modo:
                    Escribir "Método de pago inválido. Se aplicará precio sin descuento.";
                    Escribir "TOTAL A PAGAR: $", total;
            FinSegun;
            
            Escribir "";
            Escribir "¡Compra realizada exitosamente!";
        FinSi;
    FinMientras;
FinAlgoritmo