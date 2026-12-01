#encoding:utf-8

require_relative 'dice'
require_relative 'player'

module Irrgarten
    #Jugador que se mueve, ataca y defiende usando el azar.
    #Solo se crea a partir de otro jugador (al resucitar).
    class FuzzyPlayer < Player
        #Constructor: delega en los métodos de copia de Player y LabyrinthCharacter
        def initialize(other)
            copy(other)
        end

        #Calcula la dirección como Player y luego deja decidir al dado
        def move(direction, valid_moves)
            preferred = super(direction, valid_moves)
            Dice.next_step(preferred, valid_moves, intelligence)
        end

        #Armas + intensidad aleatoria sobre la fuerza
        def attack
            sum_weapons + Dice.intensity(strength)
        end

        def to_s
            "Fuzzy" + super
        end

        protected

        #Escudos + intensidad aleatoria sobre la inteligencia
        def defensive_energy
            sum_shields + Dice.intensity(intelligence)
        end
    end
end
