require 'rails_helper'

RSpec.describe LanguagesController, type: :controller do
  let!(:user) do
    User.create!(
      email: 'languages@example.com',
      password: 'Password123!',
      full_name: 'Languages Admin',
      type_of_id: 'Test ID',
      number_of_id: 'TEST-ID-101',
      telephone: 'TEST-PHONE-101',
      position: 'GERENTE',
      date_of_birth: '01/01/1990',
      working_since: '01/01/2020',
      can_login: User::CAN_LOGIN
    )
  end

  before do
    sign_in user
  end

  describe 'strong parameters' do
    it 'permits only abbreviation and description' do
      controller.params = ActionController::Parameters.new(
        language: {
          abbreviation: 'fr',
          description: 'Frances',
          unexpected: 'ignored'
        }
      )

      permitted = controller.send(:language_params)

      expect(permitted.to_h).to eq(
        'abbreviation' => 'fr',
        'description' => 'Frances'
      )
    end
  end

  describe 'POST #create' do
    it 'creates a language and redirects to it' do
      expect do
        post :create, params: {
          language: {
            abbreviation: 'fr',
            description: 'Frances'
          }
        }
      end.to change(Language, :count).by(1)

      language = Language.find_by!(abbreviation: 'fr')

      expect(response).to redirect_to(language_path(language))
    end
  end
end
