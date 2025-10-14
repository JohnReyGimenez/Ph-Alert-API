require "httparty"

class TyphoonsController < ApplicationController
  def index
    url = "https://api.met.no/weatherapi/tropicalcyclone/1.0/list"
    response = HTTParty.get(url)
    data = JSON.parse(response.body)

    typhoons = data.map do |t|
      {
        name: t["name"],
        category: t["category"],
        date: t["at"],
        center_latitude: t["position"]["lat"],
        center_longitude: t["position"]["lon"]
      }
    end

    render json: typhoons
  end
end
