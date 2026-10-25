# Binary Tree Perimeter Extraction (Graph traversal, Medium)
# https://firecode.io/problems/rb/binary-tree-perimeter-extraction?ref=gh
# Solved 2026-10-25

require_relative 'TreeNode'

class Solution
  def boundary_of_binary_tree(root)
    boundary = []
    return boundary if root.nil?
    boundary << root.data
    curr = root.left
    while curr
      boundary << curr.data unless leaf?(curr)
      curr = curr.left ? curr.left : curr.right
    end
    add_leaves(root.left, boundary)
    add_leaves(root.right, boundary)
    right_boundary = []
    curr = root.right
    while curr
      right_boundary << curr.data unless leaf?(curr)
      curr = curr.right ? curr.right : curr.left
    end
    right_boundary.reverse!
    boundary.concat(right_boundary)
    boundary
  end
  def leaf?(node)
    node.left.nil? && node.right.nil?
  end
  def add_leaves(node, boundary)
    return if node.nil?
    if leaf?(node)
      boundary << node.data
    else
      add_leaves(node.left, boundary)
      add_leaves(node.right, boundary)
    end
  end
end
