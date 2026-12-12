PARTICLES = {
  TORCH = "TORCH",
}

particles_TORCH_HEIGHT = 4
particles_TORCH_CLAMP = 2

particle_emitters = nil

function PARTICLES.clear()
  particle_emitters = {}
end

function PARTICLES.add(pos)
  add(particle_emitters, {
    pos = pos,
    timer = TIMER.new(0.2),
    particles = {},
  })
end

function PARTICLES.update()
  for emitter in all(particle_emitters) do
    if TIMER.check(emitter.timer) then
      for p in all(emitter.particles) do
        p.pos = VEC.add(p.pos, VEC.new(particles_random_horizontal().x, -1))
        p.pos.x = mid(emitter.pos.x - particles_TORCH_CLAMP, p.pos.x, emitter.pos.x + particles_TORCH_CLAMP)
        local particle_height = abs(p.pos.y - emitter.pos.y)
        if particle_height >= particles_TORCH_HEIGHT then
          if particle_height > particles_TORCH_HEIGHT + 3 or rnd(1) < 0.5 then
            del(emitter.particles, p)
          end
        end
      end
      local new_pos = VEC.cp(emitter.pos)
      add(emitter.particles, { pos = new_pos })
      add(emitter.particles, { pos = new_pos })
      add(emitter.particles, { pos = new_pos })
    end
  end
end

function PARTICLES.draw()
  for emitter in all(particle_emitters) do
    for p in all(emitter.particles) do
      pset(p.pos.x, p.pos.y, COLORS.ORANGE)
    end
  end
end

function particles_random_horizontal()
  local direction = flr(rnd(3))
  if direction == 0 then
    return VEC.new(-1, 0)
  elseif direction == 1 then
    return VEC.new(0, 0)
  end
  return VEC.new(1, 0)
end
