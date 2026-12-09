module Events
  class NotifyParticipants
    def initialize(event)
      @event = event
    end

    def call
      user_ids = User.where(full_name: member_names).pluck(:id)
      return if user_ids.empty?

      Notification.create!(
        message: event.title,
        notification_origin: 'event',
        origin_id: event.id,
        user_id: user_ids
      )
    end

    private

    attr_reader :event

    def member_names
      Array(JSON.parse(event.members.to_s)).reject(&:blank?)
    rescue JSON::ParserError
      []
    end
  end
end
