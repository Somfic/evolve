# The som compiler's commands, run from its checkout (`SOM_HOME`, `~/som` if not set), which Cargo builds first if it changed:
# `just run`, `just check`, `just test . --filter matter`. `just` alone lists them.

set quiet
set positional-arguments

manifest := env("SOM_HOME", home_directory() / "som") / "Cargo.toml"

default:
    just --list

# The font of the panels, any that is installed: `EVOLVE_FONT="JetBrainsMono Nerd Font" just run`.
font := env("EVOLVE_FONT", "SF Pro Rounded")

# Open the window on a new world; with `EVOLVE_TICKS=20000`, run without one.
run *args=".":
    EVOLVE_FONT_REGULAR="$(fc-match -f %{file} "{{font}}:style=Regular")" \
    EVOLVE_FONT_MEDIUM="$(fc-match -f %{file} "{{font}}:style=Medium")" \
    cargo run -q --manifest-path {{manifest}} --bin som -- run "$@"

# Grow a world without a window and keep it in `file`, to try things on: `just grow old.world 75000`.
grow file ticks="75000" seed="1":
    EVOLVE_SEED={{seed}} EVOLVE_TICKS={{ticks}} EVOLVE_SAVE="{{file}}" just run

# Go on from the world in `file` as it is, then with a control on: `just compare old.world EVOLVE_STILL`.
compare file control ticks="20000":
    echo "== as it is"
    EVOLVE_LOAD="{{file}}" EVOLVE_TICKS={{ticks}} just run
    echo "== with {{control}}"
    {{control}}=1 EVOLVE_LOAD="{{file}}" EVOLVE_TICKS={{ticks}} just run

# Run the `@test` functions.
test *args=".":
    cargo run -q --manifest-path {{manifest}} --bin som -- test "$@"

# Compile to an executable.
build *args=".":
    cargo run -q --manifest-path {{manifest}} --bin som -- build "$@"

# Check for errors without compiling.
check *args=".":
    cargo run -q --manifest-path {{manifest}} --bin som -- check "$@"

# Lay out the .som files the one way, in place.
format *args=".":
    cargo run -q --manifest-path {{manifest}} --bin som -- format "$@"

# Print what `@package.som` says, or fetch its packages anew.
package *args:
    cargo run -q --manifest-path {{manifest}} --bin som -- package "$@"
