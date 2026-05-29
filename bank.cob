>>SOURCE FORMAT FREE


IDENTIFICATION DIVISION.
PROGRAM-ID. BANK.

DATA DIVISION.
WORKING-STORAGE SECTION.
01 USER-CHOICE     PIC 9.
01 BALANCE         PIC 9(4)V99 VALUE 100.
01 BALANCE-DISPLAY PIC Z(4).99.
01 AMOUNT          PIC 9(4)V99.

PROCEDURE DIVISION.
MAIN-PROCEDURE.

       DISPLAY "====================".
       DISPLAY "   MINI COBOL BANK  ".
       DISPLAY "====================".
       DISPLAY "1. Show Balance".
       DISPLAY "2. Deposit Money".
       DISPLAY "3. Withdraw Money".
       DISPLAY "4. Exit".
       DISPLAY " ".
       DISPLAY "Enter choice: ".

       ACCEPT USER-CHOICE.

       DISPLAY "You selected: " USER-CHOICE.
       
       EVALUATE USER-CHOICE
           WHEN 1
               MOVE BALANCE TO BALANCE-DISPLAY
               DISPLAY "Balance: " BALANCE-DISPLAY
           WHEN 2
               DISPLAY "Enter amount to deposit: "
               ACCEPT AMOUNT
               ADD AMOUNT TO BALANCE
               MOVE BALANCE TO BALANCE-DISPLAY
               DISPLAY "Balance: " BALANCE-DISPLAY
           WHEN 3
               DISPLAY "Enter amount to withdraw: "
               ACCEPT AMOUNT
               IF AMOUNT > BALANCE
                   DISPLAY "Not enough money."
               ELSE
                   SUBTRACT AMOUNT FROM BALANCE
                   MOVE BALANCE TO BALANCE-DISPLAY
                   DISPLAY "Balance: " BALANCE-DISPLAY
               END-IF
       END-EVALUATE

       STOP RUN.