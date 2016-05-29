class Resource < ActiveRecord::Base

  validates :title, presence: {message: "Укажите название ресурса"}
  validates :eventcolor, presence: {message: "Укажите цвет ресурса"}

end
