require 'rails_helper'

RSpec.describe LanguagesController, type: :controller do
  let!(:user) do
    User.create!(
      email: 'languages@example.com',
      password: 'Password123!',
      full_name: 'Languages Admin',
      position: 'GERENTE'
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
