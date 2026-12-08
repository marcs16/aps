require 'rails_helper'

RSpec.describe User, type: :model do
  it { is_expected.to have_many(:devices).dependent(:delete_all) }
  it { is_expected.to have_many(:events).dependent(:destroy) }
  it { is_expected.to have_many(:maintainces).dependent(:delete_all) }
  it { is_expected.to have_many(:salaries).dependent(:destroy) }

  it { is_expected.to validate_presence_of(:full_name) }
  it { is_expected.to validate_presence_of(:email) }

  describe 'position predicates' do
    it 'identifies a manager' do
      user = described_class.new(position: 'GERENTE')

      expect(user.is_gerente?).to be(true)
      expect(user.is_subgerente?).to be(false)
    end
  end
end
