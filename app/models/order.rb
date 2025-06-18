class Order < ApplicationRecord
  before_save :normailze_card_number, if: :paid_with_card?
  def paid_with_card
    if card_number?
      Rails.logger.info("Doing pyment from card")
    end
  end
  private
  def normailze_card_number
    Rails.logger.info("Entering card number #{card_number}")
  end
end
