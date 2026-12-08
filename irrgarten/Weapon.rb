# encoding: UTF-8
# @author Alvaro Perez Sanchez
# @author Adrián Hernando Leal
module Irrgarten
    
    # Tipos de armas existentes en el juego
    require_relative 'CombatElement'

    class Weapon < CombatElement
        def initialize(power, uses)
            super(power, uses)
        end

        def attack
            produce_effect
        end

        def to_s
            "W" + super
        end
    end
end
