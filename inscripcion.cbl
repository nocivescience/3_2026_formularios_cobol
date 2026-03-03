IDENTIFICATION DIVISION.
       PROGRAM-ID. INSCRIPCION-ALUMNOS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  VAR-ALUMNO    PIC X(50).
       01  VAR-CARRERA   PIC X(50).
       01  VAR-RAMO      PIC X(50).

       PROCEDURE DIVISION.
           DISPLAY "--- SISTEMA DE INSCRIPCIONES ---"
           DISPLAY "Nombre del Alumno: " WITH NO ADVANCING
           ACCEPT VAR-ALUMNO
           DISPLAY "Carrera:           " WITH NO ADVANCING
           ACCEPT VAR-CARRERA
           DISPLAY "Ramo a tomar:      " WITH NO ADVANCING
           ACCEPT VAR-RAMO
           *> Llamamos a C pasando los 3 parámetros
           CALL "inscribir_alumno" USING VAR-ALUMNO, VAR-CARRERA, VAR-RAMO.
           STOP RUN.
      