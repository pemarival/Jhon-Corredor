package main

import "fmt"

//Material PDF
type Clasen4 struct {
    *Clasea4
    numPaginas int
}

func NewClasen4(titulo, autor string, numPaginas int) *Clasen4 {
    return &Clasen4{Clasea4: NewClasea4TituloAutor(titulo, autor), numPaginas: numPaginas}
}

func (c *Clasen4) Mostrar() {
    fmt.Println("Abriendo PDF:", c.titulo)
}
func (c *Clasen4) Descargar() {
    fmt.Println("Descargando PDF:", c.titulo)
}
func (c *Clasen4) Abrir() {
    fmt.Println("Abriendo PDF:", c.titulo)
}
func (c *Clasen4) Imprimir() {
    fmt.Println("Imprimiendo PDF:", c.titulo)
}