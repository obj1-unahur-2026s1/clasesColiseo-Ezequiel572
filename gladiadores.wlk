import equipamiento.*


class Gladiador {
    var vida = 100

    method recibirDanio(cantidad) {
        vida -= cantidad.max(0)
    }

    method estaVivo() {
        vida > 0
    }

    method atacar(unGladiador) {
    }

    method defensa() {
    }

    method poderAtaque() {
    }

    method curar() {
    vida = 100
    }
}

class Mirmillon inherits Gladiador {

    var property fuerza
    var arma
    var armadura

    method destreza() = 15

    method cambiarArma(nuevaArma) {
        arma = nuevaArma
    }

    method cambiarArmadura(nuevaArmadura) {
        armadura = nuevaArmadura
    }

    override method poderAtaque() {
        return fuerza + arma.poderAtaque()
    }

    override method defensa() {
        self.destreza() + armadura.armaduraQueDaA(self)
    }

    override method atacar(enemigo) {
        enemigo.recibirDanio(
            self.poderAtaque() - enemigo.defensa()
        )
    }
}

    class Dimachaerus inherits Gladiador {
    const fuerza = 10
    var property destreza
    const armas = []
    
    override method poderAtaque() {
        return fuerza + armas.sum({ a => a.poderAtaque() })
    }

    override method atacar(enemigo) {
        enemigo.recibirDanio(
            self.poderAtaque() - enemigo.defensa()
        )
        destreza = destreza + 1
    }

    override method defensa() {
        destreza / 2
    }
}