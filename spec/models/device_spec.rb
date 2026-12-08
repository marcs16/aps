require 'rails_helper'

RSpec.describe Device, type: :model do
  it { is_expected.to belong_to(:user) }
  it { is_expected.to have_many(:maintainces).dependent(:delete_all) }

  it { is_expected.to validate_presence_of(:name) }
  it { is_expected.to validate_presence_of(:type_of_device) }
  it { is_expected.to validate_presence_of(:number) }
end
