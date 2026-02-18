require 'rails_helper'

RSpec.describe User, type: :model do
  it 'defaults admin to false' do
    user = User.create!(email: 'someone@example.com', password: 'Password123!', password_confirmation: 'Password123!')

    expect(user.admin).to eq(false)
  end

  it 'can be flagged as admin' do
    admin = User.create!(email: 'admin2@example.com', password: 'Password123!', password_confirmation: 'Password123!', admin: true)

    expect(admin.admin).to eq(true)
  end
end
