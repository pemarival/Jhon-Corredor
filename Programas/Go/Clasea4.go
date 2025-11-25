package main

//Material de estudio
type Clasea4 struct {
    titulo string
    autor  string
}

func NewClasea4Titulo(titulo string) *Clasea4 { return &Clasea4{titulo: titulo} }
func NewClasea4TituloAutor(titulo, autor string) *Clasea4 { return &Clasea4{titulo: titulo, autor: autor} }
