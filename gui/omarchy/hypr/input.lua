-- Personal input overrides on top of Omarchy's defaults
-- (/usr/share/omarchy/default/hypr/input.lua). Symlinked to
-- ~/.config/hypr/input.lua by os/omarchy.sh. Hyprland reloads on save.

hl.config({
  input = {
    -- CapsLock = Control (same as Karabiner on macOS). This replaces Omarchy's
    -- "omarchy:shift_caps_compose", so Shift+CapsLock is no longer Compose.
    kb_options = "ctrl:nocaps",

    -- Close to macOS InitialKeyRepeat=15 (225ms) / KeyRepeat=2 (30ms ≈ 33/s).
    -- Omarchy's default rate (40/s) is already a bit faster, so keep it.
    repeat_delay = 225,
    repeat_rate = 40,

    -- Click to focus: hovering no longer moves keyboard focus; clicking a
    -- window does. Hover still targets scrolling (Omarchy default is 1).
    follow_mouse = 2,

    -- Hyprland's default (1) still moves focus to the window under the pointer
    -- when the pointer crosses between a floating and a tiled window. That made
    -- popups like Enpass Assistant lose focus (and close) when you reached for them.
    float_switch_override_focus = 0,

    -- Mouse wheel only (touchpad uses touchpad.scroll_factor below).
    -- Higher = faster. Hyprland default is 1.0.
    scroll_factor = 2.0,

    -- Pointer speed for mice (-1.0 to 1.0, Omarchy default 0). The trackpad
    -- is unaffected because its hl.device block below sets its own value.
    sensitivity = -0.3,

    touchpad = {
      -- Lower = slower two-finger scrolling (Omarchy default is 0.4).
      -- Terminals keep their own per-app speeds (see Omarchy's input.lua).
      scroll_factor = 0.2,

      -- Ignore the trackpad while typing on the internal keyboard (palm rejection).
      -- Works because libinput tags both Apple SPI devices as internal.
      disable_while_typing = true,
    },
  },
})

-- Built-in trackpad only, so external mice keep their own feel.
hl.device({
  name = "apple-spi-trackpad",
  -- libinput's default touchpad curve. Its gain is flat up to 130 mm/s, then
  -- rises to a cap at 520 mm/s; sensitivity only scales the whole curve
  -- ((s+1)^2.38*0.95+0.05, so 0.15 = 1.37x).
  accel_profile = "adaptive",
  sensitivity = 0.15,
})
