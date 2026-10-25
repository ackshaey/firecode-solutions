# Lunch Queue Stalemate Count (Simulation, Easy)
# https://firecode.io/problems/rb/lunch-queue-stalemate-count?ref=gh
# Solved 2026-10-25

class Solution
  def count_students(students, sandwiches)
    count0 = students.count(0)
    count1 = students.count(1)
    sandwiches.each do |sandwich|
      if sandwich == 0
        return count0 + count1 if count0 == 0
        count0 -= 1
      else
        return count0 + count1 if count1 == 0
        count1 -= 1
      end
    end
    count0 + count1
  end
end
