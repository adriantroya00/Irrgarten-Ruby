# encoding: UTF-8
# @author Alvaro Perez Sanchez
# @author Adrian Hernando Leal

module Irrgarten
    require_relative 'Dice'
    require_relative 'Player'

    class FuzzyPlayer < Player
        def initialize(other)
            super(other.number, 0.0, 0.0) # valores provisionales, copy los va sobreescribiendo
            copy(other)
        end

        def move(direction, valid_moves)
            Dice.next_step(super, valid_moves, intelligence) # Player move calcula direccion y el dice.next_step decide al azar
        end

        def attack
            sum_weapons + Dice.intensity(strength)
        end

        def to_s
            "Fuzzy " + super
        end

        protected

        def defensive_energy
            sum_shields + Dice.intensity(intelligence)
        end
    end
end

