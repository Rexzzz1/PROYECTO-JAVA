Algoritmo AsignacionGrupos
    Definir numero, tema, i, j Como Entero;
    Definir entradaValida Como Logico;
    Definir nombres Como Cadena;
    Definir temas Como Cadena;
    Definir estudiantesMezclados Como Cadena;
    Definir temasMezclados Como Cadena;
    Definir temp Como Cadena;
    Definir nombre Como Cadena;
    Definir TT Como Cadena;
    Definir indiceEstudiante, cantidadEnEsteGrupo Como Entero;
    Definir estudiantesPorGrupo, estudiantesExtra Como Entero;
    Definir posAleatoria Como Entero;
    
    // Leer cantidad de estudiantes
    entradaValida <- Falso;
    Mientras entradaValida = Falso Hacer
        Escribir "Ingrese la cantidad de estudiantes: ";
        Leer numero;
        Si numero > 0 Entonces
            entradaValida <- Verdadero;
        Sino
            Escribir "Error: Ingrese un número positivo.";
        FinSi;
    FinMientras;
    
    Dimension nombres[numero];
    
    Para i <- 0 Hasta numero-1 Con Paso 1 Hacer
        entradaValida <- Falso;
        Mientras entradaValida = Falso Hacer
            Escribir "Ingrese el nombre del estudiante ", (i+1), ": ";
            Leer nombre;
            Si Longitud(nombre) > 0 Entonces
                nombres[i] <- nombre;
                entradaValida <- Verdadero;
            Sino
                Escribir "Error: Ingrese un nombre válido.";
            FinSi;
        FinMientras;
    FinPara;
    
    // Mostrar lista de estudiantes
    Escribir "";
    Escribir "LISTA DE ESTUDIANTES:";
    Para i <- 0 Hasta numero-1 Con Paso 1 Hacer
        Escribir "Estudiante ", (i+1), ": ", nombres[i];
    FinPara;
    
    // Leer cantidad de temas
    entradaValida <- Falso;
    Mientras entradaValida = Falso Hacer
        Escribir "";
        Escribir "Ingrese la cantidad de temas/grupos: ";
        Leer tema;
        Si tema > 0 Y tema <= numero Entonces
            entradaValida <- Verdadero;
        Sino
            Escribir "Error: Ingrese un número positivo y que no exceda la cantidad de estudiantes.";
        FinSi;
    FinMientras;
    
    Dimension temas[tema];
    
    Para i <- 0 Hasta tema-1 Con Paso 1 Hacer
        entradaValida <- Falso;
        Mientras entradaValida = Falso Hacer
            Escribir "Ingrese el Tema ", (i+1), ": ";
            Leer TT;
            Si Longitud(TT) > 0 Entonces
                temas[i] <- TT;
                entradaValida <- Verdadero;
            Sino
                Escribir "Error: Ingrese un tema válido.";
            FinSi;
        FinMientras;
    FinPara;
    
    // Mostrar lista de temas
    Escribir "";
    Escribir "LISTA DE TEMAS:";
    Para i <- 0 Hasta tema-1 Con Paso 1 Hacer
        Escribir "Tema ", (i+1), ": ", temas[i];
    FinPara;
    
    // ASIGNACIÓN ALEATORIA DE ESTUDIANTES A TEMAS
    Escribir "";
    Escribir "ASIGNACIÓN ALEATORIA DE GRUPOS:";
    
    // Mezclar estudiantes aleatoriamente
    Dimension estudiantesMezclados[numero];
    Para i <- 0 Hasta numero-1 Con Paso 1 Hacer
        estudiantesMezclados[i] <- nombres[i];
    FinPara;
    
    Para i <- numero-1 Hasta 1 Con Paso -1 Hacer
        posAleatoria <- azar(i+1);
        temp <- estudiantesMezclados[i];
        estudiantesMezclados[i] <- estudiantesMezclados[posAleatoria];
        estudiantesMezclados[posAleatoria] <- temp;
    FinPara;
    
    // Mezclar temas aleatoriamente
    Dimension temasMezclados[tema];
    Para i <- 0 Hasta tema-1 Con Paso 1 Hacer
        temasMezclados[i] <- temas[i];
    FinPara;
    
    Para i <- tema-1 Hasta 1 Con Paso -1 Hacer
        posAleatoria <- azar(i+1);
        temp <- temasMezclados[i];
        temasMezclados[i] <- temasMezclados[posAleatoria];
        temasMezclados[posAleatoria] <- temp;
    FinPara;
    
    // Calcular estudiantes por grupo
    estudiantesPorGrupo <- trunc(numero / tema);
    estudiantesExtra <- numero % tema;
    
    // Asignar estudiantes a cada tema
    indiceEstudiante <- 0;
    Para i <- 0 Hasta tema-1 Con Paso 1 Hacer
        Escribir "";
        Escribir "GRUPO ", (i+1), " - TEMA: ", temasMezclados[i];
        
        // Calcular cuántos estudiantes para este grupo
        cantidadEnEsteGrupo <- estudiantesPorGrupo;
        Si i < estudiantesExtra Entonces
            cantidadEnEsteGrupo <- cantidadEnEsteGrupo + 1;
        FinSi;
        
        Escribir "Estudiantes asignados (", cantidadEnEsteGrupo, "):";
        
        // Asignar estudiantes al grupo
        Para j <- 0 Hasta cantidadEnEsteGrupo-1 Con Paso 1 Hacer
            Si indiceEstudiante < numero Entonces
                Escribir "  ? ", estudiantesMezclados[indiceEstudiante];
                indiceEstudiante <- indiceEstudiante + 1;
            FinSi;
        FinPara;
    FinPara;
    
    // Mostrar resumen
    Escribir "";
    Escribir "RESUMEN:";
    Escribir "? Total estudiantes: ", numero;
    Escribir "? Total temas/grupos: ", tema;
    Escribir "? Estudiantes por grupo base: ", estudiantesPorGrupo;
    Si estudiantesExtra > 0 Entonces
        Escribir "? Grupos con estudiante extra: ", estudiantesExtra;
    FinSi;
    
FinAlgoritmo