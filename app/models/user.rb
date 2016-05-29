class User < ActiveRecord::Base
  
  has_secure_password
  
  validates :surname, presence: {message: "Укажите фамилию"}
  validates :name, presence: {message: "Укажите имя"}
  validates :email, presence: {message: "Укажите email"}


  validates :email, uniqueness: {case_sensitive: false, message: "Пользователь с таким адресом электронной почты уже зарегистрирован"}
  validates :phone, uniqueness: {case_sensitive: false, message: "Пользователь с таким номером телефона уже зарегистрирован"}

  validates :password, confirmation: true
  
  has_attached_file :image, :default_url => "/images/original/missing.png", styles: { small: "64x64", med: "100x100", large: "200x200" }
 
  validates_attachment_content_type :image, content_type: /\Aimage\/.*\Z/
  
  
  def full_name
    return self.name + ' ' + self.surname
  end
  
end
