require "httparty"

class EarthquakesController < ApplicationController
  def index
    url = "https://earthquake.usgs.gov/fdsnws/event/1/query"
    response = HTTParty.get(url, query: {
      format: "geojson",
      minlatitude: 5,
      maxlatitude: 20,
      minlongitude: 115,
      maxlongitude: 130,
      limit: 20, # limit to 20 recent quakes
      orderby: "time"
    })

    data = JSON.parse(response.body)
    features = data["features"]

    earthquakes = features.map do |f|
      {
        title: f["properties"]["title"],
        magnitude: f["properties"]["mag"],
        place: f["properties"]["place"],
        time: Time.at(f["properties"]["time"] / 1000),
        url: f["properties"]["url"],
        longitude: f["geometry"]["coordinates"][0],
        latitude: f["geometry"]["coordinates"][1],
        depth: f["geometry"]["coordinates"][2]
      }
    end

    render json: earthquakes
  end
end
