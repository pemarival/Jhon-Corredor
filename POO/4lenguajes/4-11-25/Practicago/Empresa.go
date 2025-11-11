package main

import "fmt"

type Empresa struct {
	nombre       string // privado
	Gastos       int
	SeguroSocial bool
	Activo       byte
}

// Setter: permite asignar el nombre
func (e *Empresa) SetNombre(n string) {
	e.nombre = n
}

//  Getter: permite obtener el nombre
func (e Empresa) GetNombre() string {
	return e.nombre
}

// Métodos normales
func (e Empresa) MostrarGastos() {
	fmt.Println("Nuestra empresa es la mejor a nivel mundial")
}

func (e Empresa) Saludar() {
	fmt.Println("Hola", e.nombre, "¡bienvenido!")
}

func (e Empresa) Agradecer(nombre string) {
	fmt.Println("Querido", nombre, "gracias por crear la empresa")
}

func (e Empresa) SumarEmpresas(a, b int) int {
	return a + b
}

func (e Empresa) ObtenerDespedida() string {
	return "Chao empresa"
}
