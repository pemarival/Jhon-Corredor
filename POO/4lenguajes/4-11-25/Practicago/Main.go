package main

import "fmt"

func main() {
	// Crear objetos
	cliente1 := Cliente{nombre: "Karla", Edad: 18, Cedula: true, Activo: 1}
	empleado1 := Empleado{nombre: "Carlos", Ganancias: 1000, TarjetaIdentificadora: false, Activo: 1}
	empresa1 := Empresa{nombre: "Pictusatra", Gastos: 50000, SeguroSocial: true, Activo: 1}
	inversionista1 := Inversionista{nombre: "Juana", Inversion: 2000000, Certificado: false, Activo: 1}
	jefe1 := Jefe{nombre: "Lucas", Pago: 1000000, Experiencia: true, Activo: 1}

	fmt.Println(cliente1.nombre, "tiene", cliente1.Edad, "años con cédula", cliente1.Cedula)

	fmt.Println("----------")
	
	fmt.Println(cliente1.GetNombre());
	cliente1.Comprar()
	cliente1.Saludar()
	cliente1.Agradecer("Rastacuando")
	fmt.Println("Hay", cliente1.SumarClientes(300, 397), "clientes")
	fmt.Println(cliente1.ObtenerDespedida())

	fmt.Println("----------")

	fmt.Println(empleado1.GetNombre())
	empleado1.Facturar()
	empleado1.Saludar()
	empleado1.Agradecer("Piroberta")
	fmt.Println("Hay", empleado1.SumarEmpleados(50, 3), "empleados")
	fmt.Println(empleado1.ObtenerDespedida())

	fmt.Println("----------")
	
	fmt.Println(empresa1.GetNombre())
	empresa1.MostrarGastos()
	empresa1.Saludar()
	empresa1.Agradecer("Mago")
	fmt.Println("Hay", empresa1.SumarEmpresas(132, 150), "empresas en el país")
	fmt.Println(empresa1.ObtenerDespedida())

	fmt.Println("----------")

	fmt.Println(inversionista1.GetNombre())
	inversionista1.Invertir()
	inversionista1.Saludar()
	inversionista1.Agradecer("Chato")
	fmt.Println("Hay", inversionista1.SumarInversionistas(123, 250), "inversionistas")
	fmt.Println(inversionista1.ObtenerDespedida())

	fmt.Println("----------")

	fmt.Println(jefe1.GetNombre())
	jefe1.Pagar()
	jefe1.Saludar()
	jefe1.Agradecer("Tovar")
	fmt.Println("Hay", jefe1.SumarJefes(1, 4), "jefes")
	fmt.Println(jefe1.ObtenerDespedida())
}
