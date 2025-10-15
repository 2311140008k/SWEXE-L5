class UsersController < ApplicationController
  def index
    @user=User.all
  end
  
  def new
    @user=User.new
  end
  
  def create
    User.create(uid: params[:user][:uid], pass: params[:user][:pass])
    redirect_to root_path
  end
end
