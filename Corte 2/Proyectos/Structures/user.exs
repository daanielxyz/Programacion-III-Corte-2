defmodule User do
  defstruct name: "none", pass: nil
end
#crear -> u1 = %user{name: "Jhan", pass: "123"}
  #el modulo queda con "key fijas" osea que no se le pueden agregar caracteristicas al usuario en la funcion crear, tiene que ser
  #desde adentro del modulo

#obtener -> u1.name
#modificar -> u2 = %{u1 | pass:"123"}
