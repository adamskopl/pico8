HERO = {}
hero = nil
ORBIT_RADIUS_HERO = 7
ORBIT_SPEED_HERO = 0.015

function HERO.new(pos)
  local h = ENTITY.new(pos)
  MOV.apply(h, 1, true)
  ANIM.apply_loop(h, GFX.HERO, GFX.HERO, GFX.HERO + 3, 0.04)
  h.teleport_target = ENTITY.new(VEC.new(0, 0))
  h.teleport_target.active = false
  h.mana = 0
  ANIM.apply_loop(h.teleport_target, GFX.SPARK, GFX.SPARK, GFX.SPARK + 3, 0.1)
  ANIM.start(h.teleport_target)
  ORBITS.apply(h, h.mana, ORBIT_RADIUS_HERO, ORBIT_SPEED_HERO)
  return h
end

function HERO.update()
  MOV.update(hero)
  ANIM.update(hero)
  ORBITS.update(hero)
  teleport_update()
  mana_collect()

  -- COINS COLLISION
  for i = #coins, 1, -1 do
    if coins[i].visible and TILES.collide(hero.pos, coins[i].pos) then
      deli(coins, i)
      sfx(SFX.COIN)
      local total_coins = #LEVEL.level.coins
      local collected_coins = total_coins - #coins
      TEXT.start_animated(tostr(collected_coins) .. "/" .. tostr(total_coins), GFX.COIN)
    end
  end
end
function teleport_update()
  local h = hero
  h.teleport_target.visible = h.mana > 0
  if not h.dir then
    return
  end
  ANIM.update(h.teleport_target)

  local pos_m_now = get_pos_m_facing(h)
  local pos_m_next = VEC.add(pos_m_now, h.dir)
  local pos_m_last_open = nil
  while not wall_in_pos_m(pos_m_next) do
    pos_m_last_open = pos_m_next
    pos_m_next = VEC.add(pos_m_next, h.dir)
  end
  if pos_m_last_open then
    h.teleport_target.pos = pos_m_to_pos(pos_m_last_open)
    h.teleport_target.active = true
  else
    h.teleport_target.active = false
  end
end
function mana_collect()
  for key, m in pairs(mana_orbits) do
    if TILES.collide(hero.pos, m.pos) then
      hero.mana = hero.mana + ORBITS.count(m)
      mana_orbits[key] = nil
      ORBITS.apply(hero, hero.mana, ORBIT_RADIUS_HERO, ORBIT_SPEED_HERO)
      sfx(SFX.COLLECT)
    end
  end
end

function HERO.draw()
  ANIM.draw(hero)
  ORBITS.draw(hero)
  if hero.teleport_target.active then
    ANIM.draw(hero.teleport_target)
  end
end

function HERO.on_O_press() -- FIRE
  local h = hero
  if h.mana <= 0 then
    sfx(SFX.EMPTY)
    return
  end
  if not h.dir then
    return
  end
  FIREBALLS.fire()
  mana_decrease()
end

function HERO.on_X_press() -- TELEPORT
  if hero.mana <= 0 then
    sfx(SFX.EMPTY)
    return
  end
  if hero.teleport_target.active then
    EFFECTS.create_disappear(hero.pos)
    local mana_pos_m = get_pos_m_mostly_occupied(hero)
    MANA.add(pos_m_to_pos(mana_pos_m))
    hero.pos = hero.teleport_target.pos
    EFFECTS.create_arrival(hero.pos)
    hero.teleport_target.active = false
    MOV.stop(hero)
    mana_decrease()
  end
end

function mana_decrease()
  hero.mana = hero.mana - 1
  ORBITS.apply(hero, hero.mana, ORBIT_RADIUS_HERO, ORBIT_SPEED_HERO)
end
