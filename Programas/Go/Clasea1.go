package main

//Persona
type Clasea1 struct {
    nombre    string
    documento string
}

func NewClasea1Empty() *Clasea1 {
    return &Clasea1{nombre: "", documento: ""}
}

func NewClasea1Null() *Clasea1 {
    return &Clasea1{nombre: "", documento: ""} // en Go no hay null para string; string vacía representa ausencia
}

func NewClasea1WithValues(nombre, documento string) *Clasea1 {
    return &Clasea1{nombre: nombre, documento: documento}
}