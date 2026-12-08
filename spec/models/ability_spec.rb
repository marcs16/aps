require 'rails_helper'

RSpec.describe Ability do
  it 'allows a manager to manage all resources' do
    user = User.new(id: 1, position: 'GERENTE')
    ability = described_class.new(user)

    expect(ability.can?(:manage, Event.new)).to be(true)
  end

  it 'allows a regular event user to update only owned events' do
    user = User.new(id: 10, position: 'SUBGERENTE')
    ability = described_class.new(user)

    expect(ability.can?(:update, Event.new(user_id: 10))).to be(true)
    expect(ability.can?(:update, Event.new(user_id: 20))).to be(false)
  end

  it 'does not mutate salary ownership while checking permissions' do
    user = User.new(id: 10, position: 'AUXILIAR DE SEGURIDAD Y SALUD EN EL TRABAJO')
    salary = Salary.new(user_id: 20)
    ability = described_class.new(user)

    expect(ability.can?(:read, salary)).to be(false)
    expect(salary.user_id).to eq(20)
  end

  it 'does not mutate vacation ownership while checking permissions' do
    user = User.new(id: 10, position: 'AUXILIAR DE SEGURIDAD Y SALUD EN EL TRABAJO')
    vacation = Vacation.new(user_id: 20)
    ability = described_class.new(user)

    expect(ability.can?(:read, vacation)).to be(false)
    expect(vacation.user_id).to eq(20)
  end
end
