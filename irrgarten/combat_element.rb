#encoding:utf-8

require_relative 'dice'

module Irrgarten
    #Clase abstracta que generaliza Weapon y Shield
    class CombatElement
        #Constructor
        def initialize(effect, uses)
            @effect = effect
            @uses = uses
        end

        #Clase abstracta: no se pueden crear instancias de CombatElement
        private_class_method :new

        #Decisión de descarte
        def discard
            Dice.discard_element(@uses)
        end

        def to_s
            "[#{@effect}, #{@uses}]"
        end

        protected

        #Produce el efecto si quedan usos (y gasta uno)
        def produce_effect
            if @uses > 0
                @uses -= 1
                @effect
            else
                0.0
            end
        end
    end
end
