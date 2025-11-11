public class Main {
    public static void main(String[] args) {

        // 5 intancias 
        Aire aire1 = new Aire("Grande", "Samsung", "Blanco");
        Aire aire2 = new Aire("Mediano", "LG", "Negro");
        Aire aire3 = new Aire("Pequeño", "Daikin", "Gris");
        Aire aire4 = new Aire("Grande", "Panasonic", "Plateado");
        Aire aire5 = new Aire("Mediano", "Whirlpool", "Azul");

        // Llamar al método ventilar
        aire1.ventilar();
        aire2.ventilar();
        aire3.ventilar();
        aire4.ventilar();
        aire5.ventilar();

        //--------------------------

        // 5 instancias
        Aprendiz aprendiz1 = new Aprendiz("Laura", 101, 256789);
        Aprendiz aprendiz2 = new Aprendiz("Carlos", 102, 256790);
        Aprendiz aprendiz3 = new Aprendiz("Valentina", 103, 256791);
        Aprendiz aprendiz4 = new Aprendiz("Andrés", 104, 256792);
        Aprendiz aprendiz5 = new Aprendiz("Sofía", 105, 256793);

        // Llamar al método aprender
        aprendiz1.aprender();
        aprendiz2.aprender();
        aprendiz3.aprender();
        aprendiz4.aprender();
        aprendiz5.aprender();

        //--------------------------

        // 5 instancias
        Auricular auricular1 = new Auricular("Sony", "Negro", 120000);
        Auricular auricular2 = new Auricular("JBL", "Blanco", 95000);
        Auricular auricular3 = new Auricular("Samsung", "Azul", 110000);
        Auricular auricular4 = new Auricular("Apple", "Plateado", 350000);
        Auricular auricular5 = new Auricular("Logitech", "Rojo", 80000);

        // Llamar al método escuchar() para cada auricular
        auricular1.escuchar();
        auricular2.escuchar();
        auricular3.escuchar();
        auricular4.escuchar();
        auricular5.escuchar();

        //--------------------------

        // 5 instancias
        Bolso bolso1 = new Bolso("Gucci", 1500.0, "Negro");
        Bolso bolso2 = new Bolso("Chanel", 2500.0, "Rojo");
        Bolso bolso3 = new Bolso("Louis Vuitton", 3000.0, "Marrón");
        Bolso bolso4 = new Bolso("Prada", 1800.0, "Azul");
        Bolso bolso5 = new Bolso("Fendi", 2200.0, "Verde");

        // Llamar al método guardar() en cada objeto
        bolso1.guardar();
        bolso2.guardar();
        bolso3.guardar();
        bolso4.guardar();
        bolso5.guardar();

        //--------------------------

        // 5 instancias 
        Bombillo bombillo1 = new Bombillo("Vidrio", "Redonda", "Blanco");
        Bombillo bombillo2 = new Bombillo("Plástico", "Alargada", "Amarillo");
        Bombillo bombillo3 = new Bombillo("Metal", "Espiral", "Azul");
        Bombillo bombillo4 = new Bombillo("Vidrio", "Cónica", "Rojo");
        Bombillo bombillo5 = new Bombillo("Cerámica", "Ovalada", "Verde");

        // Llamar al método alumbrar() para cada bombillo
        bombillo1.alumbrar();
        bombillo2.alumbrar();
        bombillo3.alumbrar();
        bombillo4.alumbrar();
        bombillo5.alumbrar();
        
        //--------------------------

        // 5 instancias
        Cable cable1 = new Cable("Negro", 1.5, "Samsung");
        Cable cable2 = new Cable("Blanco", 2.0, "Apple");
        Cable cable3 = new Cable("Rojo", 1.0, "Sony");
        Cable cable4 = new Cable("Azul", 3.0, "Xiaomi");
        Cable cable5 = new Cable("Gris", 2.5, "LG");

        // Llamar al método cargar() en cada objeto
        cable1.cargar();
        cable2.cargar();
        cable3.cargar();
        cable4.cargar();
        cable5.cargar();

        //--------------------------

        // 5 instancias
        Calculadora calculadora1 = new Calculadora(10.0, "Negra", 20.0);
        Calculadora calculadora2 = new Calculadora(8.5, "Gris", 18.0);
        Calculadora calculadora3 = new Calculadora(12.0, "Azul", 25.0);
        Calculadora calculadora4 = new Calculadora(9.0, "Roja", 22.0);
        Calculadora calculadora5 = new Calculadora(11.5, "Verde", 24.0);

        // Llamar al método calcular() en cada objeto
        calculadora1.calcular();
        calculadora2.calcular();
        calculadora3.calcular();
        calculadora4.calcular();
        calculadora5.calcular();

        //--------------------------

        // 5 instancias
        Candado candado1 = new Candado("Metal", "Yale", "Negro");
        Candado candado2 = new Candado("Acero", "MasterLock", "Plateado");
        Candado candado3 = new Candado("Hierro", "Abus", "Rojo");
        Candado candado4 = new Candado("Aluminio", "Tesa", "Azul");
        Candado candado5 = new Candado("Titanio", "Stanley", "Dorado");

        // Llamar al método asegurar() para cada objeto
        candado1.asegurar();
        candado2.asegurar();
        candado3.asegurar();
        candado4.asegurar();
        candado5.asegurar();

        //--------------------------

        // 5 instancias 
        Cartuchera cartuchera1 = new Cartuchera("Grande", "Rectangular", "Roja");
        Cartuchera cartuchera2 = new Cartuchera("Mediana", "Cilíndrica", "Azul");
        Cartuchera cartuchera3 = new Cartuchera("Pequeña", "Cuadrada", "Verde");
        Cartuchera cartuchera4 = new Cartuchera("Grande", "Ovalada", "Amarilla");
        Cartuchera cartuchera5 = new Cartuchera("Mediana", "Rectangular", "Negra");

        // Llamar al método guardar() en cada objeto
        cartuchera1.guardar();
        cartuchera2.guardar();
        cartuchera3.guardar();
        cartuchera4.guardar();
        cartuchera5.guardar();

        //--------------------------

        // 5 instancias
        Celular celular1 = new Celular("Metal", "Rectangular", "Negro");
        Celular celular2 = new Celular("Plástico", "Cuadrado", "Blanco");
        Celular celular3 = new Celular("Vidrio", "Rectangular", "Azul");
        Celular celular4 = new Celular("Aluminio", "Ovalado", "Rojo");
        Celular celular5 = new Celular("Cerámica", "Rectangular", "Dorado");

        // Llamar al método usar() en cada objeto
        celular1.usar();
        celular2.usar();
        celular3.usar();
        celular4.usar();
        celular5.usar();

        //--------------------------

        // 5 instancias
        Computador computador1 = new Computador("Dell", "15 pulgadas", "Portátil");
        Computador computador2 = new Computador("HP", "17 pulgadas", "Escritorio");
        Computador computador3 = new Computador("Lenovo", "14 pulgadas", "Portátil");
        Computador computador4 = new Computador("Asus", "16 pulgadas", "Portátil");
        Computador computador5 = new Computador("Mac", "13 pulgadas", "Portátil");

        // Llamar al método investigar() en cada objeto
        computador1.investigar();
        computador2.investigar();
        computador3.investigar();
        computador4.investigar();
        computador5.investigar();

        //--------------------------

        // 5 intancias
        Corrector corrector1 = new Corrector("Bic", "Plástico", "Pequeño");
        Corrector corrector2 = new Corrector("Faber-Castell", "Plástico", "Mediano");
        Corrector corrector3 = new Corrector("Maped", "Metal", "Pequeño");
        Corrector corrector4 = new Corrector("Stabilo", "Plástico", "Grande");
        Corrector corrector5 = new Corrector("Pilot", "Plástico", "Mediano");

        // Llamar al método borrar() en cada objeto
        corrector1.borrar();
        corrector2.borrar();
        corrector3.borrar();
        corrector4.borrar();
        corrector5.borrar();

        //--------------------------

        // 5 instncias 
        Cuaderno cuaderno1 = new Cuaderno("Rayado", "Cartulina", "$5");
        Cuaderno cuaderno2 = new Cuaderno("Cuadriculado", "Plástico", "$6");
        Cuaderno cuaderno3 = new Cuaderno("Liso", "Cartón", "$4");
        Cuaderno cuaderno4 = new Cuaderno("Rayado", "Plástico", "$7");
        Cuaderno cuaderno5 = new Cuaderno("Cuadriculado", "Cartulina", "$5");

        // Llamar al método mostrar() en cada objeto
        cuaderno1.mostrar();
        cuaderno2.mostrar();
        cuaderno3.mostrar();
        cuaderno4.mostrar();
        cuaderno5.mostrar();

        //--------------------------

        // 5 instancias
        Enchufe enchufe1 = new Enchufe("Panasonic", "Blanco", "$10");
        Enchufe enchufe2 = new Enchufe("Bticino", "Negro", "$12");
        Enchufe enchufe3 = new Enchufe("Legrand", "Gris", "$15");
        Enchufe enchufe4 = new Enchufe("Schneider", "Blanco", "$11");
        Enchufe enchufe5 = new Enchufe("Havells", "Negro", "$13");

        // Llamar al método conectar() en cada objeto
        enchufe1.conectar();
        enchufe2.conectar();
        enchufe3.conectar();
        enchufe4.conectar();
        enchufe5.conectar();

        //--------------------------

        // 5 intancias
        Escoba escoba1 = new Escoba("Madera", "Recta", "Marrón");
        Escoba escoba2 = new Escoba("Plástico", "Curva", "Roja");
        Escoba escoba3 = new Escoba("Bambú", "Recta", "Natural");
        Escoba escoba4 = new Escoba("Metal", "Curva", "Gris");
        Escoba escoba5 = new Escoba("Madera", "Recta", "Negra");

        // Llamar al método barrer() en cada objeto
        escoba1.barrer();
        escoba2.barrer();
        escoba3.barrer();
        escoba4.barrer();
        escoba5.barrer();

        //--------------------------

        // 5 instancias
        Impresora impresora1 = new Impresora("Plástico", "Recta", "Negra");
        Impresora impresora2 = new Impresora("Metal", "Curva", "Gris");
        Impresora impresora3 = new Impresora("Plástico", "Recta", "Blanca");
        Impresora impresora4 = new Impresora("Metal", "Recta", "Negra");
        Impresora impresora5 = new Impresora("Plástico", "Curva", "Azul");

        // Llamar al método imprimir() en cada objeto
        impresora1.imprimir();
        impresora2.imprimir();
        impresora3.imprimir();
        impresora4.imprimir();
        impresora5.imprimir();

        //--------------------------

        // 5 instancias
        Llave llave1 = new Llave("Metal", "Recta", "Plateada");
        Llave llave2 = new Llave("Latón", "Curva", "Dorada");
        Llave llave3 = new Llave("Acero", "Recta", "Gris");
        Llave llave4 = new Llave("Hierro", "Curva", "Negra");
        Llave llave5 = new Llave("Aluminio", "Recta", "Plateada");

        // Llamar al método acceder() en cada objeto
        llave1.acceder();
        llave2.acceder();
        llave3.acceder();
        llave4.acceder();
        llave5.acceder();

        //--------------------------

        // 5 instancias
        Mesa mesa1 = new Mesa("Madera", "Rectangular", "Marrón");
        Mesa mesa2 = new Mesa("Metal", "Cuadrada", "Gris");
        Mesa mesa3 = new Mesa("Plástico", "Redonda", "Blanca");
        Mesa mesa4 = new Mesa("Vidrio", "Rectangular", "Transparente");
        Mesa mesa5 = new Mesa("Madera", "Ovalada", "Natural");

        // Llamar al método sostener() en cada objeto
        mesa1.sostener();
        mesa2.sostener();
        mesa3.sostener();
        mesa4.sostener();
        mesa5.sostener();

        //--------------------------

        // 5 instancias
        Mouse mouse1 = new Mouse("Plástico", "Ergonómico", "Negro");
        Mouse mouse2 = new Mouse("Metal y Plástico", "Recto", "Gris");
        Mouse mouse3 = new Mouse("Plástico", "Curvo", "Blanco");
        Mouse mouse4 = new Mouse("Plástico", "Ergonómico", "Azul");
        Mouse mouse5 = new Mouse("Metal", "Recto", "Negro");

        // Llamar al método usar() en cada objeto
        mouse1.usar();
        mouse2.usar();
        mouse3.usar();
        mouse4.usar();
        mouse5.usar();

        //--------------------------

        // 5 instancias
        Pared pared1 = new Pared("Ladrillo", "Rectangular", "Roja");
        Pared pared2 = new Pared("Concreto", "Rectangular", "Gris");
        Pared pared3 = new Pared("Madera", "Rectangular", "Marrón");
        Pared pared4 = new Pared("Vidrio", "Rectangular", "Transparente");
        Pared pared5 = new Pared("Adobe", "Rectangular", "Beige");

        // Llamar al método proteger() en cada objeto
        pared1.proteger();
        pared2.proteger();
        pared3.proteger();
        pared4.proteger();
        pared5.proteger();

        //--------------------------
        
        // 5 instancias
        Piso piso1 = new Piso("Cerámica", "Cuadrada", "Blanco");
        Piso piso2 = new Piso("Madera", "Rectangular", "Marrón");
        Piso piso3 = new Piso("Vinilo", "Rectangular", "Gris");
        Piso piso4 = new Piso("Concreto", "Cuadrada", "Gris Claro");
        Piso piso5 = new Piso("Mármol", "Rectangular", "Beige");

        // Llamar al método sostener() en cada objeto
        piso1.sostener();
        piso2.sostener();
        piso3.sostener();
        piso4.sostener();
        piso5.sostener();

        //--------------------------

        // 5 instancias
        Profesor profesor1 = new Profesor("Juan", "Matemáticas", 40);
        Profesor profesor2 = new Profesor("María", "Historia", 35);
        Profesor profesor3 = new Profesor("Luis", "Física", 50);
        Profesor profesor4 = new Profesor("Ana", "Biología", 38);
        Profesor profesor5 = new Profesor("Carlos", "Literatura", 45);

        // Llamar al método enseñar() en cada objeto
        profesor1.enseñar();
        profesor2.enseñar();
        profesor3.enseñar();
        profesor4.enseñar();
        profesor5.enseñar();

        //--------------------------

        //5 instancias
        Puerta puerta1 = new Puerta("Madera", "Rectangular", "Marrón");
        Puerta puerta2 = new Puerta("Metal", "Rectangular", "Gris");
        Puerta puerta3 = new Puerta("Vidrio", "Rectangular", "Transparente");
        Puerta puerta4 = new Puerta("Madera", "Ovalada", "Blanca");
        Puerta puerta5 = new Puerta("Metal", "Rectangular", "Negra");

        // Llamar a los métodos abrir() y cerrar() en cada objeto
        puerta1.abrir();   puerta1.cerrar();
        puerta2.abrir();   puerta2.cerrar();
        puerta3.abrir();   puerta3.cerrar();
        puerta4.abrir();   puerta4.cerrar();
        puerta5.abrir();   puerta5.cerrar();

        //--------------------------

        // 5 instancias 
        Recogedor recogedor1 = new Recogedor("Plástico", "Rectangular", "Rojo");
        Recogedor recogedor2 = new Recogedor("Metal", "Cuadrado", "Gris");
        Recogedor recogedor3 = new Recogedor("Plástico", "Rectangular", "Azul");
        Recogedor recogedor4 = new Recogedor("Madera", "Rectangular", "Marrón");
        Recogedor recogedor5 = new Recogedor("Plástico", "Cuadrado", "Verde");

        // Llamar al método recoger() en cada objeto
        recogedor1.recoger();
        recogedor2.recoger();
        recogedor3.recoger();
        recogedor4.recoger();
        recogedor5.recoger();

        //--------------------------

        // 5 instancias 
        Regla regla1 = new Regla("Plástico", "Rectangular", "Transparente");
        Regla regla2 = new Regla("Madera", "Rectangular", "Marrón");
        Regla regla3 = new Regla("Metal", "Rectangular", "Plateado");
        Regla regla4 = new Regla("Plástico", "Rectangular", "Azul");
        Regla regla5 = new Regla("Madera", "Rectangular", "Negra");

        // Llamar al método medir() en cada objeto
        regla1.medir();
        regla2.medir();
        regla3.medir();
        regla4.medir();
        regla5.medir();

        //--------------------------

        // 5 instancias
        Silla silla1 = new Silla("Madera", "Rectangular", "Marrón");
        Silla silla2 = new Silla("Plástico", "Ovalada", "Blanca");
        Silla silla3 = new Silla("Metal", "Rectangular", "Negra");
        Silla silla4 = new Silla("Madera", "Redonda", "Beige");
        Silla silla5 = new Silla("Plástico", "Rectangular", "Azul");

        // Llamar al método sostener() en cada objeto
        silla1.sostener();
        silla2.sostener();
        silla3.sostener();
        silla4.sostener();
        silla5.sostener();

        //--------------------------

        // 5 instancias
        Tablet tablet1 = new Tablet("Aluminio", "Rectangular", "Negra");
        Tablet tablet2 = new Tablet("Plástico", "Rectangular", "Blanca");
        Tablet tablet3 = new Tablet("Aluminio", "Rectangular", "Gris");
        Tablet tablet4 = new Tablet("Plástico", "Rectangular", "Azul");
        Tablet tablet5 = new Tablet("Aluminio", "Rectangular", "Dorada");

        // Llamar al método investigar() en cada objeto
        tablet1.investigar();
        tablet2.investigar();
        tablet3.investigar();
        tablet4.investigar();
        tablet5.investigar(); 

        //--------------------------

        // 5 intancias
        Techo techo1 = new Techo("Teja", "Inclinado", "Rojo");
        Techo techo2 = new Techo("Concreto", "Plano", "Gris");
        Techo techo3 = new Techo("Madera", "Inclinado", "Marrón");
        Techo techo4 = new Techo("Metal", "Plano", "Plateado");
        Techo techo5 = new Techo("Teja", "Inclinado", "Naranja");

        // Llamar al método cubrir() en cada objeto
        techo1.cubrir();
        techo2.cubrir();
        techo3.cubrir();
        techo4.cubrir();
        techo5.cubrir();

        //--------------------------
        
        // 5 instancias 
        Teclado teclado1 = new Teclado("TK001", "Negro", "Logitech");
        Teclado teclado2 = new Teclado("TK002", "Blanco", "HP");
        Teclado teclado3 = new Teclado("TK003", "Gris", "Dell");
        Teclado teclado4 = new Teclado("TK004", "Negro", "Lenovo");
        Teclado teclado5 = new Teclado("TK005", "Blanco", "Asus");

        // Llamar al método escribir() en cada objeto
        teclado1.escribir();
        teclado2.escribir();
        teclado3.escribir();
        teclado4.escribir();
        teclado5.escribir();

        //--------------------------

        Ventana ventana1 = new Ventana("Madera", "Rectangular", "Blanca");
        Ventana ventana2 = new Ventana("Aluminio", "Rectangular", "Plateada");
        Ventana ventana3 = new Ventana("PVC", "Cuadrada", "Gris");
        Ventana ventana4 = new Ventana("Madera", "Ovalada", "Marrón");
        Ventana ventana5 = new Ventana("Aluminio", "Rectangular", "Negra");

        // Llamar a los métodos abrir() y cerrar() en cada objeto
        ventana1.abrir();
        ventana1.cerrar();
        ventana2.abrir();
        ventana2.cerrar();
        ventana3.abrir();
        ventana3.cerrar();
        ventana4.abrir();
        ventana4.cerrar();
        ventana5.abrir();
        ventana5.cerrar();











        






        






        









    }
}

    
