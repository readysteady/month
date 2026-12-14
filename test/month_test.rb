require_relative '../lib/month'

p Month.new(2014, 1).frozen?

begin; Month.new('foo', 1); rescue ArgumentError => e; p e.message; end
begin; Month.new(2014, 0); rescue ArgumentError => e; p e.message; end
begin; Month.new(2014, 100); rescue ArgumentError => e; p e.message; end

month = Month.new(2014, 1)

p month.year
p month.number
p month.month
p month.to_s
p month.iso8601
p month.inspect
p month.name
p month.january?
p month.february?

hash = Hash.new(0)
10.times { hash[month] += 1 }
p hash.count
p hash[month]

p month.deconstruct_keys([:year, :number])

p month.kind_of?(Comparable)
p Month.new(2014, 1) == Month.new(2014, 1)
p Month.new(2014, 1) == Month.new(2014, 2)
p Month.new(2014, 1) < Month.new(2014, 2)
p Month.new(2014, 2) > Month.new(2014, 1)
p Month.new(2014, 1) == nil
p Month.new(2014, 1).next
p Month.new(2014, 12).next
p Month.new(2014, 1).succ
p Month.new(2014, 12).succ
p Month.new(2014, 1).next_month
p Month.new(2014, 12).next_month
p Month.new(2014, 1).prev_month
p Month.new(2014, 12).prev_month
p Month.new(2014, 1) >> 5
p Month.new(2014, 12) >> 5
p Month.new(2014, 12) >> -5
p Month.new(2014, 1) << 5
p Month.new(2014, 12) << 5
p Month.new(2014, 12) << -5

months = []; Month.new(2014, 1).step(Month.new(2014, 3)) { |m| months << m }; p months
p Month.new(2014, 1).step(Month.new(2014, 3)).is_a?(Enumerator)
begin; Month.new(2014, 1).step(Month.new(2014, 3), 0); rescue ArgumentError => e; p e.message; end
months = []; Month.new(2014, 1).step(Month.new(2014, 3), 2) { |m| months << m }; p months
months = []; Month.new(2014, 3).step(Month.new(2014, 1), -1) { |m| months << m }; p months

months = []; Month.new(2014, 1).upto(Month.new(2014, 3)) { |m| months << m }; p months
p Month.new(2014, 1).upto(Month.new(2014, 3)).is_a?(Enumerator)

months = []; Month.new(2014, 3).downto(Month.new(2014, 1)) { |m| months << m }; p months
p Month.new(2014, 3).downto(Month.new(2014, 1)).is_a?(Enumerator)

p Month.new(2014, 1) + 1
p Month.new(2014, 1) + 12
p Month.new(2014, 1) + 18
p Month.new(2013, 11) + 1
p Month.new(2013, 11) + 2
p Month.new(2014, 2) - 1
p Month.new(2014, 1) - 1
p Month.new(2014, 1) - 12
p Month.new(2014, 1) - 18
p Month.new(2013, 12) - 1
p Month.new(2014, 1) - 2
p Month.new(2014, 2) - 1
p Month.new(2014, 1) - 1
p Month.new(2014, 1) - 12
p Month.new(2014, 1) - 18
p Month.new(2013, 12) - 1
p Month.new(2014, 1) - 2
p Month.new(2014, 3) - Month.new(2014, 1)
p Month.new(2015, 1) - Month.new(2014, 1)
p Month.new(2077, 4) - Month.new(2070, 4)
p month.include?(Time.local(2014, 1, 1))
p month.include?(Date.new(2014, 1, 1))
p month.include?(Date.new(2014, 2, 1))
p month === Date.new(2014, 1, 1)
p month === Date.new(2014, 2, 1)
p month.start_time
p month.end_time
p month.start_date
p month.end_date
p Month.new(2014, 1).length
p Month.new(2014, 2).length
