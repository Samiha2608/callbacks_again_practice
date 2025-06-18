class Person < ApplicationRecord
  validates :name, presence: true
  before_validation :titleize_name
  after_validation :log_errors

  private
  def titleize_name
    self.name = name.downcase.titleize if name.present?
    Rails.logger.info("Name titleize to #{name}")
  end

  def log_errors
    if errors.any?
      Rails.logger.error("Validation failed: #{errors.full_message.join(', ')}")
    end
  end
end
