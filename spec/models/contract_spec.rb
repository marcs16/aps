require 'rails_helper'

RSpec.describe Contract, type: :model do
  it { is_expected.to validate_presence_of(:code) }
  it { is_expected.to validate_presence_of(:contractor) }
  it { is_expected.to validate_presence_of(:object) }

  it 'calculates the execution rate before validation' do
    contract = described_class.new(
      code: 'APS-TEST-1',
      contractor: 'Contractor',
      object: 'Test contract',
      value: '1000',
      executed_value: '250'
    )

    contract.valid?

    expect(contract.execution_rate.to_f).to eq(25.0)
  end

  it 'sets execution rate to zero when total value is zero' do
    contract = described_class.new(
      code: 'APS-TEST-2',
      contractor: 'Contractor',
      object: 'Test contract',
      value: '0',
      executed_value: '250'
    )

    contract.valid?

    expect(contract.execution_rate.to_f).to eq(0.0)
  end
end
