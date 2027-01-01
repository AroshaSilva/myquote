class Quote < ApplicationRecord
  belongs_to :user
#Optional: true-because philosoper may not included 
#if no data can be found about him
  belongs_to :philosopher, optional: true

  has_many :quote_categories, dependent: :destroy
#All quotes belongs to deleted user will be deleted
  has_many :categories, through: :quote_categories
#One quote may have many categories
end
