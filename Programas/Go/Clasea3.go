package main

//Evaluacion
type Clasea3 struct {
    nombre        string
    puntajeMaximo int
}

func NewClasea3() *Clasea3 { return &Clasea3{} }
func NewClasea3Copy(orig *Clasea3) *Clasea3 {
    return &Clasea3{nombre: orig.nombre, puntajeMaximo: orig.puntajeMaximo}
}