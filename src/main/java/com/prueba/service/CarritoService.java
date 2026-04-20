package com.prueba.service;

public class CarritoService {

    // MÉTODO 1 Cambiado para los tests
    public double calcularTotal(double precio, int cantidad) {
        // 1. Validaciones
        if (cantidad == 0) {
            throw new IllegalArgumentException("La cantidad no puede ser cero");
        }
        if (precio < 0) {
            throw new IllegalArgumentException("El precio no puede ser negativo");
        }


        return precio * cantidad;
    }

    // MÉTODO 2
    public double calcularTotalConDescuento(double precio, int cantidad, double descuento) {
        // 1. Validaciones
        if (descuento < 0) {
            throw new IllegalArgumentException("El descuento no puede ser negativo");
        }

        // 2. Lógica
        double total = precio * cantidad;
        return total - (total * descuento);
    }
}