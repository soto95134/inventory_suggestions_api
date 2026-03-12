# db/seeds.rb

# 1. Crear Categorías
cat_bebidas = Category.find_or_create_by!(name: "Bebidas")
cat_snacks  = Category.find_or_create_by!(name: "Snacks")

# 2. Crear Productos (asegurando stock bajo para que salgan en la API)
Product.find_or_create_by!(name: "Agua Mineral 500cc") do |p|
  p.category = cat_bebidas
  p.stock = 5
  p.min_stock = 10
  p.price = 1000
end

Product.find_or_create_by!(name: "Papas Fritas Familiares") do |p|
  p.category = cat_snacks
  p.stock = 2
  p.min_stock = 5
  p.price = 2500
end

# 3. Crear Triggers
ContextTrigger.find_or_create_by!(trigger_type: 'weather') do |t|
  t.impact_factor = 1.5
  t.metadata = { temp_threshold: "20", category_id: cat_bebidas.id }
end

ContextTrigger.find_or_create_by!(trigger_type: 'date') do |t|
  t.impact_factor = 2.0
  t.metadata = { day_type: "weekday", category_id: cat_snacks.id }
end

puts "¡Base de datos poblada con éxito! 🚀"