#encoding:utf-8

require_relative 'combat_element'

module Irrgarten
    class Weapon < CombatElement
        #Las subclases sí se pueden instanciar
        public_class_method :new

        #Constructor de clase con parametros
        def initialize(power, uses)
            super(power, uses)
        end

        #Metodo atacar (delega en produce_effect)
        def attack
            produce_effect
        end

        #Metodo toString
        def to_s
            "W" + super
        end
    end
end
