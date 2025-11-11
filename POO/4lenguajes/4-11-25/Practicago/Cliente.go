package main

import "fmt"

type Cliente struct {
	nombre string // privado (empieza con minúscula)
	Edad   int
	Cedula bool
	Activo byte
}

// Setter: permite modificar el nombre
func (c *Cliente) SetNombre(n string) {
	c.nombre = n
}

// Getter: permite obtener el nombre
func (c Cliente) GetNombre() string {
	return c.nombre
}

// Método sin parámetros
func (c Cliente) Comprar() {
	fmt.Println("Nuestros clientes compran nuestros productos")
}

func (c Cliente) Saludar() {
	fmt.Println("Hola", c.nombre, "¡bienvenida!") // usamos el campo privado
}

// Método con parámetros
func (c Cliente) Agradecer(nombre string) {
	fmt.Println("Querido", nombre, ", gracias por comprar")
}

// Método con retorno
func (c Cliente) SumarClientes(a int, b int) int {
	return a + b
}

func (c Cliente) ObtenerDespedida() string {
	return "Chao cliente"
}
