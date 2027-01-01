class QuoteCategory < ApplicationRecord
  belongs_to :quote
  belongs_to :category
#These were already here
end
