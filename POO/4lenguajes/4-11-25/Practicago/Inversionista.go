package main

import "fmt"

type Inversionista struct {
	nombre      string // privado
	Inversion   int
	Certificado bool
	Activo      byte
}

// Setter: asignar nombre
func (i *Inversionista) SetNombre(n string) {
	i.nombre = n
}

// Getter: obtener nombre
func (i Inversionista) GetNombre() string {
	return i.nombre
}

// Métodos normales
func (i Inversionista) Invertir() {
	fmt.Println("Nuestro inversionista nos consigna a diario")
}

func (i Inversionista) Saludar() {
	fmt.Println("Hola", i.nombre, "¡bienvenido!")
}

func (i Inversionista) Agradecer(nombre string) {
	fmt.Println("Querido", nombre, "gracias por consignar")
}

func (i Inversionista) SumarInversionistas(a, b int) int {
	return a + b
}

func (i Inversionista) ObtenerDespedida() string {
	return "Adiós inversionista"
}