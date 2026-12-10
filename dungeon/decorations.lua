DECORATIONS = {
  TORCH = "TORCH",
  TYPES = {
    TORCH = {
      frame_s = 232,
      frame_count = 4,
      speed = 0.12,
    },
  },
}

decorations = {}

function DECORATIONS.load(level)
  decorations = {}
  for config in all(level.decorations) do
    local decoration_type = DECORATIONS.TYPES[config.type]
    local decoration = ENTITY.new(pos_m_to_pos(config.pos_m))
    ANIM.apply_loop(
      decoration,
      decoration_type.frame_s,
      decoration_type.frame_s,
      decoration_type.frame_s + decoration_type.frame_count - 1,
      decoration_type.speed
    )
    add(decorations, decoration)
  end
end

function DECORATIONS.update()
  for decoration in all(decorations) do
    ANIM.update(decoration)
  end
end

function DECORATIONS.draw()
  for decoration in all(decorations) do
    ANIM.draw(decoration)
  end
end
