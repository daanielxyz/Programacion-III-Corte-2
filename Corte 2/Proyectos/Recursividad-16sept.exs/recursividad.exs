defmodule Recursividad do

  def main do
    matryoshka_recursiva(5)
  end

  def matryoshka_recursiva(n) do
    if n == 0 do
      IO.puts("No hay mas muñecas para abrir.")
    else
      IO.puts("Se abrio la muñeca #{n}")
      matryoshka_recursiva(n-1)
      IO.puts("Se cerró la muñeca #{n}")
    end
  end

"""
----------CON CLAUSULAS---------------
"""


  def matryoshka_recursiva(0) do
    IO.puts("No hay más muñecas para abrir.")
  end

  def matryoshka_recursiva(n) when n > 0 do
    IO.puts("Se abrió la muñeca #{n}")
    matryoshka_recursiva(n - 1)
    IO.puts("Se cerró la muñeca #{n}")
  end



end
