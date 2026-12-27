REMM ===============================================
REMM VISOR Y EDITOR DE CSV v3 - VR-BASIC
REMM L lista - A anade - E edita - B borra
REMM G guarda - Q sale
REMM ===============================================
DEFINT A-Z
MAXFILES = 6
CALL SPEED(100)
SCREEN 0
WIDTH 80
KEY OFF
COLOR 11, 1, 1
DIM ZR$(500)
ZN = 0
CLS
PRINT "VISOR Y EDITOR DE CSV"
INPUT "Archivo CSV"; ZA$
ON ERROR GOTO @NUEVO
OPEN ZA$ FOR INPUT AS #2
@CARGA:
ON ERROR GOTO @CARGADO
INPUT #2, ZL$
ZN = ZN + 1
ZR$(ZN) = ZL$
GOTO @CARGA
@CARGADO:
CLOSE #2
ON ERROR GOTO 0
GOTO @MENU
@NUEVO:
ZN = 0
RESUME @MENU
@MENU:
PRINT "Archivo:"; ZA$; " Filas:"; ZN
PRINT "L lista - A a" + CHR$(164) + "ade - E edita - B borra - N carpeta nueva - G guarda - Q sale"
@TECLA:
ZK$ = INKEY$
IF ZK$ = "" THEN GOTO @TECLA
IF ZK$ = "q" OR ZK$ = "Q" THEN END
IF ZK$ = "l" OR ZK$ = "L" THEN GOSUB @LISTA
IF ZK$ = "a" OR ZK$ = "A" THEN GOSUB @ANADE
IF ZK$ = "e" OR ZK$ = "E" THEN GOSUB @EDITA
IF ZK$ = "b" OR ZK$ = "B" THEN GOSUB @BORRA
IF ZK$ = "n" OR ZK$ = "N" THEN GOSUB @CARPETA
IF ZK$ = "g" OR ZK$ = "G" THEN GOSUB @GUARDA
GOTO @MENU
@LISTA:
CLS
ZP = 1
@PAGINA:
ZE = ZP + 19
IF ZE > ZN THEN ZE = ZN
FOR ZI = ZP TO ZE
PRINT ZI; ": "; ZR$(ZI)
NEXT ZI
IF ZE >= ZN THEN GOTO @ESPERA
PRINT "ESPACIO sigue - Q vuelve"
@TECLAP:
ZK$ = INKEY$
IF ZK$ = "" THEN GOTO @TECLAP
IF ZK$ = "q" OR ZK$ = "Q" THEN RETURN
ZP = ZE + 1
CLS
GOTO @PAGINA
@ESPERA:
PRINT "Pulsa una tecla"
@ESPERA2:
IF INKEY$ = "" THEN GOTO @ESPERA2
RETURN
@ANADE:
CLS
INPUT "Fila nueva, campos separados por punto y coma"; ZL$
ZN = ZN + 1
ZR$(ZN) = ZL$
RETURN
@EDITA:
CLS
INPUT "Numero de fila"; ZI
IF ZI < 1 OR ZI > ZN THEN RETURN
PRINT "Actual:"; ZR$(ZI)
INPUT "Fila nueva"; ZL$
ZR$(ZI) = ZL$
RETURN
@BORRA:
CLS
INPUT "Numero de fila a borrar"; ZI
IF ZI < 1 OR ZI > ZN THEN RETURN
FOR ZJ = ZI TO ZN - 1
ZR$(ZJ) = ZR$(ZJ + 1)
NEXT ZJ
ZN = ZN - 1
RETURN
@GUARDA:
OPEN ZA$ FOR OUTPUT AS #2
FOR ZI = 1 TO ZN
PRINT #2, ZR$(ZI)
NEXT ZI
CLOSE #2
PRINT "Guardado"
FOR ZJ = 1 TO 1000
NEXT ZJ
RETURN

@CARPETA:
CLS
INPUT "Carpeta nueva, por ejemplo datos o ../datos"; ZD$
CALL MKDIR (ZD$)
PRINT "Carpeta creada:"; ZD$
FOR ZJ = 1 TO 1000
NEXT ZJ
RETURN
