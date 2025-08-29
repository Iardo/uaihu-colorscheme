      * comment
       IDENTIFICATION DIVISION.
       PROGRAM-ID. EXAMPLE.
       AUTHOR. SOMEONE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT USER-FILE ASSIGN TO "users.dat"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  USER-FILE.
       01  USER-RECORD.
           05 USER-ID       PIC 9(5).
           05 USER-NAME     PIC X(30).

       WORKING-STORAGE SECTION.
       77  MAX-COUNT        PIC 99 VALUE 10.
       01  WS-TOTAL         PIC 9(5)V99 VALUE ZERO.
       01  WS-MESSAGE       PIC X(20) VALUE "Hello, World!".
       01  WS-EOF           PIC A VALUE "N".
           88 AT-END        VALUE "Y".

       PROCEDURE DIVISION.
       MAIN-PARAGRAPH.
           OPEN INPUT USER-FILE
           PERFORM UNTIL AT-END
               READ USER-FILE
                   AT END MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM PROCESS-RECORD
               END-READ
           END-PERFORM
           CLOSE USER-FILE
           DISPLAY WS-MESSAGE WS-TOTAL
           STOP RUN.

       PROCESS-RECORD.
           IF USER-ID > MAX-COUNT AND USER-NAME NOT = SPACES
               ADD 1.5 TO WS-TOTAL
           ELSE
               COMPUTE WS-TOTAL = WS-TOTAL * 2
           END-IF.
