class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  
  monetize :total_cents
  
  validates :status, inclusion: { in: %w[pending paid shipped delivered cancelled] }
  validates :stripe_payment_intent_id, presence: true, uniqueness: true
  
  before_create :set_default_status
  
  def calculate_total
    order_items.sum(&:subtotal)
  end
  
  def mark_as_paid!
    update!(status: 'paid')
  end
  
  def can_cancel?
    %w[pending paid].include?(status)
  end
  
  def cancel!
    return false unless can_cancel?
    
    if status == 'paid'
      # Refund via Stripe would go here
      update!(status: 'cancelled')
    else
      update!(status: 'cancelled')
    end
  end
  
  private
  
  def set_default_status
    self.status ||= 'pending'
  end
end
