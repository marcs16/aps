class EventsController < ApplicationController
  before_action :set_event, only: [:show, :edit, :update, :destroy]
  before_action :usr_names
  before_action :authenticate_user!
  load_and_authorize_resource

  def index
    @event = {}
    @events = Event.where("members ILIKE ANY (array[?])", "%#{current_user.full_name}%")
    @evs = Event.select(:id, :members)
  end

  def show
    @current_event = parsed_members(@event)
  end

  def new
    @event = Event.new
  end

  def edit
    @current_event = parsed_members(@event)
  end

  def create
    @event = current_user.events.new(event_params)

    respond_to do |format|
      if @event.save
        Events::NotifyParticipants.new(@event).call

        format.html { redirect_to @event, success: t('app_common.models.events.actions.created') }
        format.json { render :show, status: :created, location: @event }
      else
        format.html { render :new }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @event.update(event_params)
        Events::NotifyParticipants.new(@event).call

        format.html { redirect_to @event, info: t('app_common.models.events.actions.updated') }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @event.destroy

    respond_to do |format|
      format.html { redirect_to events_url, danger: 'Event was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def event_params
    params.require(:event).permit(
      :title,
      :description,
      :start_date,
      :end_date,
      members: []
    )
  end

  def usr_names
    @users = User.active.select(:full_name)
  end

  def parsed_members(event)
    JSON.parse(event.members.to_s)
  rescue JSON::ParserError
    []
  end
end
