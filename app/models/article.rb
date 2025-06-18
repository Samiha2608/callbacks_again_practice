class Article < ApplicationRecord
  belongs_to :user


  after_destroy :log_destroy_action

  def log_destroy_action
    Rails.logger.info("Article destroyed")
  end
end
