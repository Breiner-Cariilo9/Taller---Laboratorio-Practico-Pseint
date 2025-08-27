Algoritmo MonitoreoSensores
    Definir numSensores, i, opcion1, continuar Como Entero;
    Definir temperatura, sumaTotal, totalFahrenheit Como Real;
    Definir sensoresBajos, sensoresAltos, sensoresNormales Como Entero;
    
    continuar <- 1;
    
    Mientras continuar = 1 Hacer
        Escribir "=== SISTEMA DE MONITOREO DE SENSORES ===";
        Escribir "1. Iniciar monitoreo de sensores";
        Escribir "2. Salir";
        Escribir "Seleccione una opción: ";
        Leer opcion1;
        
        Segun opcion1 Hacer
           caso 1:
                Escribir "Ingrese el número de sensores a monitorear: ";
                Leer numSensores;
                
                Si numSensores > 0 Entonces
                    sumaTotal <- 0;
                    sensoresBajos <- 0;
                    sensoresAltos <- 0;
                    sensoresNormales <- 0;
                    
                    Para i <- 1 Hasta numSensores Hacer
                        Repetir
                            Escribir "Ingrese la temperatura del sensor ", i, " (0-100°C): ";
                            Leer temperatura;
                            Si temperatura < 0 O temperatura > 100 Entonces
                                Escribir "ERROR: Temperatura fuera de rango (0-100°C). Intente nuevamente.";
                            FinSi;
                        Hasta Que temperatura >= 0 Y temperatura <= 100;
                        
                        sumaTotal <- sumaTotal + temperatura;
                        
                        Si temperatura < 20 Entonces
                            sensoresBajos <- sensoresBajos + 1;
                        SiNo
                            Si temperatura > 80 Entonces
                                sensoresAltos <- sensoresAltos + 1;
                            SiNo
                                sensoresNormales <- sensoresNormales + 1;
                            FinSi;
                        FinSi;
                    FinPara;
                    
                    totalFahrenheit <- (sumaTotal * 9/5) + 32;
                    
                    Escribir "=== RESUMEN DEL MONITOREO ===";
                    Escribir "Total de sensores monitoreados: ", numSensores;
                    Escribir "Suma total de temperaturas (°C): ", sumaTotal;
                    Escribir "Suma total de temperaturas (°F): ", totalFahrenheit;
                    Escribir "Sensores con temperatura baja (<20°C): ", sensoresBajos;
                    Escribir "Sensores con temperatura normal (20-80°C): ", sensoresNormales;
                    Escribir "Sensores con temperatura alta (>80°C): ", sensoresAltos;
                    
                    Si sensoresBajos > 0 O sensoresAltos > 0 Entonces
                        Escribir "¡ALERTA! Hay sensores en condiciones críticas.";
                    FinSi;
                SiNo
                    Escribir "ERROR: Debe ingresar al menos 1 sensor.";
                FinSi;
                
            caso 2:
                continuar <- 0;
                Escribir "¡Gracias por usar el sistema de monitoreo!";
            De Otro Modo:
                Escribir "Opción inválida. Intente nuevamente.";
        FinSegun;
    FinMientras;
FinAlgoritmo