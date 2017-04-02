class User < ActiveRecord::Base
  
  has_secure_password
  
  validates :surname, presence: {message: "Укажите фамилию"}
  validates :name, presence: {message: "Укажите имя"}
  validates :email, presence: {message: "Укажите email"}


  validates :email, uniqueness: {case_sensitive: false, message: "Пользователь с таким адресом электронной почты уже зарегистрирован"}
  validates :phone, uniqueness: {case_sensitive: false, message: "Пользователь с таким номером телефона уже зарегистрирован"}

  validates :password, confirmation: true
  
  has_attached_file :image, :default_url => "/images/original/missing.png", styles: { small: "64x64", med: "100x100", large: "200x200" }
  has_attached_file :document
 
  validates_attachment_content_type :image, content_type: /\Aimage\/.*\Z/
  
  
  after_create :send_notifications
  after_update :send_confirmation
  
  def full_name
    return self.name + ' ' + self.surname
  end
  
  def send_notifications
    
    NotificationMailer.welcome_email(self).deliver_later
    
    User.where('isadmin = ?',true).each{|admin|
    
      NotificationMailer.new_registration_email(self,admin).deliver_later

    }
    
  end
  
  def send_confirmation
    if !self.confirmed_was and self.confirmed
      NotificationMailer.confirmation_email(self).deliver_later
    end
  end
  
end
