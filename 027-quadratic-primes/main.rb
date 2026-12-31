require './quadratic_prime'

all_results = []
q = QuadraticPrime.new

a_range = -999..999
b_range = -1000..1000
max_primes = 0
max_a_b = []

a_range.to_a.each do |a|
  b_range.to_a.each do |b|
    count = q.count_primes(a,b)
    if count > max_primes
      max_primes = count
      max_a_b = [a,b]
    end
    all_results << [a, b, "#{count} primes"]
  end
end

puts "#{max_a_b}, #{max_primes} primes"
puts max_a_b.reduce(&:*)
