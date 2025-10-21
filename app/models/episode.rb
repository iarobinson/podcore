class Episode < ApplicationRecord
  belongs_to :user
  has_one_attached :audio_file
  belongs_to :show

  after_create_commit do
    broadcast_prepend_to "episodes"
  end
end
