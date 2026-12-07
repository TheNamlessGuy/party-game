extends Node

class PartyGameMetadata:
  func _init(mod_id: String, id: String, name: String, entrypoint_filename: String, feature_tags: Array[String]):
    self.mod_id = mod_id
    self.id = id
    self.name = name
    self.entrypoint_filename = entrypoint_filename
    self.feature_tags = feature_tags

var _party_games = {
  # "thegame": PartyGameMetadata.new("modid", "iid", "naame", "entryyyyyyyyy", ["the tag"])
}

func register(filename: String):
  pass # TODO: load .ini file, get fields, store in a PartyGameMetadata object, store in _party_games

func get_mods():
  return _party_games.values()
