local engine = {}

engine.class = require("src.engine.class")
engine.vector = require("src.engine.vector")
engine.collider = require("src.engine.collider")
engine.camera = require("src.engine.camera")
engine.state = require("src.engine.state")
engine.event = require("src.engine.event")
engine.autoload = require("src.engine.autoload")

return engine
