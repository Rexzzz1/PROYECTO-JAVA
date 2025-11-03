Algoritmo BUSQUEDA_CRITERIO
	Definir N Como Entero;
    Definir b Como Logico;
    Definir i Como Entero;
    Definir Lista Como Cadena;
    Definir cri Como Cadena;
    Definir cad1 Como Cadena;
    Definir temp Como Cadena;
    Escribir "Programa de arreglos-vector. Listado de personas y operación de búsqueda";
    Escribir "Elaborado por: ALEXIS PESANTEZ GRUPO #3";
    Repetir
        Escribir "Ingrese la cantidad de personas (N): ";
        Leer N;
        Si N <= 0 Entonces
            Escribir "Error!! Por favor ingrese un valor entero positivo";
            b <- Verdadero;
        Sino
            b <- Falso;
        FinSi;
    Hasta Que b = Falso;
    
    Dimension Lista[N];
    
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        Escribir "Ingrese el nombre de la persona[", (i+1), "]: ";
        Leer Lista[i];
    FinPara;
    
    Escribir "Las personas registradas son:";
    Escribir Sin Saltar "[";
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        Escribir Sin Saltar " ", Lista[i];
    FinPara;
    Escribir " ]";
    
    Escribir "Ingrese el criterio de búsqueda:";
    Leer cri;
    
    Escribir "Personas encontradas con: ", cri;
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        cad1 <- "";
        Si Longitud(Lista[i]) >= Longitud(cri) Entonces
            cad1 <- SubCadena(Lista[i], 0, Longitud(cri)-1);
        FinSi;
        Si Minusculas(cad1) = Minusculas(cri) Entonces
            Escribir Lista[i];
        FinSi;
    FinPara;
    
    Escribir "Personas encontradas con: ", cri;
    Para i <- 0 Hasta N-1 Con Paso 1 Hacer
        temp <- Minusculas(Lista[i]);
        cri <- Minusculas(cri);
        Si SubCadena(temp, 0, Longitud(cri)-1) = cri Entonces
            Escribir Lista[i];
        FinSi;
    FinPara;
FinAlgoritmo
