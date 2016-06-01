class EventsController < ApplicationController
  before_action :set_event, only: [:show, :edit, :update, :destroy]

  # GET /events
  # GET /events.json
  def index
    @events = Event.where('user_id = ? and start > ?',session[:user_id],Time.zone.now.beginning_of_day).order(:start)
  end

  # GET /events/1
  # GET /events/1.json
  def show
  end

  # GET /events/new
  def new
    
    if session[:user_id]
    
      @event = Event.new
      @event.quantity = 60
      @event.day = Time.zone.now.day
      @event.month = Time.zone.now.month
      @event.year = Time.zone.now.year
      @event.hour = Time.zone.now.hour
      @event.minutes = 0
      @event.user_id = session[:user_id]
    
      return @event
      
    else
      render :text => "Войдите в свою учетную запись"  
    end
  end

  # GET /events/1/edit
  def edit
  end

  # POST /events
  # POST /events.json
  def create
    @event = Event.new(event_params)

    respond_to do |format|
      if @event.save
        format.html { redirect_to @event, notice: 'Event was successfully created.' }
        format.json { render :show, status: :created, location: @event }
      else
        format.html { render :new }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /events/1
  # PATCH/PUT /events/1.json
  def update
    respond_to do |format|
      
      if @event.update(event_params)
        format.html { redirect_to @event, notice: 'Event was successfully updated.' }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /events/1
  # DELETE /events/1.json
  def destroy
    @event.destroy
    respond_to do |format|
      format.html { redirect_to events_url, notice: 'Event was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  def feed
    
    data = Event.joins(:user)
    .where('start between ? and ?',params[:start],params[:end])
    .select('events.id',
            'events.start',
            'events.end',
            'events.user_id',
            'events.resource_id',
            'events.need_partner',
            'users.surname',
            'users.name'
    )
    
    feed = [];
    
    data.each { |event|
      
      obj = {
        id: event.id,
        title: event.name + ' ' + event.surname,
        start: event.start,
        end: event.end,
        resourceId: event.resource_id,
        user_id: event.user_id
      }
      
      feed << obj
    }
    
    render :json => feed
    
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = Event.find(params[:id])
    end

    # Never trust parameters from the scary internet, only allow the white list through.
    def event_params
      params.require(:event).permit(:resource_id, :user_id, :start, :end, :need_partner,:partner_id, :quantity, :day, :month, :year, :hour, :minutes)
    end
end
