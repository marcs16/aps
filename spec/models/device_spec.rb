require 'rails_helper'

RSpec.describe Device, type: :model do
  let(:password) { SecureRandom.hex(8) }

  let(:user) do
    User.create!(
      email: 'device-owner@example.com',
      password: password,
      password_confirmation: password,
      full_name: 'Device Owner',
      type_of_id: 'Cedula de ciudadania',
      number_of_id: '1000000020',
      telephone: '3000000020',
      position: 'GERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020'
    )
  end

  it 'requires its core attributes and owner' do
    device = described_class.new
    expect(device).not_to be_valid
    expect(device.errors[:name]).to be_present
    expect(device.errors[:type_of_device]).to be_present
    expect(device.errors[:number]).to be_present
    expect(device.errors[:user]).to be_present
  end

  it 'enforces a unique device number' do
    described_class.create!(user: user, name: 'Laptop', type_of_device: 'Laptop', number: 'LAP-001')
    duplicate = described_class.new(user: user, name: 'Another Laptop', type_of_device: 'Laptop', number: 'LAP-001')
    expect(duplicate).not_to be_valid
  end
end
