DECORATIONS = {
  TORCH = "TORCH",
}

decorations = {}

function DECORATIONS.load(level)
  decorations = {}
  for config in all(level.decorations) do
    local pos = pos_m_to_pos(config.pos_m)
    local decoration = ENTITY.new(pos)
    decoration.type = config.type
    add(decorations, decoration)
    PARTICLES.add(VEC.add(pos, VEC.new(4, 2)))
  end
end

function DECORATIONS.draw()
  for decoration in all(decorations) do
    spr(GFX[decoration.type], decoration.pos.x, decoration.pos.y)
  end
end
