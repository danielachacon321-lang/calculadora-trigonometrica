Algoritmo calculadora_trig_rectangulo
	Escribir "=== CALCULADORA DE TRI篾GULOS RECT篾GULOS ==="
	Escribir "Seleccione el tipo de dato:"
	Escribir "1 ? Hipotenusa"
	Escribir "2 ? Cateto Opuesto"
	Escribir "3 ? Cateto Adyacente"
	Escribir "4 ? 聲gulo Alpha (grados)"
	Escribir "5 ? 聲gulo Beta (grados)"
	
	Escribir "Primer dato (n�mero):"
	Leer d1
	Escribir "Valor del primer dato:"
	Leer x1
	
	Escribir "Segundo dato (n�mero):"
	Leer d2
	Escribir "Valor del segundo dato:"
	Leer x2
	
	// ----- ASIGNAR DATOS -----
	
	Segun d1 Hacer
		1: hip <- x1
		2: cop <- x1
		3: cad <- x1
		4: angA <- x1
		5: angB <- x1
	FinSegun
	
	Segun d2 Hacer
		1: hip <- x2
		2: cop <- x2
		3: cad <- x2
		4: angA <- x2
		5: angB <- x2
	FinSegun
	
	// ----- RELACI粍 DE 篾GULOS -----
	Si angA > 0 Entonces
		angB <- 90 - angA
	FinSi
	
	Si angB > 0 Entonces
		angA <- 90 - angB
	FinSi
	
	// ----- PASO A RADIANES -----
	radianesA <- angA * (pi / 180)
	
	// ----- C簇CULOS -----
	
	// 聲gulo + hipotenusa
	Si angA > 0 Y hip > 0 Entonces
		cop <- hip * sen(radianesA)
		cad <- hip * cos(radianesA)
	FinSi
	
	// 聲gulo + cateto opuesto
	Si angA > 0 Y cop > 0 Entonces
		hip <- cop / sen(radianesA)
		cad <- cop / tan(radianesA)
	FinSi
	
	// 聲gulo + cateto adyacente
	Si angA > 0 Y cad > 0 Entonces
		hip <- cad / cos(radianesA)
		cop <- hip * sen(radianesA)
	FinSi
	
	// Hipotenusa + cateto opuesto
	Si hip > 0 Y cop > 0 Entonces
		cad <- raiz(hip^2 - cop^2)
		angA <- atan(cop/cad) * 180/pi
		angB <- 90 - angA
	FinSi
	
	// Hipotenusa + cateto adyacente
	Si hip > 0 Y cad > 0 Entonces
		cop <- raiz(hip^2 - cad^2)
		angA <- atan(cop/cad) * 180/pi
		angB <- 90 - angA
	FinSi
	
	// Catetos
	Si cop > 0 Y cad > 0 Entonces
		hip <- raiz(cop^2 + cad^2)
		angA <- atan(cop/cad) * 180/pi
		angB <- 90 - angA
	FinSi
	
	Escribir "=========== RESULTADOS ==========="
	Escribir "Hipotenusa: ", hip
	Escribir "Cateto opuesto: ", cop
	Escribir "Cateto adyacente: ", cad
	Escribir "聲gulo Alpha: ", angA
	Escribir "聲gulo Beta: ", angB
	
	Escribir "=== C簇CULO FINALIZADO ==="
FinAlgoritmo
