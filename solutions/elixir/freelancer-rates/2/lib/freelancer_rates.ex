defmodule FreelancerRates do
  def daily_rate(hourly_rate) do
  dailyrate = hourly_rate * 8.0
  dailyrate
  end

  def apply_discount(before_discount, discount) do
  before_discount * (1 - discount / 100)    
  end

  def monthly_rate(hourly_rate, discount) do
  month = hourly_rate * 8 * 22
  monthly = apply_discount(month, discount)
  monthly = Float.ceil(monthly)
  monthly = trunc(monthly)
  monthly
  
  end

  def days_in_budget(budget, hourly_rate, discount) do
  daily = daily_rate(hourly_rate)
  dailydiscount = apply_discount(daily, discount)
  days = budget / dailydiscount
  Float.floor(days ,1)
  
  
  end
end
