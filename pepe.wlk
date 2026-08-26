object cadete {
	method sueldoNeto(){
        return 20000
  } 
}

object gerente {
	method sueldoNeto(){
        return 15000
    } 
}

object vendedor {

  var tieneAumento = false

	method sueldoNeto(){
    if (tieneAumento){
      return 16000 * 1.25
    }else{
      return 16000
    }
  }

  method activarAumentoPorMuchasVentas() {
    tieneAumento = true
  } 

  method desactivarAumentoPorMuchasVentas() {
     tieneAumento = false
  }
}


object medioTiempo {

  var categoriaBase = cadete

  method sueldoNeto(){
    return categoriaBase.sueldoNeto() / 2
  } 
  
}


object pepe {

    var categoria = cadete
    var bonoResultado = bonoMontoFijo
    var bonoPresentismo = bonoNormal
    var diasAusentes = 1

    method sueldo(){
        return categoria.sueldoNeto() + bonoResultado.calcularBono(self) + bonoPresentismo.calcularBono(self)
    }

    method aumentarDiasAusentes(cantidad) {
        diasAusentes += cantidad
    }


    method cambiarCategoria(nuevaCategoria) {
       categoria = nuevaCategoria
    }

    method cambiarBonoResultadoPor(nuevoBono) {
        bonoResultado = nuevoBono
    }

    
    method cambiarBonoPresentismoPor(nuevoBono) {
        bonoPresentismo = nuevoBono
    }

    method sueldoNeto() {
      return categoria.sueldoNeto()
    }

    method diasAusentes() {
      return diasAusentes
    }
}


object moria {
  var categoria = cadete
  var bonoResultado = bonoPorcentaje

  method sueldo() {
    return (categoria.sueldoNeto() * 1.3) + bonoResultado.calcularBono(self)
  }

  method cambiarCategoria(nuevaCategoria) {
    categoria = nuevaCategoria
  }

  method cambiarBonoResultadoPor(nuevoBono) {
    bonoResultado = nuevoBono
  }

  method sueldoNeto() {
    return categoria.sueldoNeto() * 1.3
  }


}

object roque {
  var bonoResultado = bonoMontoFijo
  
  method sueldo() {
    return 28000 + bonoResultado.calcularBono(28000) + 9000
  }

  method cambiarBonoResultadoPor(nuevoBono) {
    bonoResultado = nuevoBono
  }


  method sueldoNeto() {
    return 28000
  }  


}

object ernesto {

  var compañero = pepe
  var bonoPresentismo = bonoAjuste
  

  method sueldo() {
    return compañero.sueldoNeto() + bonoPresentismo.calcularBono(self)
  }

  method cambiarBonoPresentismoPor(nuevoBono) {
    bonoPresentismo = nuevoBono
  }

  method cambiarCompañero(nuevoCompañero) {
    compañero = nuevoCompañero
  }

  method diasAusentes() {
    return 0
  }
}


object bonoPorcentaje {
  method calcularBono(empleado) {
    return empleado.sueldoNeto() * 0.10
  }
}

object bonoMontoFijo {
  method calcularBono(empleado) {
    return 800
  }
}

object bonoNormal {
  method calcularBono(empleado) {
    if (empleado.diasAusentes() == 0){
        return 2000
    }else if (empleado.diasAusentes() == 1){
        return 1000
    }else{
        return 0
    }
  }
}

object bonoNulo {
  method calcularBono(empleado) {
    return empleado.sueldoNeto() * 0
  }
}

object bonoAjuste {
  method calcularBono(empleado) {
    if (empleado.diasAusentes() == 0){
      return 100
    }else{
      return 0
    }
  }
}

object bonoDemagógico {
  method calcularBono(empleado) {
    if (empleado.sueldoNeto() < 18000){
      return 500
    }else{
      return 300
    }
    
  }
  
}


/*

1) el **tipo** de los objetos polimórficos
Los tipos de objetos polimorficos son:
Bono Categoria Persona

2) los mensajes que componen ese tipo
los mensajes que componen los tipos son
Bono
 -calcularBono
Categoria
 -sueldoNeto
Persona
 -sueldo
 -sueldoNeto

3) Los emisores de los mensajes polimórficos son:
Persona (roque,moria,ernesto,pepe)
 Este seria un ejemplo de como los objetos tipo Persona son emisores:

 method sueldo() {
    return (categoria.sueldoNeto() * 1.3) + bonoResultado.calcularBono(self)
  }

Bono
  Este seria un ejemplo como algunos objetos de tipo bono son emisores

  method calcularBono(empleado) {
    return empleado.sueldoNeto() * 0.10
  }

4) Hecho, se encuentra en img/DiagramaEstatico.jpeg

5) Un mensaje que seria una orden
         (Del objeto pepe)
  method aumentarDiasAusentes(cantidad) {
    diasAusentes += cantidad
  }
Un mensaje que seria una consulta seria
    (De los objetos tipo Persona)

  method sueldo(){
    return categoria.sueldoNeto() + bonoResultado.calcularBono(self) + bonoPresentismo.calcularBono(self)
  }


*/