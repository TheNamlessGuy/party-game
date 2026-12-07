# SPDX-License-Identifier: AGPL-3.0-or-later
extends Node

class Example:
  var x = 0
  var y = 0

  func _init(new_x: int, new_y: int):
    x = new_x
    y = new_y

  func sum():
    return self.x + self.y

func _godot_api(obj: Example, value: int):
  var new_obj = Example.new(obj.y, value)
  return new_obj

func run_plugin(path: String):
  var _lua_state = LuaState.new()
  # GODOT_VARIANT allows types to be converted from GDScript to Lua automatically
  # when calling Lua functions. Also allows access to GDScript variant tupes in
  # Lua (as listed in https://docs.godotengine.org/en/stable/classes/class_variant.html).
  _lua_state.open_libraries(
    LuaState.Library.LUA_BASE |
    LuaState.Library.GODOT_VARIANT |
    LuaState.Library.GODOT_UTILITY_FUNCTIONS |
    LuaState.Library.LUA_PACKAGE |
    LuaState.Library.GODOT_LOCAL_PATHS
  )
  _lua_state.globals["godot_api"] = _lua_state.create_function(_godot_api)
  var the_import = _lua_state.globals["require"]
  var require = func(path):
    # Lua will look at these paths in the file system when calling require(...). The
    # user is free to override this in scripts. Therefore, we revert back to original values
    # on each call to require(...).
    _lua_state.package_path = "res://?.lua"
    _lua_state.package_cpath = ""
    return the_import.invoke(path)[0]
  _lua_state.globals["require"] = _lua_state.create_function(require)
  var result = _lua_state.do_file(path)
  var step = result.get("step")
  print(step.invoke())
