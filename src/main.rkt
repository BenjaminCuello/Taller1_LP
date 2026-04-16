#lang racket

; Taller N°1 - Lenguajes de Programacion
; Cajero automatico 

; Excepcion personalizada
(struct exn:fail:monto-invalido exn:fail (monto motivo)
  #:transparent)

(define (crear-excepcion-monto monto motivo)
  (exn:fail:monto-invalido
   (format "Operacion rechazada: ~a (monto ingresado: ~a)" motivo monto)
   (current-continuation-marks)
   monto
   motivo))

; Funciones auxiliares
(define (mostrar-menu)
  (displayln " Cajero automatico")
  (displayln "1) Consultar saldo")
  (displayln "2) Depositar dinero")
  (displayln "3) Retirar dinero")
  (displayln "4) Salir")
  (displayln "-----------------------------------"))

(define (leer-texto mensaje)
  (display mensaje)
  (flush-output)
  (read-line))

(define (leer-numero mensaje)
  (define entrada (leer-texto mensaje))
  (define numero (string->number entrada))
  (if numero
      numero
      #f))

; Operaciones del cajero
(define (depositar saldo monto)
  (cond
    [(<= monto 0)
     (raise (crear-excepcion-monto monto "el deposito debe ser mayor que cero"))]
    [else
     (+ saldo monto)]))

(define (retirar saldo monto)
  (cond
    [(<= monto 0)
     (raise (crear-excepcion-monto monto "el retiro debe ser mayor que cero"))]
    [(> monto saldo)
     (raise (crear-excepcion-monto monto "saldo insuficiente para realizar el retiro"))]
    [else
     (- saldo monto)]))

; Programa principal
(define (ejecutar-cajero saldo)
  (with-handlers
      ([exn:fail:monto-invalido?
        (lambda (e)
          (displayln (format "Error: ~a" (exn-message e)))
          (newline)
          (ejecutar-cajero saldo))]
       [exn:fail?
        (lambda (e)
          (displayln "Ocurrio un error inesperado")
          (displayln (exn-message e))
          (newline)
          (ejecutar-cajero saldo))])

    (mostrar-menu)
    (define opcion (leer-texto "Seleccione una opcion: "))

    (cond
      [(or (eof-object? opcion) (string=? opcion "4"))
       (displayln "Programa finalizado correctamente")]

      [(string=? opcion "1")
       (displayln (format "Saldo actual: ~a" saldo))
       (newline)
       (ejecutar-cajero saldo)]

      [(string=? opcion "2")
       (define monto (leer-numero "Ingrese el monto a depositar: "))
       (if (not monto)
           (begin
             (displayln "Entrada invalida: debe ingresar un numero")
             (newline)
             (ejecutar-cajero saldo))
           (let ([nuevo-saldo (depositar saldo monto)])
             (displayln (format "Deposito realizado. Nuevo saldo: ~a" nuevo-saldo))
             (newline)
             (ejecutar-cajero nuevo-saldo)))]

      [(string=? opcion "3")
       (define monto (leer-numero "Ingrese el monto a retirar: "))
       (if (not monto)
           (begin
             (displayln "Entrada invalida: debe ingresar un numero.")
             (newline)
             (ejecutar-cajero saldo))
           (let ([nuevo-saldo (retirar saldo monto)])
             (displayln (format "Retiro realizado. Nuevo saldo: ~a" nuevo-saldo))
             (newline)
             (ejecutar-cajero nuevo-saldo)))]

      [else
       (displayln "Opcion invalida. Intente nuevamente.")
       (newline)
       (ejecutar-cajero saldo)])))

(define (main)
  (ejecutar-cajero 10000))

(main)