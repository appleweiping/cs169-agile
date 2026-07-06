# frozen_string_literal: true

# Solutions to the CS169 / ESaaS "hw-ruby-intro" (CHIPS 2.5) assignment.
# Every method is graded by the RSpec suites in spec/part{1,2,3}_spec.rb.

# Part 1 -----------------------------------------------------------------------

# Sum of all elements of an array. Returns 0 for the empty array.
def sum(arr)
  arr.sum
end

# Sum of the two largest elements. Returns 0 for the empty array and, for a
# single-element array, that element's value.
def max_2_sum(arr)
  return 0 if arr.empty?
  return arr.first if arr.length == 1

  arr.max(2).sum
end

# True if *some pair of elements at distinct indices* sums to n.
def sum_to_n?(arr, n)
  arr.each_with_index.any? do |x, i|
    arr[(i + 1)..].any? { |y| x + y == n }
  end
end

# Part 2 -----------------------------------------------------------------------

# Returns "Hello, <name>".
def hello(name)
  "Hello, #{name}"
end

# True iff the string starts with an English letter that is not a vowel.
def starts_with_consonant?(s)
  !!(s =~ /\A[bcdfghjklmnpqrstvwxyz]/i)
end

# True iff s is a well-formed binary number that is a multiple of 4.
# The empty string and strings with non-binary characters are rejected.
def binary_multiple_of_4?(s)
  return false unless s =~ /\A[01]+\z/

  s.to_i(2) % 4 == 0
end

# Part 3 -----------------------------------------------------------------------

class BookInStock
  attr_accessor :isbn, :price

  def initialize(isbn, price)
    raise ArgumentError, 'ISBN must not be empty' if isbn.to_s.empty?
    raise ArgumentError, 'price must be positive' if price <= 0

    @isbn = isbn
    @price = price
  end

  # The price formatted as US currency, e.g. 33.8 -> "$33.80".
  def price_as_string
    format('$%.2f', price)
  end
end
