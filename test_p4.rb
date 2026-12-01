#encoding:utf-8

require_relative 'irrgarten/directions'
require_relative 'irrgarten/dice'
require_relative 'irrgarten/weapon'
require_relative 'irrgarten/shield'
require_relative 'irrgarten/monster'
require_relative 'irrgarten/player'
require_relative 'irrgarten/fuzzy_player'
require_relative 'irrgarten/game'

module Irrgarten
  class TestP4
    def self.main
      # ============ CLASES ABSTRACTAS ============
      puts "===== CLASES ABSTRACTAS ====="
      [CombatElement, LabyrinthCharacter].each do |c|
        begin
          c.new(1.0, 1)
          puts "ERROR: se ha podido instanciar #{c}"
        rescue NoMethodError
          puts "#{c} no se puede instanciar (correcto)"
        end
      end

      # ============ COMBAT ELEMENT ============
      puts "\n===== WEAPON / SHIELD ====="
      w = Weapon.new(2.0, 1)
      s = Shield.new(1.5, 1)
      puts "#{w} #{s}"
      puts "w.attack: #{w.attack} (2.0), otra vez: #{w.attack} (0.0)"
      puts "s.protect: #{s.protect} (1.5), otra vez: #{s.protect} (0.0)"
      puts "#{w} #{s}"
      puts "Weapon es un CombatElement: #{w.is_a?(CombatElement)}"

      # ============ DICE.next_step ============
      puts "\n===== DICE.next_step ====="
      valid = [Directions::UP, Directions::LEFT]
      n = 10_000
      [0.0, 5.0, 10.0].each do |intel|
        hits = n.times.count { Dice.next_step(Directions::DOWN, valid, intel) == Directions::DOWN }
        puts "inteligencia #{intel}: preferente #{(100.0 * hits / n).round(1)}% (esperado ~#{(intel * 10).round}%)"
      end

      # ============ LABYRINTH CHARACTER ============
      puts "\n===== MONSTER / PLAYER ====="
      m = Monster.new("Goblin", 3.0, 4.0)
      p = Player.new(0, 5.0, 6.0)
      p.set_pos(2, 3)
      puts m
      puts p
      puts "Player es un LabyrinthCharacter: #{p.is_a?(LabyrinthCharacter)}"

      # ============ FUZZY PLAYER ============
      puts "\n===== FUZZY PLAYER ====="
      p.receive_reward
      f = FuzzyPlayer.new(p)
      puts "Original: #{p}"
      puts "Fuzzy:    #{f}"
      puts "Mismo número y posición: #{f.number == p.number && f.row == p.row && f.col == p.col}"
      puts "attack de fuzzy: #{f.attack.round(2)}"
      puts "move de fuzzy: #{f.move(Directions::DOWN, valid)}"

      # ============ RESURRECCIÓN EN GAME ============
      puts "\n===== RESURRECCIÓN EN GAME ====="
      g = Game.new(2)
      old = g.instance_variable_get(:@current_player)
      old.send(:health=, 0)                  # lo matamos para forzar la resurrección
      g.send(:convert_to_fuzzy)              # lo que hace manage_resurrection al resucitar
      new_p = g.instance_variable_get(:@current_player)
      players = g.instance_variable_get(:@players)
      lab = g.instance_variable_get(:@labyrinth).instance_variable_get(:@players)
      puts "current_player es FuzzyPlayer: #{new_p.is_a?(FuzzyPlayer)}"
      puts "sustituido en @players: #{players.include?(new_p) && !players.include?(old)}"
      puts "sustituido en el laberinto: #{lab[new_p.row][new_p.col].equal?(new_p)}"
    end
  end
end

Irrgarten::TestP4.main
