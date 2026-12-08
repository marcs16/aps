require 'rails_helper'

RSpec.describe Event, type: :model do
  it { is_expected.to belong_to(:user) }
  it { is_expected.to validate_presence_of(:title) }
  it { is_expected.to validate_presence_of(:start_date) }
  it { is_expected.to validate_presence_of(:end_date) }

  it 'rejects an end date that is not after the start date' do
    event = described_class.new(
      start_date: Time.zone.parse('2026-12-08 10:00'),
      end_date: Time.zone.parse('2026-12-08 09:00')
    )

    event.validate

    expect(event.errors[:end_date]).to include('must be after the start date')
  end
end
