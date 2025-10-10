
class Link < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true
  validates :code, presence: true, uniqueness: true

  before_validation :generate_unique_code, on: :create

  private

  def generate_unique_code
    self.code ||= loop do
      random_code = SecureRandom.alphanumeric(6)
      break random_code unless Link.exists?(code: random_code)
    end
  end
end
