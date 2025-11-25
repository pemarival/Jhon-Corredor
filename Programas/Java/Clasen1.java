package Java;

//Instructor
public class Clasen1 extends Clasea1 implements Interfaz1 {
    private String especialidad;

       public Clasen1() {
        super(); // Llama al constructor sin parámetros del padre
        this.especialidad = "";
    }

    @Override
    public String getTipoPersona() {
        return "Instructor";
    }

    @Override
    public void dictarClase() {
        //El instructor dicta la clase de su especialidad
        System.out.println("Dictando clase de " + especialidad);
    }

    @Override
    public void calificarActividades() {
        //El instructor esta calificando actividades
        System.out.println("Calificando actividades");
    }

    @Override
    public void prepararClase() {
        //El instructor se esta preparando para la clase
        System.out.println("Preparando la clase de " + especialidad);
    }
}
