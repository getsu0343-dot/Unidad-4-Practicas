# Unidad-4-Practicas
# Índice de Prácticas — Lenguajes de Interfaz

**Alumno:** Alexis Serrano Salomon[cite: 1, 2, 3, 4]

| Práctica | Tema | Archivos | Descripción breve |

| **Práctica 1** | Colores y posicionamiento de cursor[cite: 1] | [`practica1_colores_cursor.asm`](./practica1_colores_cursor.asm)[cite: 1] | Escribe `"ABCD"` en `(15,12)`, posiciona el cursor con `Gotoxy` en `(16,12)` y sobrescribe `"XY"` con otro color (`SetTextColor`) para mostrar `"AXYD"`[cite: 1]. |

| **Práctica 2** | Suma híbrida (C + MASM)[cite: 2, 3] | [`practica2_main.c`](./practica2_main.c)[cite: 2]<br>[`practica2_sumar.asm`](./practica2_sumar.asm)[cite: 3] | Programa en C que invoca el procedimiento `Sumar` en MASM bajo la convención `stdcall`, recibe dos enteros por pila y devuelve la suma en `EAX`[cite: 2, 3]. |

| **Práctica 3** | Detección de unidades de almacenamiento[cite: 4] | [`practica3_deteccion_unidades.asm`](./practica3_deteccion_unidades.asm)[cite: 4] | Consulta las unidades lógicas (`A:`–`Z`) mediante `GetLogicalDrives`, actualiza la vista al pulsar una tecla (detección de USB) y finaliza con `ESC`[cite: 4]. |

## Contenido del repositorio
- [Práctica 1: Colores y posicionamiento de cursor](./practica1_colores_cursor.asm)[cite: 1]
- [Práctica 2: Suma híbrida (C + MASM)](./practica2_main.c)[cite: 2] — [Procedimiento MASM](./practica2_sumar.asm)[cite: 3]
- [Práctica 3: Detección de unidades de almacenamiento](./practica3_deteccion_unidades.asm)[cite: 4]