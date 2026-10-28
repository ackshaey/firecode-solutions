# Selective Title Casing (String, Easy)
# https://firecode.io/problems/rb/selective-title-casing?ref=gh
# Solved 2026-10-28

class Solution
  def capitalize_title(title)
    words = title.split(' ')
    capitalized_words = words.map do |word|
      if word.length <= 2
        word.downcase
      else
        word[0].upcase + word[1..].downcase
      end
    end
    capitalized_words.join(' ')
  end
end
