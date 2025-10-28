"""
SOLO RECURSIVIDAD
"""

defmodule Parte1 do
  #1:  Conteo condicionado.
  #     Dada una lista de enteros positivos, se requiere una función recursiva que cuente cuántos números son múltiplos de 3
  #     o de 5. Debe manejar los casos de lista vacía y listas con un solo elemento.

    def contarmultiplos([]), do: 0

    def contarmultiplos([h|t]) when rem(h,3) == 0 or rem(h, 5) == 0 do
      1 + contarmultiplos(t)
    end

    def contarmultiplos([_|t]) do
      contarmultiplos(t)
    end

  #2: Máximo y mínimo.
  #   Se pide una función recursiva que retorne una tupla {min, max} de una lista de enteros.
  #   En caso de lista vacía, debe retornar {:error, :lista_vacia}.

    def tuplaminmax([]), do: {:error, :lista_vacia}
    def tuplaminmax([x]), do: {x, x}
    def tuplaminmax([h|t]) do
      tuplaminmax(t, h, h)
    end
    defp calcminmax([], minimo, maximo), do: {minimo, maximo}
    defp calcminmax([h|t], minimo, maximo) do
      nuevo_minimo = if h < minimo do: h, else: minimo
      nuevo_maximo = if h > maximo do: h, else: maximo
      calcminmax(t, nuevo_minimo, nuevo_maximo)
    end

  #3: Eliminar duplicados preservando orden.
  #  Se requiere una función recursiva que reciba una lista y retorne una nueva lista sin elementos repetidos,
  #   conservando el primer orden de aparición.
    def norepetidos(lista), do: norepetidos(lista, [])
    defp norepetidos([], acc), do: Enum.reverse(acc)
    defp norepetidos([h|t], acc) do
      if h in acc do
        norepetidos(t, acc)
      else
        norepetidos(t, [h | acc])
      end
    end
end
