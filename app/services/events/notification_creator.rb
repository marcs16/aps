module Events
  class NotificationCreator
    def initialize(event:, member_names:)
      @event = event
      @member_names = Array(member_names).reject(&:blank?)
    end

    def call
      user_ids = User.where(full_name: member_names).pluck(:id)

      Notification.create!(
        message: event.title,
        notification_origin: 'event',
        origin_id: event.id,
        user_id: user_ids
      )
    end

    private

    attr_reader :event, :member_names
  end
end
