defmodule GuessingGame do
  def compare(secret_number, guess \\ :no_guess) 
  def compare(secret_number, guess) when guess == secret_number do 
  "Correct"
  end
  def compare(_secret_number, guess) when guess == :no_guess do 
  "Make a guess"
  end
  def compare(secret_number, guess) when guess == secret_number + 1 do 
  "So close"
  end
  def compare(secret_number, guess) when guess == secret_number - 1 do 
  "So close"
  end
  def compare(secret_number, guess) when guess > secret_number do 
  "Too high"
  end
   def compare(secret_number, guess) when guess < secret_number do 
  "Too low"
  end
    

  
  





    #cond do 
    # guess == :no_guess -> "Make a guess"
    #secret_number == guess -> "Correct"
    #guess == secret_number + 1 -> "So close"
    #guess == secret_number - 1 -> "So close"
    #secret_number < guess -> "Too high"
    #secret_number > guess -> "Too low"
   # true -> false
    #end
end
