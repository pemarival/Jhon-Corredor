package main

import "fmt"

//Curso virtual
type Clasen2 struct {
    *Clasea2
    plataforma string
}

func NewClasen2(nombre, codigo string, duracionHoras int, plataforma string) *Clasen2 {
    return &Clasen2{Clasea2: NewClasea2(nombre, codigo, duracionHoras), plataforma: plataforma}
}

func (c *Clasen2) IniciarCurso() {
    fmt.Println("Iniciando curso virtual en:", c.plataforma)
}

func (c *Clasen2) AgregarLeccion(leccion string) {
    fmt.Println("Agregando lección:", leccion, "al curso en:", c.plataforma)
}

func (c *Clasen2) FinalizarCurso() {
    fmt.Println("Finalizando curso virtual en:", c.plataforma)
}