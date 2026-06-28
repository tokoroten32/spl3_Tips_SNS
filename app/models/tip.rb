class Tip < ApplicationRecord
    validates :content, {presence: true, length: {maximum: 160}}
    validates :title, {presence: true, length: {maximum: 30}}
end
