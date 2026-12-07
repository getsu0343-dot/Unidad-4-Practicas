; Alumno: Alexis Serrano Salomon - 23170341
; Práctica: Consulta deteccion unidades almacenamiento
; Descripción: muestra las unidades disponibles usando GetLogicalDrives y revisando los bits de la mascara de la A a la Z. Si presionan una tecla vuelve a revisar (para ver si conectaron o quitaron una USB); con ESC se termina el programa.

INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL   ; funcion de windows, regresa en eax la mascara de unidades (bit 0 = A:)

.data
    titulo  BYTE "Unidades disponibles:", 0
    aviso   BYTE "Conecte o retire USB", 0
    salida  BYTE "Presione ESC", 0
    unidad  BYTE "A:\", 0         ; la primera letra la vamos cambiando en cada vuelta
    mascara DWORD ?               ; aqui guardamos los bits de las unidades

.code
main PROC
Actualizar:
    ; limpiamos la pantalla y ponemos el titulo
    call Clrscr
    mov  edx, OFFSET titulo
    call WriteString
    call Crlf

    ; le pedimos a windows la mascara de unidades
    INVOKE GetLogicalDrives
    cmp  eax, 0
    je   ErrorLectura          ; si regreso 0 es que fallo

    ; guardamos la mascara y empezamos desde la letra A
    mov  mascara, eax
    mov  unidad, 'A'

Revisar:
    ; checamos el bit 0, si esta apagado esa unidad no existe
    test mascara, 1
    jz   Siguiente

    ; si existe, imprimimos la letra de la unidad
    mov  edx, OFFSET unidad
    call WriteString
    call Crlf

Siguiente:
    ; recorremos la mascara para que el siguiente bit quede en la posicion 0
    shr  mascara, 1
    inc  unidad                ; pasamos a la siguiente letra
    cmp  unidad, 'Z'
    jbe  Revisar               ; seguimos hasta revisar la Z

    ; mostramos los mensajes de abajo
    call Crlf
    mov  edx, OFFSET aviso
    call WriteString
    call Crlf
    mov  edx, OFFSET salida
    call WriteString
    call Crlf

Esperar:
    ; leemos una tecla, si es ESC (1Bh) nos salimos
    call ReadChar
    cmp  al, 1Bh
    je   Fin
    jmp  Actualizar            ; cualquier otra tecla vuelve a revisar las unidades

ErrorLectura:
    ; si fallo la lectura avisamos y volvemos a intentar
    mov  edx, OFFSET aviso
    call WriteString
    call Crlf
    jmp  Actualizar

Fin:
    exit
main ENDP
END main
