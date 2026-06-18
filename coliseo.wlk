import gladiadores.*


class Coliseo {
    method combatir(participante1, participante2) {
        participante1.combatir(participante2)
    }

    method curar(participante) {
        participante.curar()
    }
}

class Grupo {
    var nombre
    var gladiadores = []
    var cantidadDePeleas = 0
    
    method agregar(gladiador) {
        gladiadores.add(gladiador)
    }

    method quitar(gladiador) {
        gladiadores.remove(gladiador)
    }

    method campeon() {
        gladiadores.filter({g => g.estaVivo() }).max({g => g.poderAtaque() })
    }

    method curar() {
        gladiadores.forEach({g => g.curar()})
    }
}