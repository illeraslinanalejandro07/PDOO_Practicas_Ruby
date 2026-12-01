#encoding:utf-8

require_relative 'dice'
require_relative 'weapon'
require_relative 'shield'
require_relative 'labyrinth_character'

module Irrgarten
    class Player < LabyrinthCharacter
        #Constantes de clase
        MAX_WEAPONS = 2
        MAX_SHIELDS = 3
        INITIAL_HEALTH = 10
        HITS2LOSE = 3

        public_class_method :new

        #Consultores
        attr_reader :number

        #Constructor
        def initialize(number, intelligence, strength)
            super("Player ##{number}", intelligence, strength, INITIAL_HEALTH)
            @number = number
            @consecutive_hits = 0
            @weapons = []
            @shields = []
        end

        #Tareas de la resurrección
        def resurrect
            @weapons = []
            @shields = []
            self.health = INITIAL_HEALTH
            @consecutive_hits = 0
        end

        def move(direction, valid_moves)
            size = valid_moves.size
            contained = valid_moves.include?(direction)

            if size > 0 && !contained
                first_element = valid_moves[0]
                return first_element
            else
                return direction
            end
        end

        #Fuerza más lo que aportan las armas
        def attack
            strength + sum_weapons
        end

        #Delega en manage_hit
        def defend(received_attack)
            manage_hit(received_attack)
        end

        def receive_reward
            w_reward = Dice.weapons_reward
            s_reward = Dice.shields_reward

            w_reward.times do
                wnew = new_weapon
                receive_weapon(wnew)
            end

            s_reward.times do
                snew = new_shield
                receive_shield(snew)
            end

            extra_health = Dice.health_reward
            self.health = health + extra_health
        end

        def to_s
            "P[#{super}, hits:#{@consecutive_hits}, " +
            "W:[#{@weapons.join(', ')}], S:[#{@shields.join(', ')}]]"
        end

        protected

        #Consultores para poder copiar otro jugador
        attr_reader :consecutive_hits, :weapons, :shields

        #"Constructor copia" de Player: copia la parte de LabyrinthCharacter
        #y después la parte propia de Player
        def copy(other)
            super(other)
            @number = other.number
            @consecutive_hits = other.consecutive_hits
            @weapons = other.weapons.dup
            @shields = other.shields.dup
        end

        #Suma de los ataques de todas sus armas
        def sum_weapons
            @weapons.sum(0.0) { |w| w.attack }
        end

        #Suma de las protecciones de todos sus escudos
        def sum_shields
            @shields.sum(0.0) { |s| s.protect }
        end

        #Inteligencia más lo que aportan los escudos
        def defensive_energy
            intelligence + sum_shields
        end

        private

        def receive_weapon(w)
            @weapons.delete_if { |wi| wi.discard }

            if @weapons.size < MAX_WEAPONS
                @weapons << w
            end
        end

        def receive_shield(s)
            @shields.delete_if { |si| si.discard }

            if @shields.size < MAX_SHIELDS
                @shields << s
            end
        end

        #Nueva arma con parámetros del dado
        def new_weapon
            Weapon.new(Dice.weapon_power, Dice.uses_left)
        end

        #Nuevo escudo con parámetros del dado
        def new_shield
            Shield.new(Dice.shield_power, Dice.uses_left)
        end

        def manage_hit(received_attack)
            defense = defensive_energy   #ligadura dinámica: en FuzzyPlayer se usa su versión

            if defense < received_attack
                got_wounded
                inc_consecutive_hits
            else
                reset_hits
            end

            lose = false
            if @consecutive_hits == HITS2LOSE || dead
                reset_hits
                lose = true
            end

            lose
        end

        def reset_hits
            @consecutive_hits = 0
        end

        def inc_consecutive_hits
            @consecutive_hits += 1
        end
    end
end
