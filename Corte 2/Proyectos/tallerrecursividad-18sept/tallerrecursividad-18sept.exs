
defmodule TallerRecursividad do
  """
  1. Factorial con control de errores
    Implementar una función recursiva que calcule el factorial de un número entero.
    Caso base: 0! = 1. Caso recursivo: n! = n * (n-1)!. Si el número es negativo, retornar un mensaje de error.
  """
  def factorial(n) when n < 0, do: "Error"
  def factorial(0), do: 1
  def factorial(n) do
    n * factorial(n - 1)
  end

  """
  2. Contar elementos de una lista
    Diseñar una función recursiva que cuente cuántos elementos tiene una lista.
  """
  def contar_lista([]), do: 0
  def contar_lista([_|t]) do
    1 + contar_lista(t)
  end

  """
  3. Sumar transacciones financieras
    Dada una lista de transacciones representadas como enteros (positivos = ingresos,
    negativos = gastos), implementar una función recursiva que calcule el balance final.
  """
  def sumar_balance([]), do: 0
  def sumar_balance([h|t]) do
    h + sumar_balance(t)
  end

  """
  4. Buscar un elemento en una lista
    Crear una función recursiva que, dado un elemento y una lista, determine si
    el elemento está presente (true) o no (false).
  """
  def elemento_presente(_, []), do: false
  def elemento_presente(x, [x|_]), do: true
  def elemento_presente(x, [_|t]) do
    elemento_presente(x, t)
  end


  """
  5. Reservas de hotel (sumar días)
    Un hotel guarda las reservas en una lista de mapas con claves :cliente y :dias.
    Implementar una función recursiva que calcule el total de días reservados.
  """
  def sumar_dias_reservas([]), do: 0
  def sumar_dias_reservas([%{dias: dias}|t]) do
    dias + sumar_dias_reservas(t)
  end


  """
  6. Potencia de un número
    Implementar una función recursiva que calcule la potencia de un número base^exponente.
  """
  def potencia(_, 0), do: 1
  def potencia(base, 1), do: base
  def potencia(base, exponente) when exponente > 1 do
    base * potencia(base, exponente - 1)
  end


  """
  7. Sumar solo los números pares de una lista
    Crear una función recursiva que sume únicamente los números pares de una lista de enteros.
  """
  def sumar_pares([]), do: 0
  def sumar_pares([h|t]) when rem(h, 2) == 0 do
    h + sumar_pares(t)
  end
  def sumar_pares([_|t]) do
    sumar_pares(t)
  end


  """
  8.Pedidos de una tienda (sumar cantidades)
    Una tienda almacena sus pedidos en una lista de mapas con claves :producto y :cantidad.
    Implementar una función recursiva que calcule la cantidad total de productos pedidos.
  """
  def sumar_cantidades_pedidos([]), do: 0
  def sumar_cantidades_pedidos([%{cantidad: cantidad}|t]) do
    cantidad + sumar_cantidades_pedidos(t)
  end


  """
  9. Permutaciones de una lista
    Dada una lista de elementos únicos, se requiere generar todas las
    permutaciones posibles de la lista usando recursividad pura.
  """

  #CASO 1: Usando for:
  def permutaciones([]), do: [[]]
  def permutaciones(lista) do
    for elem <- lista do
      resto = lista -- [elem]
      for perm <- permutaciones(resto) do
        [elem | perm]
      end
    end
    |> List.flatten()
    |> Enum.chunk_every(length(lista))
  end

  #CASO 2: Usando recursividad pura:
  def permutaciones_pura([]), do: [[]]
  def permutaciones_pura([h|t]) do
    insertar_en_todas_posiciones(h, permutaciones_pura(t))
  end

  defp insertar_en_todas_posiciones(elem, []), do: []
  defp insertar_en_todas_posiciones(elem, [perm|resto]) do
    insertar_en_posiciones(elem, perm, 0) ++ insertar_en_todas_posiciones(elem, resto)
  end

  defp insertar_en_posiciones(elem, lista, pos) when pos > length(lista), do: []
  defp insertar_en_posiciones(elem, lista, pos) do
    {inicio, final} = Enum.split(lista, pos)
    nueva_lista = inicio ++ [elem] ++ final
    [nueva_lista | insertar_en_posiciones(elem, lista, pos + 1)]
  end


  """
  10. Rutas en un árbol binario con suma objetivo
    Dado un árbol binario de enteros, devolver todas las rutas desde la raíz hasta hojas
    cuya suma de valores sea igual a un objetivo.
  """

  def rutas_suma_objetivo(nil, _objetivo), do: []
  def rutas_suma_objetivo(%Nodo{valor: valor, izq: nil, der: nil}, objetivo) do
    if valor == objetivo do
      [[valor]]
    else
      []
    end
  end
  def rutas_suma_objetivo(%Nodo{valor: valor, izq: izq, der: der}, objetivo) do
    nuevo_objetivo = objetivo - valor

    rutas_izq = rutas_suma_objetivo(izq, nuevo_objetivo)
    rutas_der = rutas_suma_objetivo(der, nuevo_objetivo)

    rutas_con_valor = fn rutas ->
      Enum.map(rutas, fn ruta -> [valor | ruta] end)
    end

    rutas_con_valor.(rutas_izq) ++ rutas_con_valor.(rutas_der)
  end


  """
  11: Sumar todos los elementos de una matriz
  """

  def sumar_matriz([]), do: 0
  def sumar_matriz([fila|resto]) do
    sumar_lista(fila) + sumar_matriz(resto)
  end

  defp sumar_lista([]), do: 0
  defp sumar_lista([h|t]) do
    h + sumar_lista(t)
  end
end
