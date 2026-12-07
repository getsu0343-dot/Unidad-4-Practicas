; Alumno: Alexis Serrano Salomon - 23170341
; Práctica: Suma hibrida
; Descripción: procedimiento Sumar hecho en MASM que se llama desde el programa en C. Recibe dos enteros por la pila (STDCALL) y regresa la suma en EAX.

.386
.model flat, stdcall      ; modelo plano de 32 bits con convencion stdcall
option casemap:none       ; respeta mayusculas y minusculas (Sumar no es igual a sumar)

.data

.code
; ...
; Procedimiento: Sumar
; Entrada: primero, segundo = numeros que manda C por la pila
; Salida : EAX = primero + segundo
; ...
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
    mov  eax, primero     ; metemos el primer numero en eax
    add  eax, segundo     ; le sumamos el segundo, el resultado se queda en eax para C

    ret                   ; con stdcall el procedimiento limpia la pila al regresar
Sumar ENDP
END
