; Alumno: Alexis Serrano Salomon - 23170341
; Práctica: Colores cursor
; Descripción: escribe "ABCD" en la celda (15,12) de la consola, despues mueve el cursor con Gotoxy a la celda (16,12) y cambia dos letras por "XY" con otro color usando SetTextColor. Al final en pantalla se ve AXYD.

INCLUDE Irvine32.inc

.data
    aviso        BYTE "Presiona una tecla...", 0
    textoInicial BYTE "ABCD", 0   ; texto que se escribe primero
    reemplazo    BYTE "XY", 0     ; letras que van a tapar a la B y la C

.code
main PROC
    ; ponemos letra amarilla con fondo azul y limpiamos la pantalla con ese color
    mov  eax, yellow + (blue * 16)
    call SetTextColor
    call Clrscr

    ; mostramos el aviso y esperamos a que piquen una tecla
    mov  edx, OFFSET aviso
    call WriteString
    call ReadChar

    ; mandamos el cursor a la columna 15, fila 12
    mov  dl, 15
    mov  dh, 12
    call Gotoxy

    ; escribimos "ABCD" (queda de la columna 15 a la 18)
    mov  edx, OFFSET textoInicial
    call WriteString
    call ReadChar

    ; regresamos el cursor a la columna 16, que es donde quedo la B
    mov  dl, 16
    mov  dh, 12
    call Gotoxy

    ; cambiamos a letra blanca con fondo negro para lo que sigue
    mov  eax, white + (black * 16)
    call SetTextColor
    call ReadChar

    ; escribimos "XY" encima de "BC", asi queda AXYD
    mov  edx, OFFSET reemplazo
    call WriteString
    call ReadChar

    ; volvemos al color del principio y esperamos una tecla antes de salir
    mov  eax, yellow + (blue * 16)
    call SetTextColor
    call ReadChar

    exit
main ENDP
END main
