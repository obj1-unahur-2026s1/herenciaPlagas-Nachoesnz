class Elementos{
  method esBueno()
}

class Hogar inherits Elementos{
    var property nivelMugre = 0
    var property nivelConfort = 0

    override method esBueno() {
        return nivelMugre <= (nivelConfort / 2)
    }
}


class Huerta inherits Elementos{
  var capacidadProduccionPorMes
  method nivelEficienteDeProduccion()
  method capacidadProduccionPorMes(){
    return capacidadProduccionPorMes
  }
  method cambiarcapacidadProduccionPorMes(cantNueva){
    capacidadProduccionPorMes = cantNueva
  }

  override method esBueno(){
    return self.capacidadProduccionPorMes() > self.nivelEficienteDeProduccion()
  }
}

class Mascota inherits Elementos{
  var nivelSalud
  method nivelSalud(){
    return nivelSalud
  }
  method cambiarNivelSalud(cantNueva){
    nivelSalud = cantNueva
  }
  override method esBueno(){
    return self.nivelSalud() > 250
  }
}

class Barrios{
const elementosDelBarrio = []

    method agregarElemento(elemento) { elementosDelBarrio.add(elemento) }
    method removerElemento(elemento) { elementosDelBarrio.remove(elemento) }

    // Retorna la cantidad de elementos buenos
    method cantidadElementosBuenos() {
        return elementosDelBarrio.count({ elemento => elemento.esBueno() })
    }

    // Condición: tiene más elementos buenos que no-buenos
    // Esto equivale matemáticamente a decir que los buenos son más que la mitad del total
    method esCopado() {
        return self.cantidadElementosBuenos() > (elementosDelBarrio.size() / 2)
    }
}