# encoding: UTF-8
# @author Alvaro Perez Sanchez 
# @author Adrian Hernando Leal

module Irrgarten
    require_relative 'Dice'

    # clase abstracta que sirve para generalizar Weapon y Shield
    class CombatElement
        def initialize(effect, uses)
            @effect = effect
            @uses = uses
        end

        def discard
            Dice.discard_element(@uses)
        end

        def to_s
           "[#{@effect}, #{@uses}]"
        end
        
        protected

        # si nos quedan usos, se gasta uno y se devuelve el efecto; si no, devuelve 0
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