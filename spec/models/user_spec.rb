require 'rails_helper'

RSpec.describe User, type: :model do
  let(:password) { SecureRandom.hex(8) }

  let(:attributes) do
    {
      email: 'user@example.com',
      password: password,
      password_confirmation: password,
      full_name: 'Example User',
      type_of_id: 'Cedula de ciudadania',
      number_of_id: '1000000001',
      telephone: '3000000001',
      position: 'GERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020',
      can_login: User::CAN_LOGIN
    }
  end

  it 'requires a full name' do
    user = described_class.new(attributes.merge(full_name: nil))
    expect(user).not_to be_valid
    expect(user.errors[:full_name]).to be_present
  end

  it 'requires an email' do
    user = described_class.new(attributes.merge(email: nil))
    expect(user).not_to be_valid
    expect(user.errors[:email]).to be_present
  end

  it 'enforces unique emails' do
    described_class.create!(attributes)
    duplicate = described_class.new(attributes.merge(number_of_id: '1000000002'))
    expect(duplicate).not_to be_valid
  end

  it 'returns active users through the active scope' do
    active = described_class.create!(attributes)
    described_class.create!(attributes.merge(email: 'inactive@example.com', number_of_id: '1000000003', can_login: User::CANNOT_LOGIN))
    expect(described_class.active).to contain_exactly(active)
  end

  it 'returns booleans from position predicates' do
    user = described_class.new(attributes)
    expect(user.is_gerente?).to be(true)
    expect(user.is_subgerente?).to be(false)
  end
end
