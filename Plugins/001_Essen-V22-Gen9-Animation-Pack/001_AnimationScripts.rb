# v22 and BES Compatibility
EQ_BASES = ["playerbase", "foebase", "base_0", "base_1"]
EQ_BGS   = ["battlebg", "battle_bg", "battle_bg2"]

# ===== Earthquake/Terremoto (Scripts = earthquake) =====
AnimationPlayer::UPDATE_ANIMATION_SCRIPTS.add("earthquake") do |player, time|
  if !player.instance_variable_get(:@eq_orig)
    orig = {}
    (EQ_BASES + EQ_BGS).each do |name|
      s = player.sprites[name]
      next if !s
      orig[name] = EQ_BGS.include?(name) ? [nil, nil, s.ox] : [s.x, s.y, nil]
    end
    player.instance_variable_set(:@eq_orig, orig)
  end
  orig = player.instance_variable_get(:@eq_orig)

  fade = 1.0 - time / 3.6
  fade = 0.0 if fade < 0.0
  sign = ((time * 20).floor % 2 == 0) ? 1 : -1

  EQ_BASES.each do |name|
    s = player.sprites[name]
    next if !s || !orig[name]
    s.x = orig[name][0] + sign * (6 * fade).round
  end

  EQ_BGS.each do |name|
    s = player.sprites[name]
    next if !s || !orig[name]
    s.ox = orig[name][2] + sign * (4 * fade).round
  end
end

AnimationPlayer::END_ANIMATION_SCRIPTS.add("earthquake") do |player|
  orig = player.instance_variable_get(:@eq_orig)
  if orig
    orig.each do |name, v|
      s = player.sprites[name]
      next if !s
      if EQ_BGS.include?(name)
        s.ox = v[2]
      else
        s.x = v[0]
        s.y = v[1]
      end
    end
  end
  player.instance_variable_set(:@eq_orig, nil)
end

# ===== Bulldoze/Terratemblor (Scripts = bulldoze) =====
AnimationPlayer::UPDATE_ANIMATION_SCRIPTS.add("bulldoze") do |player, time|
  if !player.instance_variable_get(:@eq_orig)
    orig = {}
    (EQ_BASES + EQ_BGS).each do |name|
      s = player.sprites[name]
      next if !s
      orig[name] = EQ_BGS.include?(name) ? [nil, nil, s.oy] : [s.x, s.y, nil]
    end
    player.instance_variable_set(:@eq_orig, orig)
  end
  orig = player.instance_variable_get(:@eq_orig)

  fade = 1.0 - time / 1.6
  fade = 0.0 if fade < 0.0
  sign = ((time * 20).floor % 2 == 0) ? 1 : -1

  EQ_BASES.each do |name|
    s = player.sprites[name]
    next if !s || !orig[name]
    s.y = orig[name][1] - sign * (6 * fade).round
  end

  EQ_BGS.each do |name|
    s = player.sprites[name]
    next if !s || !orig[name]
    s.oy = orig[name][2] + sign * (4 * fade).round
  end
end

AnimationPlayer::END_ANIMATION_SCRIPTS.add("bulldoze") do |player|
  orig = player.instance_variable_get(:@eq_orig)
  if orig
    orig.each do |name, v|
      s = player.sprites[name]
      next if !s
      if EQ_BGS.include?(name)
        s.oy = v[2]
      else
        s.x = v[0]
        s.y = v[1]
      end
    end
  end
  player.instance_variable_set(:@eq_orig, nil)
end

# ==============================================================================