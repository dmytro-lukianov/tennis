class ApplicationController < ActionController::Base
  # Prevent CSRF attacks by raising an exception.
  # For APIs, you may want to use :null_session instead.
  protect_from_forgery with: :exception
  
  add_flash_types :error, :another_custom_type
  
  before_action :before_checks


  def before_checks
    puts params[:controller]
    puts params[:action]
    
    if !session[:user_id]
      
      if 
        params[:controller] == 'users' or 
        params[:controller] == 'sessions' or
        (params[:controller] == 'events' and params[:action] == 'feed') or
        (params[:controller] == 'resources' and params[:action] == 'feed')
      else
        render 'calendars/index'
      end
      
    end
    
  end  
end
