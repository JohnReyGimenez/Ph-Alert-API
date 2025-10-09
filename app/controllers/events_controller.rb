class EventsController < ApplicationController
  # GET /events
  def index
    @events = Event.all
    render json: @events
  end

  # GET /events/:id
  def show
    @event = Event.find(params[:id])
    render json: @event
  end

  # POST /events
  def create
    @event = Event.create(
      title: params[:title],
      description: params[:description],
      event_type: params[:event_type],
      location: params[:location],
      contact_info: params[:contact_info],
      start_date: params[:start_date],
      end_date: params[:end_date]
    )
    render json: @event
  end

  # PUT/PATCH /events/:id
  def update
    @event = Event.find(params[:id])
    @event.update(
      title: params[:title],
      description: params[:description],
      event_type: params[:event_type],
      location: params[:location],
      contact_info: params[:contact_info],
      start_date: params[:start_date],
      end_date: params[:end_date]
    )
    render json: @event
  end

  # DELETE /events/:id
  def destroy
    @event = Event.find(params[:id])
    @event.destroy
    render json: Event.all
  end
end
