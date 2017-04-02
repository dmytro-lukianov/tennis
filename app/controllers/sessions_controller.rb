class SessionsController < ApplicationController
  
  skip_before_filter :verify_authenticity_token

  def login
    
    user = User.where("lower(email) = :email", email: params[:user][:email].downcase).first
    
    respond_to do |format|

      if user and user.authenticate(params[:user][:password])
        
        if !user.confirmed
          format.html { redirect_to root_path, error: 'Ваш аккаунт еще не подтвержден' }
        else
          
          session[:user_id] = user.id
          session[:user_name] = user.name + ' ' + user.surname
          session[:isadmin] = user.isadmin
          session[:istrainer] = user.istrainer
      
          RequestStore.store[:user_id] = user.id
          RequestStore.store[:user_name] = user.name + ' ' + user.surname
          RequestStore.store[:isadmin] = user.isadmin
          RequestStore.store[:istrainer] = user.istrainer
      
          format.html { redirect_to root_path}

        end
        
      else
        session[:user_id] = nil
        session[:user_name] = nil
        session[:isadmin] = nil
        session[:istrainer] = nil

        RequestStore.store[:user_id] = nil
        RequestStore.store[:user_name] = nil
        RequestStore.store[:isadmin] = nil
        RequestStore.store[:istrainer] = nil

        format.html { redirect_to root_path, error: 'Ошибка авторизации' }
      end
      
    end
    
  end

  def logoff
    
    respond_to do |format|
      session[:user_id] = nil
      session[:user_name] = nil
      session[:isadmin] = nil
      session[:istrainer] = nil
      
      RequestStore.store[:user_id] = nil
      RequestStore.store[:user_name] = nil
      RequestStore.store[:isadmin] = nil
      RequestStore.store[:istrainer] = nil
      
      format.html { redirect_to root_path}
    end
    
  end

  private
  
  # Ограничение перечня параметров, которые могут приниматься из интернета (исключение инъекций)
  def session_params
    params.require(:session).permit(:email, :password)
  end
  
  
end
