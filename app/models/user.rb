class User < ApplicationRecord
    has_secure_password
    has_many :quotes, dependent: destroy
#If user is deleted, then all of the user's
#quotes uploaded will be removed as well
end
