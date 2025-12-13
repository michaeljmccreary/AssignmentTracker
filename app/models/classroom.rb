class Classroom < ApplicationRecord
  belongs_to :user
  # each classroom has many assignments
  has_many :assignments, dependent: :destroy
# every classroom has a name
  validates :name, presence: true
end
