require "./app"
require "orion"
require "./controllers/**"

# Routes
Orion.get "/", HomeController, :home
Orion.get "/stats", HomeController, :stats

Orion.get "/shards", ShardsController, :index
Orion.get "/shards/search", ShardsController, :search
Orion.get "/shards/:provider/:uri", ShardsController, :show

Orion.get "/authors", AuthorsController, :index
Orion.get "/authors/:email_or_name", AuthorsController, :show

Orion.get "/tags", TagsController, :index
Orion.get "/tags/:name", TagsController, :show

# Static files (if needed)
# Orion.static "/assets", "./assets"

# Start server
Orion.listen
