Algoritmo ConversorUnidades
    Definir opcion, continuar Como Entero;
    Definir valor, resultado Como Real;
    Definir pregunta Como Cadena;
    
    continuar <- 1;
    
    Mientras continuar = 1 Hacer
        Escribir "=== CONVERSOR DE UNIDADES ===";
        Escribir "1. Convertir Kilómetros a Millas";
        Escribir "2. Convertir Pulgadas a Centímetros";
        Escribir "3. Convertir Libras a Kilogramos";
        Escribir "4. Convertir Litros a Galones";
        Escribir "5. Salir";
        Escribir "Seleccione una opción: ";
        Leer opcion;
        
        Segun opcion Hacer
            caso 1:
                Repetir
                    Escribir "Ingrese la cantidad en kilómetros: ";
                    Leer valor;
                    Si valor < 0 Entonces
                        Escribir "ERROR: La cantidad no puede ser negativa.";
                    SiNo
                        resultado <- valor * 0.621371;
                        Escribir valor, " kilómetros equivalen a ", resultado, " millas";
                    FinSi;
                    
                    Escribir "¿Desea realizar otra conversión de kilómetros? (s/n): ";
                    Leer pregunta;
                Hasta Que pregunta = "n" O pregunta = "N";
                
            caso 2:
                Repetir
                    Escribir "Ingrese la cantidad en pulgadas: ";
                    Leer valor;
                    Si valor < 0 Entonces
                        Escribir "ERROR: La cantidad no puede ser negativa.";
                    SiNo
                        resultado <- valor * 2.54;
                        Escribir valor, " pulgadas equivalen a ", resultado, " centímetros";
                    FinSi;
                    
                    Escribir "¿Desea realizar otra conversión de pulgadas? (s/n): ";
                    Leer pregunta;
                Hasta Que pregunta = "n" O pregunta = "N";
                
            caso 3:
                Repetir
                    Escribir "Ingrese la cantidad en libras: ";
                    Leer valor;
                    Si valor < 0 Entonces
                        Escribir "ERROR: La cantidad no puede ser negativa.";
                    SiNo
                        resultado <- valor * 0.453592;
                        Escribir valor, " libras equivalen a ", resultado, " kilogramos";
                    FinSi;
                    
                    Escribir "¿Desea realizar otra conversión de libras? (s/n): ";
                    Leer pregunta;
                Hasta Que pregunta = "n" O pregunta = "N";
                
            caso 4:
                Repetir
                    Escribir "Ingrese la cantidad en litros: ";
                    Leer valor;
                    Si valor < 0 Entonces
                        Escribir "ERROR: La cantidad no puede ser negativa.";
                    SiNo
                        resultado <- valor * 0.264172;
                        Escribir valor, " litros equivalen a ", resultado, " galones";
                    FinSi;
                    
                    Escribir "¿Desea realizar otra conversión de litros? (s/n): ";
                    Leer pregunta;
                Hasta Que pregunta = "n" O pregunta = "N";
                
           caso 5:
                continuar <- 0;
                Escribir "¡Gracias por usar el conversor de unidades!";
            De Otro Modo:
                Escribir "Opción inválida. Intente nuevamente.";
        FinSegun;
        
        Si continuar = 1 Entonces
            Escribir "¿Desea realizar otra operación? (s/n): ";
            Leer pregunta;
            Si pregunta= "n" O pregunta = "N" Entonces
                continuar <- 0;
                Escribir "¡Gracias por usar el conversor de unidades!";
            FinSi;
        FinSi;
    FinMientras;
FinAlgoritmo