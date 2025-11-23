def fibs(n)
  return [] if n <= 0
  return [0] if n == 1

  seq = [0, 1]
  (n - 2).times do
    seq << seq[-1] + seq[-2]
  end
  seq
end


# Recursive Fibonacci
def fibs_rec(n)
  puts "This was printed recursively"

  return [] if n <= 0
  return [0] if n == 1
  return [0, 1] if n == 2

  seq = fibs_rec(n - 1)
  seq << seq[-1] + seq[-2]
end


# Tests
p fibs(8)
p fibs_rec(8)
