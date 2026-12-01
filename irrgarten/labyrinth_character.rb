#encoding:utf-8

module Irrgarten
    #Clase abstracta que generaliza Player y Monster
    class LabyrinthCharacter
        INVALID_POS = -1   #Posición que indica que no está en ninguna casilla

        #Consultores públicos
        attr_reader :row, :col

        #Constructor
        def initialize(name, intelligence, strength, health)
            @name = name
            @intelligence = intelligence
            @strength = strength
            @health = health
            @row = INVALID_POS
            @col = INVALID_POS
        end

        #Clase abstracta: no se pueden crear instancias de LabyrinthCharacter
        private_class_method :new

        #Indica si el personaje está muerto
        def dead
            @health <= 0
        end

        #Modificador de la posición en una sola llamada
        def set_pos(row, col)
            @row = row
            @col = col
        end

        def to_s
            "#{@name}, I:#{@intelligence}, S:#{@strength}, H:#{@health}, (#{@row},#{@col})"
        end

        #Métodos abstractos
        def attack
            raise NotImplementedError, "#{self.class} debe implementar attack"
        end

        def defend(attack)
            raise NotImplementedError, "#{self.class} debe implementar defend"
        end

        protected

        #Consultores y modificador para las subclases
        attr_reader :name, :intelligence, :strength, :health
        attr_writer :health

        #"Constructor copia": en Ruby no hay sobrecarga, así que se copia
        #el estado de other en el objeto que ejecuta el método
        def copy(other)
            @name = other.name
            @intelligence = other.intelligence
            @strength = other.strength
            @health = other.health
            @row = other.row
            @col = other.col
        end

        #Pierde una unidad de salud
        def got_wounded
            @health -= 1
        end
    end
end
