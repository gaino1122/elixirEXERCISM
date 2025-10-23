defmodule LogLevel do



  def to_label(level, legacy?) do
  #logs = %{
  #:trace => {0, false},
  #:debug =>{1, true},
  #:info => {2, true},
  #:warning => {3, true},
  #:error => {4, true},
  #:fatal => {5, false},
  #:unknown => {:unknown}
  #}
  #logs

  cond do
  level == 0 and not legacy? -> :trace
  level == 1  -> :debug
  level == 2  -> :info
  level == 3  -> :warning
  level == 4 -> :error
  level == 5 and not legacy? -> :fatal
  true -> :unknown

  end
 


  
  end

  def alert_recipient(level, legacy?) do
     cond do
  to_label(level, legacy?) == :error or to_label(level, legacy?) == :fatal and not legacy? -> :ops
  to_label(level, legacy?) == :unknown and legacy? -> :dev1
  to_label(level, legacy?) == :unknown and not legacy? -> :dev2
  true -> false
  end

  end
end