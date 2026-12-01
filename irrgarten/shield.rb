#encoding:utf-8

require_relative 'combat_element'

module Irrgarten
    class Shield < CombatElement
        #Las subclases sí se pueden instanciar
        public_class_method :new

        #Constructor con parametros
        def initialize(protection, uses)
            super(protection, uses)
        end

        #Metodo protect (delega en produce_effect)
        def protect
            produce_effect
        end

        #Metodo toString
        def to_s
            "S" + super
        end
    end
end
