package main

import "fmt"

//Instructor
type Clasen1 struct {
    *Clasea1
    especialidad string
}

func NewClasen1() *Clasen1 {
    return &Clasen1{Clasea1: NewClasea1Empty(), especialidad: ""}
}

func NewClasen1With(nombre, documento, especialidad string) *Clasen1 {
    return &Clasen1{Clasea1: NewClasea1WithValues(nombre, documento), especialidad: especialidad}
}

func (c *Clasen1) GetTipoPersona() string {
    return "Instructor"
}

func (c *Clasen1) DictarClase() {
    fmt.Println("Dictando clase de", c.especialidad)
}

func (c *Clasen1) CalificarActividades() {
    fmt.Println("Calificando actividades")
}

func (c *Clasen1) PrepararClase() {
    fmt.Println("Preparando la clase de", c.especialidad)
}