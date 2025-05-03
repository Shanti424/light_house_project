# frozen_string_literal: true

# == Schema Information
#
# Table name: plan_visits
#
#  id            :bigint           not null, primary key
#  visit_date    :date
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  lighthouse_id :bigint           not null
#  user_id       :bigint           not null
#
# Indexes
#
#  index_plan_visits_on_lighthouse_id  (lighthouse_id)
#  index_plan_visits_on_user_id        (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (lighthouse_id => lighthouses.id)
#  fk_rails_...  (user_id => users.id)
#
class PlanVisit < ApplicationRecord
  belongs_to :user
  belongs_to :lighthouse

  validates :visit_date, presence: true
end
