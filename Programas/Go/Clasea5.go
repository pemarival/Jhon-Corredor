package main

//Reporte
type Clasea5 struct {
    fechaGeneracion string
}

func NewClasea5(fecha string) *Clasea5 { return &Clasea5{fechaGeneracion: fecha} }