module Events
  class NotifyMembers
    def initialize(event)
      @event = event
    end

    def call
      user_ids = User.where(full_name: member_names).pluck(:id)
      return if user_ids.empty?

      Notification.create!(
        message: event.title,
        notification_origin: 'event',
        origin_id: event.id.to_s,
        user_id: user_ids
      )
    end

    private

    attr_reader :event

    def member_names
      Array(parsed_members).reject(&:blank?)
    end

    def parsed_members
      return event.members if event.members.is_a?(Array)

      JSON.parse(event.members.to_s)
    rescue JSON::ParserError
      []
    end
  end
end
