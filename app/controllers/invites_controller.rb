class InvitesController < ApplicationController

  # GET /events
  # GET /events.json
  def index
    @events = Event.where('need_partner = ? and partner_id is null and start > ?',true,Time.zone.now.beginning_of_day).order(:start)
  end

  def confirm
    
    event = Event.find(params[:event])
    event.partner_id = session[:user_id]
    event.save!
    
    render "confirm"
  end

end
