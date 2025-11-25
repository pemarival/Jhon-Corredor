package main

import "fmt"

//Examen
type Clasen3 struct {
    *Clasea3
    totalPreguntas int
}

func NewClasen3(nombre string, puntajeMaximo, totalPreguntas int) *Clasen3 {
    base := NewClasea3()
    base.nombre = nombre
    base.puntajeMaximo = puntajeMaximo
    return &Clasen3{Clasea3: base, totalPreguntas: totalPreguntas}
}

func (c *Clasen3) Calificar(respuestasCorrectas int) int {
    if c.totalPreguntas == 0 {
        return 0
    }
    return (respuestasCorrectas * c.puntajeMaximo) / c.totalPreguntas
}

func (c *Clasen3) GenerarPreguntas() {
    // implementación simple
}

func (c *Clasen3) MostrarResultados() {
    fmt.Printf("Resultados - totalPreguntas: %d, puntajeMaximo: %d\n", c.totalPreguntas, c.puntajeMaximo)
}