# Taller N°1 - Lenguajes de Programación

## Grupo B
- Ignacio Hector Cruz Reyes
- Maximiliano Pizarro Bravo
- Benjamin Cuello Cuello

## Lenguaje utilizado
Este trabajo fue desarrollado en Racket.

## Descripción del programa principal
El programa principal consiste en un cajero automático simple que funciona por terminal.

Su objetivo es permitir al usuario realizar operaciones básicas sobre un saldo inicial. Las opciones disponibles son consultar saldo, depositar dinero, retirar dinero y salir del programa.

Además del funcionamiento normal, el programa incluye una excepción personalizada para manejar montos inválidos ingresados por el usuario durante las operaciones de depósito y retiro.

## Estructura de archivos
La entrega se organiza con la siguiente estructura:

```text
Taller1-{ID}/
├── src/
│   └── main.rkt
└── README.md
```

- `src/main.rkt`: contiene el código fuente del programa y la excepción personalizada.
- `README.md`: contiene la documentación del programa y de la excepción.

## Uso del programa
El programa se ejecuta por terminal.

Al iniciarlo, se muestra un menú con cuatro opciones:
1. Consultar saldo
2. Depositar dinero
3. Retirar dinero
4. Salir

El usuario debe escribir el número de la opción que desea ejecutar.

### Tipos de entradas aceptadas
El programa acepta los siguientes tipos de entrada:
- una opción de menú, ingresada como texto: `"1"`, `"2"`, `"3"` o `"4"`
- un monto de dinero, ingresado como valor numérico

### Posibilidades de uso
- Si el usuario selecciona la opción 1, el programa muestra el saldo actual.
- Si el usuario selecciona la opción 2, el programa solicita un monto y, si es válido, lo suma al saldo.
- Si el usuario selecciona la opción 3, el programa solicita un monto y, si es válido y no supera el saldo disponible, lo descuenta.
- Si el usuario selecciona la opción 4, el programa finaliza su ejecución de forma normal.

### Comportamiento ante entradas inválidas
- Si el usuario ingresa una opción distinta de las disponibles, el programa informa que la opción es inválida y vuelve a mostrar el menú.
- Si el usuario ingresa un valor que no corresponde a un número cuando se solicita un monto, el programa informa el problema y vuelve al menú.
- Si el usuario intenta depositar o retirar un monto menor o igual a cero, se eleva una excepción personalizada.
- Si el usuario intenta retirar un monto mayor al saldo disponible, también se eleva una excepción personalizada.

## Excepción personalizada

### Nombre
La excepción personalizada definida en este trabajo es `exn:fail:monto-invalido`.

### Objetivo
Su objetivo es manejar operaciones con montos inválidos sin que el programa termine de forma forzosa.

### Gatillos
La excepción se eleva en los siguientes casos:
- cuando se intenta depositar un monto menor o igual a cero
- cuando se intenta retirar un monto menor o igual a cero
- cuando se intenta retirar un monto mayor al saldo disponible

### Componentes
La excepción personalizada contiene los siguientes componentes:
- un mensaje de error
- el monto ingresado por el usuario
- el motivo por el cual la operación fue rechazada

### Funcionamiento
Cuando el programa detecta una situación inválida en una operación de depósito o retiro, crea y eleva la excepción correspondiente.

Luego, en el programa principal, la excepción es capturada y manejada. En lugar de cerrarse de forma forzosa, el programa muestra el mensaje de error y continúa funcionando.

## Dependencias
Este trabajo no requiere dependencias externas ni librerías adicionales. Solo utiliza las funcionalidades base de Racket.
