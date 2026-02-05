class_name LevelTileMap
extends Node2D

## This layer is to fill the background void
@export var background_tile_map : TileMapLayer
## This layer is the foundation of the rooms: Floors/Walls
@export var terrain_tile_map : TileMapLayer
## This layer holds any obstacles. Does not have additional interactions and only serves to block the player
@export var decoration_tile_map : TileMapLayer
## This layer has interactable objects that the player can click and interact with
@export var interactable_tile_map : TileMapLayer
