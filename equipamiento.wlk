import gladiadores.*

class Arma {
    method poderAtaque() {
    }
}

class ArmasDeFilo inherits Arma { 
  var property filo //nro entre 0 y 1
  var property longitud  //en cm  

  override method poderAtaque() {
    return filo * longitud
  }
}

class ArmasContundentes inherits Arma {
  var property pesoArma  

  override method poderAtaque() {
    return pesoArma
  } 
}

object casco {
  method armaduraQueDaA(gladiador) {
    return 10
  } 
}

object escudo {
  method armaduraQueDaA(gladiador) {
    return 5 + gladiador.destreza() * 1.10
  }
}