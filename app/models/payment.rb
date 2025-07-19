class Payment < ApplicationRecord
attr_accessor :card_number, :card_exp_month, :card_exp_year, :card_cvc
  belongs_to :user

  def self.month_options
    Date::MONTHNAMES.compact.each_with_index.map do |name, index|
      ["#{name} (#{index + 1})", index + 1]
    end
  end

  def self.year_options
    (Date.today.year..(Date.today.year + 10)).to_a
  end

  def process_payment
    # Logic to process payment using Stripe or any other payment gateway
    # This is a placeholder for actual payment processing logic
 customer = Stripe::Customer.create(
      email: user.email,
     card: token
    )
    charge = Stripe::Charge.create(
      customer: customer.id,
      amount: 1000, # Amount in cents
      description: 'Payment for user',
      currency: 'usd'
    )
    if charge.paid
      self.stripe_customer_id = customer.id
      self.stripe_charge_id = charge.id
      save!
    else
      errors.add(:base, 'Payment failed')
      false
    end
  rescue Stripe::CardError => e
    errors.add(:base, e.message)
    false
  end
end
