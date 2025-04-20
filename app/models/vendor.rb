# frozen_string_literal: true

# == Schema Information
#
# Table name: vendors
#
#  id                     :bigint           not null, primary key
#  email                  :string
#  encrypted_password     :string
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#
# Indexes
#
#  index_vendors_on_email                 (email) UNIQUE
#  index_vendors_on_reset_password_token  (reset_password_token) UNIQUE
#

class Vendor < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :lighthouses, dependent: :destroy

  validates :email, presence: true
  validates :encrypted_password, presence: true
end
