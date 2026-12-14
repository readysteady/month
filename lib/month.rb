# frozen_string_literal: true
require 'date'

class Month
  def initialize(year, number)
    unless year.is_a?(Integer)
      raise ArgumentError, 'invalid year'
    end

    unless number.is_a?(Integer) && number.between?(1, 12)
      raise ArgumentError, 'invalid month number'
    end

    @year, @number = year, number

    freeze
  end

  attr_reader :year, :number

  alias_method :month, :number

  def to_s
    "#{@year}-#{@number.to_s.rjust(2, '0')}"
  end

  alias_method :iso8601, :to_s

  def inspect
    "<Month: #{to_s}>"
  end

  def name
    Date::MONTHNAMES[@number]
  end

  def january?; @number == 1; end
  def february?; @number == 2; end
  def march?; @number == 3; end
  def april?; @number == 4; end
  def may?; @number == 5; end
  def june?; @number == 6; end
  def july?; @number == 7; end
  def august?; @number == 8; end
  def september?; @number == 9; end
  def october?; @number == 10; end
  def november?; @number == 11; end
  def december?; @number == 12; end

  def hash
    [@year, @number].hash
  end

  def eql?(object)
    object.class == self.class && object.year == @year && object.number == @number
  end

  def deconstruct_keys(keys)
    {year: @year, number: @number}
  end

  def <=>(month)
    return unless month.class == self.class

    if @year == month.year
      @number <=> month.number
    else
      @year <=> month.year
    end
  end

  include Comparable

  def next
    if @number == 12
      self.class.new(@year + 1, 1)
    else
      self.class.new(@year, @number + 1)
    end
  end

  alias_method :succ, :next

  alias_method :next_month, :next

  def prev_month
    self - 1
  end

  def >>(n)
    self + n
  end

  def <<(n)
    self - n
  end

  def step(limit, step = 1)
    raise ArgumentError if step.zero?

    unless block_given?
      return enum_for(:step, limit, step)
    end

    month = self

    if step > 0
      until month > limit
        yield month

        month += step
      end
    else
      until month < limit
        yield month

        month += step
      end
    end
  end

  def upto(max, &block)
    step(max, 1, &block)
  end

  def downto(min, &block)
    step(min, -1, &block)
  end

  def +(number)
    a, b = (@number - 1 + number).divmod(12)

    self.class.new(@year + a, b + 1)
  end

  def -(object)
    if object.is_a?(Integer)
      self + (-object)
    else
      12 * (year - object.year) + (@number - object.number)
    end
  end

  def include?(time)
    @year == time.year && @number == time.month
  end

  alias_method :===, :include?

  def start_time
    Time.new(@year, @number, 1, 0, 0, 0)
  end

  def end_time
    Time.new(@year, @number, end_date.day, 23, 59, 59)
  end

  def start_date
    Date.new(@year, @number, 1)
  end

  def end_date
    Date.new(@year, @number, -1)
  end

  def dates
    start_date .. end_date
  end

  alias_method :date_range, :dates

  def length
    end_date.mday
  end
end

class Month
  ABBREVIATIONS = {
    'JAN' => 1,
    'FEB' => 2,
    'MAR' => 3,
    'APR' => 4,
    'MAY' => 5,
    'JUN' => 6,
    'JUL' => 7,
    'AUG' => 8,
    'SEP' => 9,
    'OCT' => 10,
    'NOV' => 11,
    'DEC' => 12,
  }

  REGEXP1 = /\A(\d{4})-(\d{2})\z/
  REGEXP2 = /\A(\d{4}) (#{ABBREVIATIONS.keys.join('|')})\z/
  REGEXP3 = /\A(#{Date::MONTHNAMES.compact.join('|')}) (\d{4})\z/

  private_constant :ABBREVIATIONS
  private_constant :REGEXP1
  private_constant :REGEXP2
  private_constant :REGEXP3

  def self.parse(string)
    case string
    when REGEXP1
      Month.new($1.to_i, $2.to_i)
    when REGEXP2
      Month.new($1.to_i, ABBREVIATIONS.fetch($2))
    when REGEXP3
      Month.new($2.to_i, Date::MONTHNAMES.index($1))
    else
      raise ArgumentError, 'invalid month'
    end
  end
end

def Month(object)
  case object
  when Month
    object
  when Integer
    Month(Time.at(object))
  else
    Month.new(object.year, object.month)
  end
end

def Month.now
  Month(Time.now)
end

module Month::Methods
  def January(a, b = nil); b.nil? ? Month.new(a, 1) : Date.new(b, 1, a); end
  def February(a, b = nil); b.nil? ? Month.new(a, 2) : Date.new(b, 2, a); end
  def March(a, b = nil); b.nil? ? Month.new(a, 3) : Date.new(b, 3, a); end
  def April(a, b = nil); b.nil? ? Month.new(a, 4) : Date.new(b, 4, a); end
  def May(a, b = nil); b.nil? ? Month.new(a, 5) : Date.new(b, 5, a); end
  def June(a, b = nil); b.nil? ? Month.new(a, 6) : Date.new(b, 6, a); end
  def July(a, b = nil); b.nil? ? Month.new(a, 7) : Date.new(b, 7, a); end
  def August(a, b = nil); b.nil? ? Month.new(a, 8) : Date.new(b, 8, a); end
  def September(a, b = nil); b.nil? ? Month.new(a, 9) : Date.new(b, 9, a); end
  def October(a, b = nil); b.nil? ? Month.new(a, 10) : Date.new(b, 10, a); end
  def November(a, b = nil); b.nil? ? Month.new(a, 11) : Date.new(b, 11, a); end
  def December(a, b = nil); b.nil? ? Month.new(a, 12) : Date.new(b, 12, a); end
end
