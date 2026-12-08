# encoding: UTF-8
# @author Alvaro Perez Sanchez 
# @author Adrian Hernando Leal

module Irrgarten

    # clase abstracta que sirve para generalizar a Player y Monster
    class LabyrinthCharacter
       NO_POS = -1
       
       # los dejamos en publico ya que Labyrinth y Game los usan
       attr_reader :row, :col

       def initialize(name, intelligence, strength, health)
            @name = name
            @intelligence = intelligence
            @strength = strength
            @health = health
            @row = NO_POS
            @col = NO_POS
       end

        # constructor copia
       def copy(other)
            @name = other.name
            @intelligence = other.intelligence
            @strength = other.strength
            @health = other.health
            @row = other.row
            @col = other.col
       end

       def dead
            @health <= 0.0
       end

       def set_pos
            @row = row
            @col = col
       end

       def to_s
            "\nNombre = #{@name}" +
            "\nInteligencia = #{@intelligence}" +
             "\nFuerza = #{@strength}" +
             "\nVida = #{@health}" +
             "\nFila = #{@row}" +
            "\nColumna = #{@col}"
       end

       # metodos abstractos: son implementados por Player y Monster
       def attack
            raise NotImplementedError, "attack debe implementarse en la subclase"
       end

       def defend(attack)
            raise NotImplementedError, "defend debe implemntarse en la subclase"
       end

       protected

       attr_reader :name, :intelligence, :strength, :health
       attr_writer :health

       def got_wounded
            @health -= 1
       end
    end
end