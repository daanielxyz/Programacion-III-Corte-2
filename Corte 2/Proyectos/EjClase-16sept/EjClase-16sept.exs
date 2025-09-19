"""
------------------- EJ EN CLASE ---------------
  Escribir una funcion recursiva que calcule la suma de los primeros n numeros
  naturales ingresados por el usuario. Por ejemplo, si el usuario ingresa 5, el
  programa debe devolver 15 (1+2+3+4+5)
"""

defmodule Recursividad do
    def suma_naturales(0), do: 0
    def suma_naturales(n) do
      n + suma_naturales(n - 1)
    end
  end
  IO.puts(Recursividad.suma_naturales(6))
