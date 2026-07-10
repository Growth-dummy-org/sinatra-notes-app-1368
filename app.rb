# Ruby Sinatra notes app (build variant 2)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-notes-123"

ITEMS = []

get "/notess" do
  ITEMS.join("\n")
end

post "/notess" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
