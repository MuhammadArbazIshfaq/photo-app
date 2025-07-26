class Image < ApplicationRecord
  belongs_to :user
  mount_uploader :picture, PictureUploader
  validate  :picture_size
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy
  private

  def picture_size
    if picture.size > 5.megabytes
      errors.add(:picture, "should be less than 5MB")
    end
  end
end
