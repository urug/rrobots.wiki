class KillerDuck
  include Robot

  def tick events
    if x > size
      if heading != 180
        turn(-1)
      end
      accelerate 1
      return
    end
    if y < battlefield_height - size
      if heading != 270
        turn(1)
      end
      accelerate 1
      return
    end

    @direction ||= 1

    if gun_heading > 90 && gun_heading <= 100
      my_turn_degrees = -2
      @direction = -1
    elsif gun_heading > 225
      my_turn_degrees = 2
      @direction = 1
    else
      my_turn_degrees = 2 * @direction
    end

    turn_gun my_turn_degrees
    if gun_heading > 0 && gun_heading < 90
      say "BANG!"
      fire(3)
    end
  end
end
