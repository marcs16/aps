require 'rails_helper'

RSpec.describe Event, type: :model do
  let(:password) { SecureRandom.hex(8) }

  let(:user) do
    User.create!(
      email: 'event-owner@example.com',
      password: password,
      password_confirmation: password,
      full_name: 'Event Owner',
      type_of_id: 'Cedula de ciudadania',
      number_of_id: '1000000010',
      telephone: '3000000010',
      position: 'GERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020'
    )
  end

  it 'requires title and dates' do
    event = described_class.new(user: user)
    expect(event).not_to be_valid
    expect(event.errors[:title]).to be_present
    expect(event.errors[:start_date]).to be_present
    expect(event.errors[:end_date]).to be_present
  end

  it 'rejects an end date before the start date' do
    event = described_class.new(user: user, title: 'Review', start_date: 2.hours.from_now, end_date: 1.hour.from_now)
    expect(event).not_to be_valid
    expect(event.errors[:end_date]).to include('must be after the start date')
  end

  it 'accepts an end date after the start date' do
    event = described_class.new(user: user, title: 'Review', start_date: 1.hour.from_now, end_date: 2.hours.from_now)
    expect(event).to be_valid
  end
end
