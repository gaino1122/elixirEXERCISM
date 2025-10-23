defmodule LanguageList do
  def new() do
    list = []
    list
  end

  def add(list, language) do
 [language | list]
  end

  def remove(list) do

  
  

  #[head | tail] = list
  #tail
   
  tl(list)
  
  end

  def first(list) do
    [head | _tail] = list
    head
  end

  def count(list) do
   count = length(list)
   count
  end

  def functional_list?(list) do
    #cond do
    #"Elixir" in list -> true
    #true -> false
    #end

    "Elixir" in list
    
  end
end
