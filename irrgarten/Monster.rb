module Irrgarten
  # @author Alvaro Perez Sanchez 
  # @author Adrián Hernando Leal

  require_relative 'Dice'
  require_relative 'LabyrinthCharacter'

  class Monster < LabyrinthCharacter
    INITIAL_HEALTH = 5                              # salud inicial del monstruo                                    

    def initialize(name, intelligence, strength)
      super(name, intelligence, strength, INITIAL_HEALTH.to_f) # se pone to_f para q sea float
    end

    def attack                                      # el dado elige la intensidad con la que ataca el monstruo
      Dice.intensity(@strength)
    end

    def defend(received_attack)
      is_dead = dead()                                    # comprobamos si el monstruo esta muerto
      
      if !is_dead                                         # si sigue vivo
        defensive_energy = Dice.intensity(@intelligence)  # calculamos su energia defensiva entre [0, inteligencia)

        if defensive_energy < received_attack             # si no defiende el ataque
          got_wounded()                                   # recibe daño
          is_dead = dead()                                # comprobamos si esta muerto
        end
      end                                                 # si esta muerto
        is_dead                                           # devolvemos true si esta muerto o muere a consecuencia del ataque
    end

    def to_s
      "Monstruo {" + super + "\n}\n"
    end
  end
end