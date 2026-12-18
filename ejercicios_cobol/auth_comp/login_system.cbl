
      ******************************************************************
      * PROGRAM: LOGIN SYSTEM
      * AUTHOR:  Daniel Simonetta
      * DATE:    2026-12-18
      * VERSION: 1.0
      * COMPILER: GNUCOBOL
      *
      * DESCRIPTION:
      * Simple authentication system with user registration
      * and login functionality.
      *
      * SECURITY NOTES:
      * - Maximum 50 registered users per execution.
      * - Maximum 3 failed login attempts.
      * - Duplicate usernames are rejected.
      * - Credentials are stored in memory only.
      * - Passwords are NOT cryptographically protected.
      ******************************************************************

       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOGIN-SYSTEM.

       ENVIRONMENT DIVISION.

       DATA DIVISION.

       WORKING-STORAGE SECTION.

       01 WS-MENU-OPTION       PIC X.
       01 WS-EXIT-FLAG         PIC X VALUE "N".

       01 WS-USERNAME          PIC X(30).
       01 WS-PASSWORD          PIC X(30).

       01 WS-REGISTERED-USERS  PIC 99 VALUE 0.
       01 WS-USER-LIMIT        PIC 99 VALUE 50.

       01 WS-USER-FOUND        PIC X VALUE "N".
       01 WS-LOGIN-SUCCESS     PIC X VALUE "N".

       01 WS-ATTEMPTS          PIC 9 VALUE 0.
       01 WS-MAX-ATTEMPTS      PIC 9 VALUE 3.

       01 WS-INDEX             PIC 99 VALUE 0.
       01 WS-SEARCH-INDEX      PIC 99 VALUE 0.

       01 WS-USER-TABLE.
          05 WS-USER OCCURS 50 TIMES.
             10 WS-STORED-USERNAME PIC X(30).
             10 WS-STORED-PASSWORD PIC X(30).

       PROCEDURE DIVISION.

       MAIN-PROCEDURE.

           PERFORM DISPLAY-MENU

           PERFORM UNTIL WS-EXIT-FLAG = "Y"

               DISPLAY " "
               DISPLAY "Select an option: "
               ACCEPT WS-MENU-OPTION

               EVALUATE WS-MENU-OPTION

                   WHEN "1"
                       PERFORM REGISTER-USER

                   WHEN "2"
                       PERFORM LOGIN-USER

                   WHEN "3"
                       MOVE "Y" TO WS-EXIT-FLAG
                       DISPLAY " "
                       DISPLAY "Goodbye!"

                   WHEN OTHER
                       DISPLAY " "
                       DISPLAY "Invalid option. Try again."

               END-EVALUATE

           END-PERFORM

           STOP RUN.

       DISPLAY-MENU.

           DISPLAY " "
           DISPLAY "================================"
           DISPLAY "          LOGIN SYSTEM"
           DISPLAY "================================"
           DISPLAY " "
           DISPLAY "1. Register"
           DISPLAY "2. Login"
           DISPLAY "3. Exit"
           DISPLAY " "
           DISPLAY "================================".

       REGISTER-USER.

           DISPLAY " "
           DISPLAY "========== REGISTRATION =========="

           IF WS-REGISTERED-USERS >= WS-USER-LIMIT

               DISPLAY "Registration limit reached."
               EXIT PARAGRAPH

           END-IF

           DISPLAY "Enter username:"
           ACCEPT WS-USERNAME

           IF WS-USERNAME = SPACES

               DISPLAY "Username cannot be empty."
               EXIT PARAGRAPH

           END-IF

           MOVE "N" TO WS-USER-FOUND

           PERFORM VARYING WS-INDEX FROM 1 BY 1
               UNTIL WS-INDEX > WS-REGISTERED-USERS

               IF WS-STORED-USERNAME(WS-INDEX)
                   = WS-USERNAME

                   MOVE "Y" TO WS-USER-FOUND

               END-IF

           END-PERFORM

           IF WS-USER-FOUND = "Y"

               DISPLAY "Username is already registered."
               EXIT PARAGRAPH

           END-IF

           DISPLAY "Enter password:"
           ACCEPT WS-PASSWORD

           IF WS-PASSWORD = SPACES

               DISPLAY "Password cannot be empty."
               EXIT PARAGRAPH

           END-IF

           ADD 1 TO WS-REGISTERED-USERS

           MOVE WS-USERNAME
               TO WS-STORED-USERNAME(WS-REGISTERED-USERS)

           MOVE WS-PASSWORD
               TO WS-STORED-PASSWORD(WS-REGISTERED-USERS)

           DISPLAY " "
           DISPLAY "Registration successful!"
           DISPLAY "Your account has been created."

           .

       LOGIN-USER.

           DISPLAY " "
           DISPLAY "========== LOGIN =========="

           IF WS-REGISTERED-USERS = 0

               DISPLAY "No registered accounts found."
               EXIT PARAGRAPH

           END-IF

           MOVE 0 TO WS-ATTEMPTS
           MOVE "N" TO WS-LOGIN-SUCCESS

           PERFORM UNTIL WS-ATTEMPTS >= WS-MAX-ATTEMPTS
               OR WS-LOGIN-SUCCESS = "Y"

               DISPLAY " "
               DISPLAY "Username:"
               ACCEPT WS-USERNAME

               DISPLAY "Password:"
               ACCEPT WS-PASSWORD

               MOVE "N" TO WS-USER-FOUND

               PERFORM VARYING WS-SEARCH-INDEX FROM 1 BY 1
                   UNTIL WS-SEARCH-INDEX > WS-REGISTERED-USERS

                   IF WS-STORED-USERNAME(WS-SEARCH-INDEX)
                       = WS-USERNAME

                       IF WS-STORED-PASSWORD(WS-SEARCH-INDEX)
                           = WS-PASSWORD

                           MOVE "Y" TO WS-USER-FOUND

                       END-IF

                   END-IF

               END-PERFORM

               IF WS-USER-FOUND = "Y"

                   MOVE "Y" TO WS-LOGIN-SUCCESS

               ELSE

                   ADD 1 TO WS-ATTEMPTS

                   DISPLAY "Invalid username or password."

                   IF WS-ATTEMPTS < WS-MAX-ATTEMPTS
                       DISPLAY "Attempts remaining: "
                           WS-MAX-ATTEMPTS - WS-ATTEMPTS
                   END-IF

               END-IF

           END-PERFORM

           IF WS-LOGIN-SUCCESS = "Y"

               DISPLAY " "
               DISPLAY "Welcome! Login successful."

           ELSE

               DISPLAY " "
               DISPLAY "Maximum attempts reached."
               DISPLAY "Please try again later."

           END-IF

           .

