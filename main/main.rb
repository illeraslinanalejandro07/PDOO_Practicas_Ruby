#encoding:utf-8

require_relative '../control/controller'
require_relative '../ui/textUI'
require_relative '../irrgarten/game'

module Main
    class TestP3
        def self.main
            # Creo la vista, el juego y el controlador
            vista = UI::TextUI.new
            juego = Irrgarten::Game.new(2)
            controlador = Control::Controller.new(juego, vista)

            # e indico que comience la partida
            controlador.play
        end
    end
end

Main::TestP3.main
