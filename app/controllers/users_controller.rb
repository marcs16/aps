class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :reset_password, :enable_user, :disable_user]
  before_action :authenticate_user!
  load_and_authorize_resource

  def index
    respond_to do |format|
      format.html
      format.json do
        render json: UserDatatable.new(
          params,
          view_context: view_context,
          show: user_path('_'),
          edit: edit_user_path('_'),
          current_user: current_user
        )
      end
    end
  end

  def disabled_users_index
    respond_to do |format|
      format.html
      format.json do
        render json: DisabledUserDatatable.new(
          params,
          view_context: view_context,
          edit: edit_user_path('_'),
          current_user: current_user
        )
      end
    end
  end

  def edit; end

  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to users_index_path, info: t('app_common.models.users.actions.updated') }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  def reset_password
    @user.send_reset_password_instructions

    respond_to do |format|
      format.html { redirect_to users_index_path, notice: 'Password reset instructions have been sent to the user.' }
      format.json { head :no_content }
    end
  end

  def enable_user
    @user.update!(
      can_login: User::CAN_LOGIN,
      disabled_since: nil
    )

    respond_to do |format|
      format.html { redirect_to disabled_users_index_path, success: t('app_common.models.users.actions.enabled') }
      format.json { head :no_content }
    end
  end

  def disable_user
    @user.update!(
      can_login: User::CANNOT_LOGIN,
      disabled_since: Date.current
    )

    respond_to do |format|
      format.html { redirect_to users_index_path, success: t('app_common.models.users.actions.disabled') }
      format.json { head :no_content }
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(
      :full_name,
      :email,
      :type_of_id,
      :number_of_id,
      :position,
      :date_of_birth,
      :working_since,
      :telephone
    )
  end
end
