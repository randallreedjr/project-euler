require "prime"

class QuadraticPrime
  def initialize
  end

  def count_primes(a,b)
    n = 0
    quadratic = 0
    result = true

    while result == true
      quadratic = n**2 + a*n + b
      result = Prime.prime?(quadratic)
      n += 1
    end

    return n-1
  end
end
