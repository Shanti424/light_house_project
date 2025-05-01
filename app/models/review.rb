# frozen_string_literal: true

# == Schema Information
#
# Table name: reviews
#
#  id            :bigint           not null, primary key
#  content       :text
#  rating        :integer
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  lighthouse_id :bigint           not null
#  user_id       :bigint           not null
#
# Indexes
#
#  index_reviews_on_lighthouse_id  (lighthouse_id)
#  index_reviews_on_user_id        (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (lighthouse_id => lighthouses.id)
#  fk_rails_...  (user_id => users.id)
#
class Review < ApplicationRecord
  belongs_to :user
  belongs_to :lighthouse

  validates :content, presence: true
  validates :rating, inclusion: { in: 1..5 }
end
