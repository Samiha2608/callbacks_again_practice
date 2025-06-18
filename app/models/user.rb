require "bcrypt"

class User < ApplicationRecord
  has_many :articles, dependent: :destroy
  validates :username, :email, presence: true

  after_commit :send_wlcome_email, on: :create
  after_rollback :log_failure

  # before_validation :ensure_username_has_value, on: :create
  # after_validation :set_location, on: [ :create, :update ]


  # before_create :set_default_name
  # around_create :log_creation
  # after_create :send_welcome_email

  # skipping callbacks
  # before_save :log_email_change

  # suppressing callbacks
  # after_create :send_Welcome_email



  # before_save :hash_password
  # around_save :log_saving
  # after_save :update_cache

  # before_update :check_name_change
  # around_update :log_updating
  # after_update :send_update_email

  # before_destroy :check_user_count
  # around_destroy :log_destroy_operation
  # after_destroy :notify_users


  after_initialize do |user|
    Rails.logger.info("you have initialized an object!")
  end

  after_find do |user|
    Rails.logger.info("You have found an object!")
  end

  after_touch do |user|
    Rails.logger.info("You have touched an object")
  end

  private

  # for validation callbacks
  # def ensure_username_has_value
  #   if username.blank?
  #     self.username = email
  #   end
  # end

  # def set_location
  #   self.location= LocationService.query(self)
  # end




  # For create call backs
  # def set_default_name
  #   self.username = "unknown_user"
  #   Rails.logger.info("User name set to default: unknown user")
  # end

  # def log_creation
  #   Rails.logger.info("Creating user with email: #{email}")
  #   yield
  #   Rails.logger.info("User created with email: #{email}")
  # end

  # def send_welcome_email
  #   Rails.logger.info("User welcome email sent to: #{email}")
  # end




  # for save callbacks
  # def hash_password
  #   self.password = BCrypt::Password.create(password)
  #   Rails.logger.info("Password hashed for user with email: #{email}")
  # end
  # def log_saving
  #   Rails.logger.info("Saving user with email: #{email}")
  #   yield
  #   Rails.logger.info("User saved with email: #{email}")
  # end

  # def update_cache
  #   Rails.cache.write([ "user_data", self ], attributes)
  #   Rails.logger.info("Updated Cache")
  # end





  # update callbacks
  # def check_name_change
  #   if username_changed?
  #     Rails.logger.info("Username changed to #{username}")
  #   end
  # end
  # def log_updating
  #   Rails.logger.info("updating user with email: #{email}")
  #   yield
  #   Rails.logger.info("User updated with emial: #{email}")
  # end
  # def send_update_email
  #   Rails.logger.info("Update email sent to: #{email}")
  # end




  # destroy callbacks
  # def check_user_count
  #   if username? && User.where(username: "Samiha").count == 1
  #     throw :abort
  #   end
  #     Rails.logger.info("Checked the admin count")
  # end
  # def log_destroy_operation
  #   Rails.logger.info("About to destroy user with ID #{id}")
  #   yield
  #   Rails.logger.info("User with ID #{id} destroyed successfully")
  # end
  # def notify_users
  #   Rails.logger.info("Notification sent to other users about user deletion")
  # end

  # skipping callbacks
  # def log_email_change
  #   if email_changed?
  #     Rails.logger.info("Email changed from #{email_was} to #{email}")
  #   end
  # end



  # suppressing callbacks
  # def send_Welcome_email
  #   puts "Welcome email sent to #{self.email}"
  # end




  # transactional callbacks
  def send_Welcome_email
    Rails.logger.info("Welcome email sent")
  end

  def log_failure
    Rails.logger.info("user creation failed")
  end
end
