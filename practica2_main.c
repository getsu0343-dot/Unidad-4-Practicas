/*
 * Alumno: Alexis Serrano Salomon - 23170341
 * Práctica: Suma hibrida
 * Descripción: programa en C que manda dos numeros al procedimiento Sumar
 * que esta hecho en MASM (sumar.asm) y muestra el resultado que regresa.
 */
#include <stdio.h>

/* declaramos el procedimiento Sumar que vive en sumar.asm */
int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 20;   /* primer numero que vamos a sumar */
    int segundo = 13;   /* segundo numero que vamos a sumar */

    /* llamamos al procedimiento en ensamblador, el resultado nos llega en eax */
    int resultado = Sumar(primero, segundo);

    /* imprimimos lo que nos regreso */
    printf("Resultado: %d\n", resultado);

    return 0;
}
