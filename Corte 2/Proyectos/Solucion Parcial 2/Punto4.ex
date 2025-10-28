def eliminar_duplicados([]), do: []
def eliminar_duplicados([head | tail]) do
  codigo = head.codigo
  tail = eliminar_duplicados(tail)
  if codigo in cola do
    cola
  else
    [codigo | tail]
  end
end
