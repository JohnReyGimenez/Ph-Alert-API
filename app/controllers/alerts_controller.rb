class AlertsController < ApplicationController
  # GET /alerts
  def index
    @alerts = Alert.all
    render json: @alerts
  end

  # GET /alerts/:id
  def show
    @alert = Alert.find(params[:id])
    render json: @alert
  end

  # POST /alerts
  def create
    @alert = Alert.create(
      title: params[:title],
      description: params[:description],
      alert_type: params[:alert_type],
      region: params[:region],
      source: params[:source],
      issued_at: params[:issued_at]
    )
    render json: @alert
  end

  # PUT or PATCH /alerts/:id
  def update
    @alert = Alert.find(params[:id])
    @alert.update(
      title: params[:title],
      description: params[:description],
      alert_type: params[:alert_type],
      region: params[:region],
      source: params[:source],
      issued_at: params[:issued_at]
    )
    render json: @alert
  end

  # DELETE /alerts/:id
  def destroy
    @alert = Alert.find(params[:id])
    @alert.destroy
    render json: Alert.all
  end
end
