class User < ApplicationRecord

  # Include default devise modules.
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable

  has_many :tickets
  has_many :comments

  # ROLE HELPERS
  def support?
    role == "support"
  end

  def customer?
    role != "support"
  end

end
