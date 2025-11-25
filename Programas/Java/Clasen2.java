package Java;

//Curso virtual 
public class Clasen2 extends Clasea2 implements Interfaz2 {
    private String plataforma;

    public Clasen2(String nombre, String codigo, int duracionHoras, String plataforma) {
        super(nombre, codigo, duracionHoras);
        this.plataforma = plataforma;
    }

    @Override
    public void iniciarCurso() {
        //Inicio de curso en plataforma
        System.out.println("Iniciando curso virtual en: " + plataforma);
    }

    @Override
    public void agregarLeccion(String leccion) {
        // Agrega una lección al curso (implementación básica)
        System.out.println("Agregando lección: " + leccion + " al curso en: " + plataforma);
    }

    @Override
    public void finalizarCurso() {
        // Finaliza el curso en la plataforma
        System.out.println("Finalizando curso virtual en: " + plataforma);
    }
}

