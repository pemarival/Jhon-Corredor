package main

//Curso base
type Clasea2 struct {
    nombre       string
    codigo       string
    duracionHoras int
}

func NewClasea2(nombre, codigo string, duracionHoras int) *Clasea2 {
    return &Clasea2{nombre: nombre, codigo: codigo, duracionHoras: duracionHoras}
}