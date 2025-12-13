class User < ApplicationRecord
  # device modules for user authentication
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
         # each user can have many classrooms
  has_many :classrooms, dependent: :destroy
  # a user can have an avatar
  # using Active Storage for file uploads
  has_one_attached :avatar

  # makes the avatar image available in a 100x100 thumbnail size
  def avatar_thumbnail
    avatar.variant(resize_to_limit: [ 100, 100 ]).processed if avatar.attached?
  end
end
