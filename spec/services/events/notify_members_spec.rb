require 'rails_helper'

RSpec.describe Events::NotifyMembers do
  let(:password) { SecureRandom.hex(8) }

  let!(:owner) do
    User.create!(
      email: 'owner@example.com',
      password: password,
      password_confirmation: password,
      full_name: 'Owner User',
      type_of_id: 'Cedula de ciudadania',
      number_of_id: '1000000030',
      telephone: '3000000030',
      position: 'GERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020'
    )
  end

  let!(:member) do
    member_password = SecureRandom.hex(8)

    User.create!(
      email: 'member@example.com',
      password: member_password,
      password_confirmation: member_password,
      full_name: 'Member User',
      type_of_id: 'Cedula de ciudadania',
      number_of_id: '1000000031',
      telephone: '3000000031',
      position: 'SUBGERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020'
    )
  end

  it 'creates one notification for matching event members' do
    event = Event.create!(
      user: owner,
      title: 'Operations Review',
      start_date: 1.hour.from_now,
      end_date: 2.hours.from_now,
      members: [member.full_name].to_json
    )

    expect { described_class.new(event).call }.to change(Notification, :count).by(1)

    notification = Notification.last
    expect(notification.message).to eq(event.title)
    expect(notification.user_id).to eq([member.id])
  end
end
