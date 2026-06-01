# class Product < ApplicationRecord
#     validates :name, presence: true
#     validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
#     validates :quantity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
# end

class Product < ApplicationRecord
  validates :name,
            presence: true,
            length: { minimum: 2, maximum: 100 }

  validates :price,
            presence: true,
            numericality: {
              greater_than_or_equal_to: 0
            }

  validates :quantity,
            presence: true,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: 0
            }

  validates :sku,
            uniqueness: true,
            allow_nil: true
end