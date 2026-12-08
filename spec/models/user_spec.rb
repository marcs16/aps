require 'rails_helper'

RSpec.describe User, type: :model do
  def user_attributes(overrides = {})
    {
      email: 'user@example.com',
      password: 'Password123!',
      full_name: 'Test User',
      type_of_id: 'Cedula de ciudadania',
      number_of_id: '1000000001',
      telephone: '3000000001',
      position: 'GERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020',
      can_login: User::CAN_LOGIN
    }.merge(overrides)
  end

  it { is_expected.to have_many(:devices) }
  it { is_expected.to have_many(:events).dependent(:destroy) }
  it { is_expected.to have_many(:maintainces) }
  it { is_expected.to have_many(:salaries).dependent(:destroy) }
  it { is_expected.to have_many(:vacations).dependent(:destroy) }

  it { is_expected.to validate_presence_of(:full_name) }
  it { is_expected.to validate_presence_of(:type_of_id) }
  it { is_expected.to validate_presence_of(:number_of_id) }
  it { is_expected.to validate_presence_of(:telephone) }
  it { is_expected.to validate_presence_of(:position) }
  it { is_expected.to validate_presence_of(:date_of_birth) }
  it { is_expected.to validate_presence_of(:working_since) }

  it 'requires an email' do
    user = described_class.new(user_attributes(email: nil))

    expect(user).not_to be_valid
    expect(user.errors[:email]).to be_present
  end

  it 'does not allow duplicate emails' do
    described_class.create!(user_attributes)

    duplicate = described_class.new(
      user_attributes(number_of_id: '1000000002')
    )

    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:email]).to be_present
  end

  describe '.active' do
    it 'returns only users allowed to log in' do
      active_user = described_class.create!(user_attributes)
      described_class.create!(
        user_attributes(
          email: 'inactive@example.com',
          number_of_id: '1000000002',
          can_login: User::CANNOT_LOGIN
        )
      )

      expect(described_class.active).to contain_exactly(active_user)
    end
  end

  describe 'position predicates' do
    it 'returns true for the matching position and false otherwise' do
      user = described_class.new(position: 'GERENTE')

      expect(user.is_gerente?).to be(true)
      expect(user.is_subgerente?).to be(false)
    end
  end
end
