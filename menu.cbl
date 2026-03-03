IDENTIFICATION DIVISION.
       PROGRAM-ID. MENU-PRINCIPAL.

       PROCEDURE DIVISION.
           DISPLAY "Lanzando formulario grafico..."
           
           *> Llamamos a la funcion que abre la ventana
           CALL "formulario_inscripcion".

           DISPLAY "Proceso finalizado."
           STOP RUN.
