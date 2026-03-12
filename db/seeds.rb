# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Creamos categorías para probar diferentes contextos
cat_bebidas = Category.create!(name: "Bebidas Frías", description: "Refrescos y aguas")
cat_invierno = Category.create!(name: "Ropa de Invierno", description: "Parkas y guantes")

# Creamos productos vinculados
Product.create!(name: "Agua Mineral 500ml", stock: 10, min_stock: 20, category: cat_bebidas)
Product.create!(name: "Parka Impermeable", stock: 5, min_stock: 10, category: cat_invierno)

# Creamos un Trigger de ejemplo (Regla de negocio)
# "Si la temperatura sube de 30 grados, las bebidas frías son críticas"
ContextTrigger.create!(
  trigger_type: "weather",
  metadata: { condition: "hot", temp_threshold: 30 },
  impact_factor: 1.5 # Aumenta la prioridad de reposición un 50%
)

puts "¡Datos de prueba cargados con éxito!"