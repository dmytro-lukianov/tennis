class NotificationMailer < ApplicationMailer
  
  # Сообщение пользователю по факту регистрации
  def welcome_email(user)
      @user = user
      @url  = 'http://tennis.solaris-fitness.com'
      mail(to: @user.email, subject: 'Теннис Парковое')
  end
  
  # Сообщение администраторам по факту регистрации нового пользователя
  def new_registration_email(user,admin)
    @user = user
    mail(to: admin.email, subject: 'Зарегистрирован новый пользователь')
  end
    
  # Подтверждение регистрации пользователя
  def confirmation_email(user)
    @user = user
    @url  = 'http://tennis.solaris-fitness.com'
    mail(to: @user.email, subject: 'Теннис Парковое')
  end
    
  # Отправка уведомлений о приглашении на резерв
  def event_invitation(event,user)
    @event = event
    @user = user
    mail(to: @user.email, subject: 'Теннис Парковое')
  end
    
  def invitation_confirmed(event)
    @event = event
    mail(to: @event.user.email, subject: 'Теннис Парковое')
  end
    
end
