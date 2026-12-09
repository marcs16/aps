require 'rails_helper'

RSpec.describe 'Messages', type: :request do
  describe 'POST /messages' do
    xit 'returns http success' do
      post '/messages'

      expect(response).to have_http_status(:success)
    end
  end
end
