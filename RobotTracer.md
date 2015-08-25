require_relative '../lib/rrobots'


class Tracer
  include Robot

  def tick events
    @go_counter ||= 0

    if @go_counter > 0
      @go_counter -= 1
      accelerate(1) if stopped?
    else
      stop unless stopped?
    end

    if x < battlefield_width/2
      if pointing_right?
        go
      else
        turn_right
      end
    elsif x > battlefield_width/2
      if pointing_left?
        go
      else
        turn_left
      end
    else
      stop unless stopped?
      if y < battlefield_height/2
        if pointing_down?
          go
        else
          turn_down
        end
      elsif y > battlefield_height/2
        if pointing_up?
          go
        else
          turn_up
        end
      else
        # in the centre
      end
    end

    turn_gun(-1)
    unless events['robot_scanned'].empty?
      say "Gotcha"
      fire 3
    end
  end

  def stopped?
    speed == 0
  end

  def go(ticks=1)
    @go_counter = ticks
  end

  def pointing_right?
    heading == 0
  end

  def pointing_left?
    heading == 180
  end

  def pointing_up?
    heading == 90
  end

  def pointing_down?
    heading == 270
  end

  def turn_right
    new_heading = heading > 10 ? heading - 10 : heading
    turn(-new_heading)
  end

  def turn_left
    new_heading = if heading > 180
      turn(-1)
    else
      turn(1)
    end
  end

  def turn_up
    new_heading = if heading > 90
      turn(-1)
    else
      turn(1)
    end
  end

  def turn_down
    say heading
    new_heading = if heading < 180
      turn(-1)
    else
      if heading > 270
        turn(-1)
      else
        turn(1)
      end
    end
  end
end
