class NotificationsController < ApplicationController
  before_action :authenticate_user!

  def new
    @notification = Notification.new
  end

  def create
    @notification = Notification.new(notification_params)

    respond_to do |format|
      if @notification.save
        format.html { redirect_to root_path, success: 'Notification was successfully created.' }
        format.json { render json: @notification, status: :created }
      else
        format.html { render :new }
        format.json { render json: @notification.errors, status: :unprocessable_entity }
      end
    end
  end

  private

  def notification_params
    params.require(:notification).permit(
      :message,
      :notification_origin,
      :origin_id,
      user_id: []
    )
  end
end
