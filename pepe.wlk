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

  var sueldoNetoActual = 16000

	method sueldoNeto(){
        return sueldoNetoActual
  }

  method activarAumentoPorMuchasVentas() {
     sueldoNetoActual = sueldoNetoActual * 1.25
  } 

  method desactivarAumentoPorMuchasVentas() {
     sueldoNetoActual = sueldoNetoActual * 0.75
  }
}


object medioTiempo {

  var sueldoNetoActual = 0 

  method sueldoNeto(){
    return sueldoNetoActual
  } 

  method categoriaBase(categoria) {
    sueldoNetoActual = (categoria.sueldoNeto()) / 2
  }
  
}


object pepe {

    var categoria = medioTiempo
    var bonoResultado = bonoPorcentaje
    var bonoPresentismo = bonoDemagógico
    var diasAusentes = 1

    method sueldo(){
        return categoria.sueldoNeto() + bonoResultado.calcularBono(categoria.sueldoNeto()) + bonoPresentismo.calcularBono(diasAusentes)
    }

    method aumentarDiasAusentes(cantidad) {
        diasAusentes += cantidad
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
}


object moria {
    var categoria = cadete
    var bonoResultado = bonoPorcentaje
    var diasAusentes = 1

  method sueldo() {
    return (categoria.sueldoNeto() * 1.3) + bonoResultado.calcularBono(categoria.sueldoNeto() * 1.3)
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


  method sueldoNeto() {
    return 28000
  }  


}

object Ernesto {

  var compañero = pepe
  var bonoPresentismo = bonoAjuste

  method sueldo() {
    return compañero.sueldoNeto() + bonoPresentismo.calcularBono(0)
  }
}


object bonoPorcentaje {
  method calcularBono(sueldo) {
    return sueldo * 0.10
  }
}

object bonoMontoFijo {
  method calcularBono(sueldo) {
    return 800
  }
}

object bonoNormal {
  method calcularBono(diasAusentes) {
    if (diasAusentes == 0){
        return 2000
    }else if (diasAusentes == 1){
        return 1000
    }else{
        return 0
    }
  }
}

object bonoNulo {
  method calcularBono(sueldo) {
    return sueldo * 0
  }
}

object bonoAjuste {
  method calcularBono(diasAusentes) {
    if (diasAusentes == 0){
      return 100
    }else{
      return 0
    }
  }
}

object bonoDemagógico {
  method calcularBono(neto) {
    if (neto < 18000){
      return 500
    }else{
      return 300
    }
    
  }
  
}


/*
Al igual que el bono por resultados, Pepe posee un bono por presentismo que puede variar mes a mes. 
Existen varias formas de calcularlo:</br>

*/