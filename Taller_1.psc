Algoritmo Taller_1
	//Volumen o area
	Definir P1 Como Caracter
	//control de bucle
	Definir Pregunta Como Caracter
	Definir Pregunta2 Como Real
	Definir BAS1, RAD2, BAS3, ALT1, ALT3 Como Real
	Definir triangulo, rectangulo, circulo Como Real
	Definir Vradio, Valtura Como Real
	Definir esfera Como Real  
	
	Pregunta <- "SI";
	
	Escribir "Quieres calcular el volumen o area de una figura [SI/NO]";
	Leer Pregunta;
	
	Mientras Pregunta= "SI" o Pregunta= "Si" o Pregunta= "sI" o Pregunta= "si" Hacer
		
		Mostrar "QUE DESEA CALCULAR:";
		Mostrar "AREA= A";
		Mostrar "VOLUMEN= V";
		Leer P1
		
		Segun P1 Hacer
			Caso "A" o "a":
				Mostrar "CALCULANDO AREA";
				Escribir "¿DESEA CALCULAR?";
				Mostrar "TRIANGULO = 1";
				Mostrar "CIRCULO = 2";
				Mostrar "RECTANGULO = 3";
				Leer Pregunta2;
		FinSegun
		
		si Pregunta2 < 1 o Pregunta2 >3 Entonces
			Escribir "ERROR, PORFAVOR SELECIONE BIEN LAS OPCCIONES"
		FinSi
		
		Si Pregunta2 = 1 Entonces
			Escribir "Pon la base del triangulo";
			Leer BAS1;
			Escribir "Ahora la altura";
			Leer ALT1
			triangulo <- BAS1 * ALT1 /2;
			Escribir "El area del triangulo digitado es de " triangulo;
		FinSi
		
		Si Pregunta2 = 2 Entonces
			
			Escribir "Pon el radio del circulo";
			Leer RAD2;
			circulo <- PI * (RAD2 ^ 2);
			Escribir "El area del cuadrado digitado es de " circulo;
		Finsi
		
		Si Pregunta2 = 3 Entonces
			Escribir "Pon la base del rectangulo";
			Leer BAS3;
			Escribir "Ahora la altura";
			Leer ALT3;
			rectangulo <- BAS3 * ALT3;
			Escribir "El area de su rectangulo es de ", rectangulo;
		FinSi
		
		Segun P1 Hacer
			Caso "V" o "v":
				
				Mostrar "CALCULANDO VOLUMEN";
				Escribir "¿DESEA CALCULAR?";
				Mostrar "ESFERA = 1";
				Mostrar "CILINDRO = 2";
				Mostrar "CONO = 3";
				Leer Pregunta2;
		FinSegun
		
				
				Si Pregunta2 = 1 Entonces
					Mostrar "CALCULANDO VOLUMEN DE ESFERA";
					Escribir "Digita el radio";
					Leer Vradio
					esfera <- (4/3) * PI * (Vradio ^ 3);
					Escribir "El volumen del radio de la esfera es de: ", esfera;
				FinSi
				
				Si Pregunta2 = 2 Entonces
					Mostrar "CALCULANDO VOLUMEN DE CILINDRO";
					Escribir "Digita el radio del cilindro";
					Leer Vradio;
					Escribir "Ahora la altura";
					Leer Valtura;
					cilindro <- PI * (Vradio ^ 2) * Valtura;
					Escribir "El volumen de tu cilindro es de: ", cilindro;
				FinSi
			
				
				
				si Pregunta2 = 3 Entonces
					Mostrar "CALCULANDO VOLUMEN DE UN CONO";
					Escribir "Digita la altura";
					Leer Vradio;
					Escribir "Digita el radio";
					Leer Valtura;
					
					cono<- (1/3) * PI * (Vradio ^ 2) * Valtura
					Escribir "El volumen de su cono es de: ",cono; 
				FinSi
	FinMientras
	
	Segun Pregunta Hacer
		Caso: "NO" o "No" o "no" o "nO":
				Escribir "Hasta la proxima"
		FinSegun
		
		Escribir "Desea volver a calcular el volumen o area[SI/NO]";
		Leer Pregunta;
		
FinAlgoritmo