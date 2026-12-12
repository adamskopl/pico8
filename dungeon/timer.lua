TIMER = {}

function TIMER.new(tick)
  return {
    time = time(),
    tick = tick,
  }
end

function TIMER.check(timer)
  if time() - timer.time >= timer.tick then
    timer.time = time()
    return true
  end
  return false
end
