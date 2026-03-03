IDENTIFICATION DIVISION.
       PROGRAM-ID. PRINCIPAL.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  VAR-NOMBRE    PIC X(20).
       01  VAR-EDAD      PIC 9(3).

       PROCEDURE DIVISION.
           DISPLAY "--- FORMULARIO COBOL A MARIADB ---"
           DISPLAY "Nombre: " WITH NO ADVANCING
           ACCEPT VAR-NOMBRE
           DISPLAY "Edad: " WITH NO ADVANCING
           ACCEPT VAR-EDAD

           *> Llamamos a la funcion de C pasando los datos
           CALL "guardar_usuario" USING VAR-NOMBRE, BY VALUE VAR-EDAD.

           STOP RUN.
