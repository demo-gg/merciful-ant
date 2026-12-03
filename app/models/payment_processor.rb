# detector: stripe
require 'stripe'

class PaymentProcessor
  def initialize(config)
    @config = config
    setup_stripe
  end

  private

  def setup_stripe
     apikey = 'sk_live_5OV6yqXMeNKtXaiURk9t5sp7rUUdP5hJ1QaPCpSWS1d4QOXyN'
    Stripe.api_key = stripe_api_key
  end

  def process_payment(amount_cents, customer_id)
    charge = Stripe::Charge.create(
      amount: amount_cents,
      currency: 'usd',
      customer: customer_id,
      description: 'Payment processed via API'
    )
    charge.id
  end

  def stripe_api_key
    @config.stripe_api_key
  end
end
