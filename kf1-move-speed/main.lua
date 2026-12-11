-- Movement Speed: faster walking, running while the Run button is held, and no delay in starting and stopping.
--
-- The game has no run of its own: its Run action (Shift, the left stick's click) is there for mods. Both speeds are
-- times the original walk. kf.play.top_speed raises the game's walking limit, which speeding up, stopping and the
-- head bob follow, and leaves the player's slowed state alone.
--
-- The game builds every speed up over 4 updates and lets it run out over 4 to 8. "No delay" sets the speeds to where
-- they are going just before each update, so its own step ends there at once.
local motion = kf.raw.player_state.motion_state

local WALK, SLOWED_WALK = 180, 36          -- the game's limits
local TURN, SLOWED_TURN, LOOK = 28, 5, 10
local SLOWED = 8                           -- status flag

-- The two keys of each speed. A stick sets its speed itself, so `walk` ones are stopped whenever no key is held, and
-- turning and looking only when a key lets go: the game's settings have their own for the stick's look.
local AXES = {
  {field = "forward_velocity", plus = "forward", minus = "backward", walk = true},
  {field = "strafe_velocity", plus = "strafe_right", minus = "strafe_left", walk = true},
  {field = "yaw_step", plus = "turn_left", minus = "turn_right", last = 0},
  {field = "pitch_step", plus = "look_down", minus = "look_up", last = 0},
}

local function slowed() return kf.player.status_flags & SLOWED ~= 0 end

local function walk_limit() return slowed() and SLOWED_WALK or math.floor(WALK * kf.play.top_speed + 0.001) end

local function limit_of(axis)
  if axis.walk then return walk_limit() end
  return axis.field == "pitch_step" and LOOK or slowed() and SLOWED_TURN or TURN
end

local function set_speed()
  kf.play.top_speed = kf.action_down("run") and config.run_speed or config.walk_speed
end

on_load = set_speed

-- Keys are read every drawn frame: in an update they would be as old as the update before.
function on_draw()
  set_speed()
  for _, axis in ipairs(AXES) do
    axis.way = kf.action_down(axis.plus) and 1 or kf.action_down(axis.minus) and -1 or 0
  end
end

kf.hook.before.player_update(function()
  if not config.instant then return end
  for _, axis in ipairs(AXES) do
    local way = axis.way or 0
    if way ~= 0 or axis.walk or axis.last ~= 0 then motion[axis.field] = way * limit_of(axis) end
    axis.last = way
  end
end)
