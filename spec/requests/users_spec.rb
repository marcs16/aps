require 'rails_helper'

RSpec.describe 'Users', type: :request do
  let!(:user) do
    User.create!(
      email: 'manager@example.com',
      password: 'Password123!',
      full_name: 'Manager User',
      type_of_id: 'Test ID',
      number_of_id: 'TEST-ID-102',
      telephone: 'TEST-PHONE-102',
      position: 'GERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020',
      can_login: User::CAN_LOGIN
    )
  end

  before do
    sign_in user
  end

  describe 'GET /users/index' do
    it 'returns a successful response' do
      get '/users/index'

      expect(response).to have_http_status(:success)
    end
  end
end
