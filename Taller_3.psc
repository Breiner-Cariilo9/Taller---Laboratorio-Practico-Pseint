Algoritmo CalculadoraInteractiva
    Definir opcion, continuar Como Entero;
    Definir num1, num2, resultado Como Real;
    
    continuar <- 1;
    
    Mientras continuar = 1 Hacer
        Escribir "=== CALCULADORA INTERACTIVA ===";
        Escribir "1. Sumar";
        Escribir "2. Restar";
        Escribir "3. Multiplicar";
        Escribir "4. Dividir";
        Escribir "5. Salir";
        Escribir "Seleccione una opción: ";
        Leer opcion;
        
        Segun opcion Hacer
           caso  1:
                Escribir "Ingrese el primer número: ";
                Leer num1;
                Escribir "Ingrese el segundo número: ";
                Leer num2;
                resultado <- num1 + num2;
                Escribir "El resultado de la suma es: ", resultado;
                
                Si resultado MOD 2 = 0 Entonces
                    Escribir "El resultado es PAR";
                SiNo
                    Escribir "El resultado es IMPAR";
                FinSi;
                
            caso 2:
                Escribir "Ingrese el primer número: ";
                Leer num1;
                Escribir "Ingrese el segundo número: ";
                Leer num2;
                resultado <- num1 - num2;
                Escribir "El resultado de la resta es: ", resultado;
                
                Si resultado MOD 2 = 0 Entonces
                    Escribir "El resultado es PAR";
                SiNo
                    Escribir "El resultado es IMPAR";
                FinSi;
                
            caso 3:
                Escribir "Ingrese el primer número: ";
                Leer num1;
                Escribir "Ingrese el segundo número: ";
                Leer num2;
                resultado <- num1 * num2;
                Escribir "El resultado de la multiplicación es: ", resultado;
                
                Si resultado MOD 2 = 0 Entonces
                    Escribir "El resultado es PAR";
                SiNo
                    Escribir "El resultado es IMPAR";
                FinSi;
                
            caso 4:
                Escribir "Ingrese el primer número: ";
                Leer num1;
                Repetir
                    Escribir "Ingrese el segundo número (no puede ser 0): ";
                    Leer num2;
                    Si num2 = 0 Entonces
                        Escribir "ERROR: No se puede dividir entre cero. Intente nuevamente.";
                    FinSi;
                Hasta Que num2 <> 0;
                
                resultado <- num1 / num2;
                Escribir "El resultado de la división es: ", resultado;
                
                Si resultado MOD 2 = 0 Entonces
                    Escribir "El resultado es PAR";
                SiNo
                    Escribir "El resultado es IMPAR";
                FinSi;
                
           caso 5:
                continuar <- 0;
                Escribir "¡Gracias por usar la calculadora!";
            De Otro Modo:
                Escribir "Opción inválida. Intente nuevamente.";
        FinSegun;
        
        Si continuar = 1 Entonces
            Escribir "";
            Escribir "Presione Enter para continuar...";
            Leer opcion; // Variable temporal para pausa
        FinSi;
    FinMientras;
FinAlgoritmo