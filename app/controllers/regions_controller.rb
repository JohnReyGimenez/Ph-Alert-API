class RegionsController < ApplicationController
  class RegionsController < ApplicationController
    # GET /regions
    def index
      @regions = Region.all
      render json: @regions
    end

    # GET /regions/:id
    def show
      @region = Region.find(params[:id])
      render json: @region
    end

    # POST /regions
    def create
      @region = Region.create(
        name: params[:name],
        code: params[:code],
        province_count: params[:province_count]
      )
      render json: @region
    end

    # PUT/PATCH /regions/:id
    def update
      @region = Region.find(params[:id])
      @region.update(
        name: params[:name],
        code: params[:code],
        province_count: params[:province_count]
      )
      render json: @region
    end

    # DELETE /regions/:id
    def destroy
      @region = Region.find(params[:id])
      @region.destroy
      render json: Region.all
    end
  end
end
