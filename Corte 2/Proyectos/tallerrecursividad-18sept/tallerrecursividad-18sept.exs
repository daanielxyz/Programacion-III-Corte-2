
defmodule tallerrecursividad do
  """
  1. Factorial con control de errores
    Implementar una función recursiva que calcule el factorial de un número entero.
    Caso base: 0! = 1. Caso recursivo: n! = n * (n-1)!. Si el número es negativo, retornar un mensaje de error.
  """
  def factorial(n) when n < 0 do "Error" end
  def factorial(n) when n == 0 do 1 end
  def factorial(n) do
    n * factorial(n-1)
  end


  """
  2. Contar elementos de una lista
    Diseñar una función recursiva que cuente cuántos elementos tiene una lista.
  """
  def contar_lista([]) do "Lista vacia" end
  def contar_lista([_|t]) do
    1 + contarlista(t)
  end


  """
  3. Sumar transacciones financieras
    Dada una lista de transacciones representadas como enteros (positivos = ingresos,
    negativos = gastos), implementar una función recursiva que calcule el balance final.
  """
  def sumarbalance([]) do "No hay transacciones" end
  def sumarbalance(h|t) do
    h + sumarbalance(t)
  end


  """
  4. Buscar un elemento en una lista
    Crear una función recursiva que, dado un elemento y una lista, determine si
    el elemento está presente (true) o no (false).
  """
  def elemento_presente(_, []) do false end
  def elemento_presente(x,[x|t]) do true end
  def elemento_presente(x, [h,t]) do
    elemento_presente(x, t)
  end


  """
  9. Pedidos de una tienda (sumar cantidades)
    Una tienda almacena sus pedidos en una lista de mapas con
    claves :producto y :cantidad. Implementar una función recursiva que
    calcule la cantidad total de productos pedidos.
  """


  end
