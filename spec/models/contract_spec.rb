require 'rails_helper'

RSpec.describe Contract, type: :model do
  it 'requires code, contractor and object' do
    contract = described_class.new
    expect(contract).not_to be_valid
    expect(contract.errors[:code]).to be_present
    expect(contract.errors[:contractor]).to be_present
    expect(contract.errors[:object]).to be_present
  end

  it 'calculates the execution rate before validation' do
    contract = described_class.new(
      code: 'APS-100',
      contractor: 'Example SAS',
      object: 'Maintenance',
      value: '100000',
      executed_value: '25000'
    )

    contract.valid?

    expect(contract.execution_rate.to_f).to eq(25.0)
  end

  it 'uses zero when total value is zero' do
    contract = described_class.new(
      code: 'APS-101',
      contractor: 'Example SAS',
      object: 'Maintenance',
      value: '0',
      executed_value: '100'
    )

    contract.valid?

    expect(contract.execution_rate.to_f).to eq(0.0)
  end
end
