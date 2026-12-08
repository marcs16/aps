require 'rails_helper'

RSpec.describe Event, type: :model do
  it { is_expected.to belong_to(:user) }
  it { is_expected.to validate_presence_of(:title) }
  it { is_expected.to validate_presence_of(:start_date) }
  it { is_expected.to validate_presence_of(:end_date) }

  it 'requires the end date to be after the start date' do
    event = described_class.new(
      start_date: Time.zone.parse('2027-01-01 10:00'),
      end_date: Time.zone.parse('2027-01-01 09:00')
    )

    event.valid?

    expect(event.errors[:end_date]).to include('must be after the start date')
  end
end
