# encoding: UTF-8
# @author Alvaro Perez Sanchez
# @author Adrian Hernando Leal 


require_relative 'Dice'
require_relative 'Weapon'
require_relative 'Shield'
require_relative 'LabyrinthCharacter'

module Irrgarten
  class Player < LabyrinthCharacter
    #health solo se utilizan para el test de reanimar
    attr_reader :number   

    MAX_WEAPONS = 2                 # maximo numero de armas por jugador
    MAX_SHIELDS = 3                 # maximo numero de escudos por jugador
    INITIAL_HEALTH = 10             # salud inicial del jugador
    HITS2LOSE = 3                   # golpes consecutivos para retirarse del combate

    def initialize(number, intelligence, strength)
      super("Player ##{number}", intelligence, strength, INITIAL_HEALTH.to_f)

      @number = number
      @consecutive_hits = 0
      @weapons = []
      @shields = []
    end

    def copy(other)
      super(other)

      @number = other.number
      @consecutive_hits = other.consecutive_hits
      @weapons = other.weapons.dup # los dup sirven para crear una copia del objeto con el mismo contenido, pero independiente del original
      @shields = other-shields.dup
    end

  def resurrect
    @weapons.clear                  # vaciamos las armas
    @shields.clear                  #    "     los escudos
    self.health = INITIAL_HEALTH.to_f # debemos poner el self para poder llamar al modificador heredado
    reset_hits
  end

  def move(direction, valid_moves)                # recibe una direccion y una lista con los movimientos validos
    size = valid_moves.size                       # comprobamos cuantos movimientos validos hay
    contained = valid_moves.include?(direction)   # comprobamos si la direccion pedida es valida

    if size > 0 && !contained                     # si hay posiciones validas pero no esta la pasada
      valid_moves.first                           # devolvemos la primera direccion valida
    else                                          # si la direccion es valida o no hay movimientos posibles
      direction                                   # devolvemos la direccion pedida, si no es valida se encargara put_player_2d de no mover al jugador
    end
  end
  
  def attack
    @strength + sum_weapons                       # suma de fuerza base mas lo que aporta cada arma
  end

  def defend(received_attack)
    manage_hit(received_attack)                   # delega en manage_hit
  end

  def receive_reward
    w_reward = Dice.weapons_reward                # preguntamos al dado cuantas armas o escudos le tocan
    s_reward = Dice.shields_reward

    w_reward.times do                             # para cada numero de armas 
      wnew = new_weapon                           # se crea el arma
      receive_weapon(wnew)                        # el jugador recibe el arma
    end

    s_reward.times do                             # igual con los escudos
      snew = new_shield
      receive_shield(snew)
    end

    self.health = health + Dice.health_reward     # usamos el selth para llamar al modificador heredado
  end  

  def to_s
      "Jugador {" + super +
      "\nNumero = #{@number}" +
      "\nHits Consecutivos = #{@consecutive_hits}" +
      "\nArmas = #{@weapons.join(' ')}" +
      "\nEscudos = #{@shields.join(' ')}" +
      "\n}\n"
    end

    protected

    attr_reader :consecutive_hits, :weapons, :shields # son usados por copy y los necesita tb FuzzyPlayer

    def sum_weapons
      sum_total = 0.0
      @weapons.each do |weapon|               # recorremos el array de armas 
        if !weapon.nil?                       # si hay arma
          sum_total += weapon.attack          # acumulamos el ataque
        end
      end
      sum_total
    end

    def sum_shields
      sum_total = 0.0
      @shields.each do |shield|
        if !shield.nil?
          sum_total += shield.protect 
        end
      end
      sum_total
    end

    # sumamos la inteligencia con los escudos
    def defensive_energy
      intelligence + sum_shields
    end

    private
    
    def receive_weapon(w)
      # eliminamos las armas que se tengan q descartar
      @weapons.delete_if { |wi| wi.discard }

      # si caben armas añadimos el arma
      if @weapons.size < MAX_WEAPONS
        @weapons << w
      end
    end   
    
    def receive_shield(s)
      # delete_if equivale al iterator.remove
      @shields.delete_if { |si| si.discard }

      if @shields.size < MAX_SHIELDS
        @shields << s 
      end
    end

    # creamos armas y escudos con estadisticas aleatorias del dado
    def new_weapon
      Weapon.new(Dice.weapon_power, Dice.uses_left)
    end

    def new_shield
      Shield.new(Dice.shield_power, Dice.uses_left)
    end

    def manage_hit(received_attack)
      defense = defensive_energy        # obtenemos la fuerza de la defensa

      if defense < received_attack                # si no es suficiente la defensa
        got_wounded                               # bajamos uno de vida al personaje
        inc_consecutive_hits                      # incrementamos el numero de hits consecutivos
      else                                        # si defiende el ataque
        reset_hits                                # reiniciamos el numero de hits consecutivos
      end

      if @consecutive_hits == HITS2LOSE || dead   # si los hits consecutivos llegan al maximo o muere
        reset_hits                                # reiniciamos la racha
        lose = true                               # el jugador muere
      else                                        # si no se llega a los hits ni muere
        lose = false                              # el jugador no muere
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
  
