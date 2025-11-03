/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package unidad3;
import java.util.Scanner;
/**
 *
 * @author alexi
 */
public class EJERCICIOIKER {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Leer cantidad de estudiantes
        int numero = 0;
        boolean entradaValida = false;
        while (!entradaValida) {
            try {
                System.out.print("Ingrese la cantidad de estudiantes: ");
                numero = Integer.parseInt(scanner.nextLine());
                if (numero > 0) {
                    entradaValida = true;
                } else {
                    System.out.println("Error: Ingrese un número positivo.");
                }
            } catch (NumberFormatException e) {
                System.out.println("Error: Ingrese un número válido.");
            }
        }
        
        String[] nombres = new String[numero];
        for (int i = 0; i < numero; i++) {
            while (true) {
                System.out.print("Ingrese el nombre del estudiante " + (i + 1) + ": ");
                String nombre = scanner.nextLine().trim();
                if (!nombre.isEmpty()) {
                    nombres[i] = nombre;
                    break;
                } else {
                    System.out.println("Error: Ingrese un nombre válido.");
                }
            }
                    
        }
        
        // Mostrar lista de estudiantes
        System.out.println("\nLISTA DE ESTUDIANTES:");
        for (int i = 0; i < numero; i++) {
            System.out.println("Estudiante " + (i + 1) + ": " + nombres[i]);
        }
        
        // Leer cantidad de temas
        int tema = 0;
        entradaValida = false;
        while (!entradaValida) {
            try {
                System.out.print("\nIngrese la cantidad de temas/grupos: ");
                tema = Integer.parseInt(scanner.nextLine());
                if (tema > 0 && tema <= numero) {
                    entradaValida = true;
                } else {
                    System.out.println("Error: Ingrese un número positivo y que no exceda la cantidad de estudiantes.");
                }
            } catch (NumberFormatException e) {
                System.out.println("Error: Ingrese un número válido.");
            }
        }
        
        String[] temas = new String[tema];
        for (int i = 0; i < tema; i++) {
            while (true) {
                System.out.print("Ingrese el Tema " + (i + 1) + ": ");
                String TT = scanner.nextLine().trim();
                if (!TT.isEmpty()) {
                    temas[i] = TT;
                    break;
                } else {
                    System.out.println("Error: Ingrese un tema válido.");
                }
            }
        }
        
        // Mostrar lista de temas
        System.out.println("\nLISTA DE TEMAS:");
        for (int i = 0; i < tema; i++) {
            System.out.println("Tema " + (i + 1) + ": " + temas[i]);
        }
        
        // ASIGNACIÓN ALEATORIA DE ESTUDIANTES A TEMAS
        System.out.println("\nASIGNACIÓN ALEATORIA DE GRUPOS:");
        
        // Mezclar estudiantes aleatoriamente (Fisher-Yates shuffle)
        String[] estudiantesMezclados = nombres.clone();
        for (int i = estudiantesMezclados.length - 1; i > 0; i--) {
            int j = (int) (Math.random() * (i + 1));
            String temp = estudiantesMezclados[i];
            estudiantesMezclados[i] = estudiantesMezclados[j];
            estudiantesMezclados[j] = temp;
        }
        
        // Mezclar temas aleatoriamente
        String[] temasMezclados = temas.clone();
        for (int i = temasMezclados.length - 1; i > 0; i--) {
            int j = (int) (Math.random() * (i + 1));
            String temp = temasMezclados[i];
            temasMezclados[i] = temasMezclados[j];
            temasMezclados[j] = temp;
        }
        
        // Calcular estudiantes por grupo
        int estudiantesPorGrupo = numero / tema;
        int estudiantesExtra = numero % tema;
        
        // Asignar estudiantes a cada tema
        int indiceEstudiante = 0;
        for (int i = 0; i < tema; i++) {
            System.out.println("\nGRUPO " + (i + 1) + " - TEMA: " + temasMezclados[i]);
            
            // Calcular cuántos estudiantes para este grupo
            int cantidadEnEsteGrupo = estudiantesPorGrupo;
            if (i < estudiantesExtra) {
                cantidadEnEsteGrupo++;
            }
            
            System.out.println("Estudiantes asignados (" + cantidadEnEsteGrupo + "):");
            
            // Asignar estudiantes al grupo
            for (int j = 0; j < cantidadEnEsteGrupo && indiceEstudiante < numero; j++) {
                System.out.println("  • " + estudiantesMezclados[indiceEstudiante]);
                indiceEstudiante++;
            }
        }
        
        // Mostrar resumen
        System.out.println("\nRESUMEN:");
        System.out.println("• Total estudiantes: " + numero);
        System.out.println("• Total temas/grupos: " + tema);
        System.out.println("• Estudiantes por grupo base: " + estudiantesPorGrupo);
        if (estudiantesExtra > 0) {
            System.out.println("• Grupos con estudiante extra: " + estudiantesExtra);
        }
        
        scanner.close();
    }
}
