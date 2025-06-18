class Author < ApplicationRecord
  has_many :books, before_add: :check_limit
  private
  def check_limit(book)
    if books.size >= 5
      errors.add(:base, "Cannot add more than 5 books for this author")
      throw(:abort)
    end
  end
end
