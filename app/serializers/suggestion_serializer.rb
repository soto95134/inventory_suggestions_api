class SuggestionSerializer < Blueprinter::Base
  # Identificamos por el nombre del producto
  identifier :product_name

  fields :priority, :reason
  
  # Añadimos los datos que le dan valor al dueño del negocio
  field :current_stock do |suggestion|
    suggestion[:current_stock]
  end

  # Podemos agregar el precio si lo incluimos en el Analyser
  field :price do |suggestion|
    suggestion[:price]
  end
end