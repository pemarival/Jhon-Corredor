package main

import "fmt"

type Empleado struct {
	nombre                string // privado
	Ganancias             int
	TarjetaIdentificadora bool
	Activo                byte
}

// Setter: permite modificar el nombre
func (e *Empleado) SetNombre(n string) {
	e.nombre = n
}

// Getter: permite obtener el nombre
func (e Empleado) GetNombre() string {
	return e.nombre
}

// Método sin parámetros
func (e Empleado) Facturar() {
	fmt.Println("Nuestros empleados facturan a diario")
}

func (e Empleado) Saludar() {
	fmt.Println("Hola", e.nombre, "¡bienvenido!")
}

func (e Empleado) Agradecer(nombre string) {
	fmt.Println("Querido", nombre, ", gracias por trabajar con nosotros")
}

// Método con retorno
func (e Empleado) SumarEmpleados(a, b int) int {
	return a + b
}

func (e Empleado) ObtenerDespedida() string {
	return "Chao empleado"
}