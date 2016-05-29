class TrainersController < ApplicationController

  # GET /users
  # GET /users.json
  def index
    @users = User.where(istrainer: true).order(:surname)
  end

end
