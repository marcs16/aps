require 'rails_helper'

RSpec.describe Events::NotifyMembers do
  it 'creates one notification for the event members' do
    user = User.create!(
      email: 'member@example.com',
      password: 'Password123!',
      full_name: 'Member User',
      type_of_id: 'Cedula de ciudadania',
      number_of_id: '1000000010',
      telephone: '3000000010',
      position: 'SUBGERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020',
      can_login: User::CAN_LOGIN
    )

    event = Event.create!(
      title: 'Operations Review',
      start_date: 1.day.from_now,
      end_date: 1.day.from_now + 1.hour,
      members: [user.full_name].to_json,
      user: user
    )

    expect { described_class.new(event).call }
      .to change(Notification, :count).by(1)

    expect(Notification.last.user_id).to contain_exactly(user.id)
  end
end
