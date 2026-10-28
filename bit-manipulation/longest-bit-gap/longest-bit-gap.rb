# Longest Bit Gap (Bit manipulation, Easy)
# https://firecode.io/problems/rb/longest-bit-gap?ref=gh
# Solved 2026-10-28

class Solution
  def binary_gap(n)
    binary = n.to_s(2)
    prev_index = nil
    max_gap = 0
    binary.each_char.with_index do |char, i|
      if char == '1'
        max_gap = [max_gap, i - prev_index].max if prev_index
        prev_index = i
      end
    end
    max_gap
  end
end
