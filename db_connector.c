#include <mysql/mysql.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mostrar_mensaje(char* mensaje) {
    char comando[256];
    // Creamos un comando que llama a zenity
    sprintf(comando, "zenity --info --title='Sistema COBOL' --text='%s' --width=300", mensaje);
    system(comando);
}

void formulario_inscripcion() {
    FILE *fp;
    char resultado[512];
    char alumno[100], carrera[100], ramo[100];

    // 1. Lanzamos el formulario de Zenity y capturamos la salida
    // Usamos --forms para pedir múltiples datos a la vez
    fp = popen("zenity --forms --title='Registro Académico' "
               "--text='Ingrese los datos del alumno' "
               "--add-entry='Nombre del Alumno' "
               "--add-entry='Carrera' "
               "--add-entry='Ramo' "
               "--separator='|'", "r");

    if (fp == NULL) return;

    if (fgets(resultado, sizeof(resultado), fp) != NULL) {
        // 2. Separamos los datos recibidos (separados por |)
        char *token = strtok(resultado, "|");
        if (token) strcpy(alumno, token);
        
        token = strtok(NULL, "|");
        if (token) strcpy(carrera, token);
        
        token = strtok(NULL, "|");
        if (token) {
            strcpy(ramo, token);
            // Quitamos el salto de línea al final del último campo
            ramo[strcspn(ramo, "\n")] = 0;
        }

        // 3. Conexión y guardado en MariaDB
        MYSQL *conn = mysql_init(NULL);
        if (mysql_real_connect(conn, "localhost", "root", "TuClave123", "cobol_db", 0, NULL, 0)) {
            char query[1024];
            sprintf(query, "INSERT INTO inscripciones (nombre_alumno, carrera, ramo) VALUES ('%s', '%s', '%s')", alumno, carrera, ramo);
            
            if (mysql_query(conn, query) == 0) {
                system("zenity --info --text='Registro guardado exitosamente.'");
            } else {
                printf("Error: %s\n", mysql_error(conn));
            }
            mysql_close(conn);
        }
    }
    pclose(fp);
}