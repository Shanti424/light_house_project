# frozen_string_literal: true

# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  address                :string
#  date_of_birth          :date
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  firstname              :string
#  lastname               :string
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#
# Indexes
#
#  index_users_on_email                 (email) UNIQUE
#  index_users_on_reset_password_token  (reset_password_token) UNIQUE
#
class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
         
  has_many :lighthouses,  dependent: :destroy
  has_many :wishlist_items
  has_many :wishlisted_lighthouses, through: :wishlist_items, source: :lighthouse


  has_one :cart, dependent: :destroy
  after_create :create_cart
  has_many :orders,  dependent: :destroy
  

  # Attachments
  has_one_attached :profile_picture

  # Callbacks
  after_create :create_cart

  # Validations
  validates :firstname, presence: true
validates :lastname, presence: true
validates :date_of_birth, presence: true,
  inclusion: {
    in: Date.new(1940)..Date.new(2024),
    message: "must be between 1940 and 2024"
  }

validates :address, presence: true, length: { maximum: 255 }



  private

  def create_cart
    Cart.create(user: self)
  end



  has_many :visits

end
