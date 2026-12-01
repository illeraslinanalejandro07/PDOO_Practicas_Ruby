#encoding:utf-8

require_relative 'dice'
require_relative 'labyrinth_character'

module Irrgarten
    class Monster < LabyrinthCharacter
        INITIAL_HEALTH = 5

        public_class_method :new

        #Constructor
        def initialize(name, intelligence, strength)
            super(name, intelligence, strength, INITIAL_HEALTH)
        end

        #Intensidad del ataque según su fuerza
        def attack
            Dice.intensity(strength)
        end

        def defend(received_attack)
            is_dead = dead

            unless is_dead
                defensive_energy = Dice.intensity(intelligence)

                if defensive_energy < received_attack
                    got_wounded
                end

                is_dead = dead
            end

            is_dead
        end

        def to_s
            "M[#{super}]"
        end
    end
end
