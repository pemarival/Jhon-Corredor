package main

import "fmt"

type Jefe struct {
	nombre      string // privado
	Pago        int
	Experiencia bool
	Activo      byte
}

// Setter: asignar nombre
func (j *Jefe) SetNombre(n string) {
	j.nombre = n
}

// Getter: obtener nombre
func (j Jefe) GetNombre() string {
	return j.nombre
}

// Métodos normales
func (j Jefe) Pagar() {
	fmt.Println("El jefe paga puntual a todos sus empleados")
}

func (j Jefe) Saludar() {
	fmt.Println("Hola", j.nombre, "¡bienvenido!")
}

func (j Jefe) Agradecer(apellido string) {
	fmt.Println("Querido", apellido, "gracias por liderarnos")
}

func (j Jefe) SumarJefes(a, b int) int {
	return a + b
}

func (j Jefe) ObtenerDespedida() string {
	return "Adiós jefe"
}