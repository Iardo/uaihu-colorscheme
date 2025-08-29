# Bend example
from lib/math import double

type Tree:
  Node { val, ~left, ~right }
  Leaf

object Point { x, y }

def sum_tree(tree):
  fold tree:
    case Tree/Node:
      return tree.val + tree.left + tree.right
    case Tree/Leaf:
      return 0

def gen(depth):
  bend d = 0, val = 1:
    when d < depth:
      left = fork(d + 1, val * 2)
      right = fork(d + 1, val * 2 + 1)
      return Tree/Node(val, left, right)
    else:
      return Tree/Leaf

def classify(n):
  switch n:
    case 0:
      return "zero"
    case _:
      return "many"

def main():
  hex_value = 0xFF
  float_value = 3.14
  flag = True
  text = "tab\there \"quoted\""
  letter = 'a'
  lambda_add = λa λb (a + b)
  with IO:
    tree = gen(4)
    total = sum_tree(tree)
    return total + hex_value
