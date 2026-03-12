# app/services/suggestions/inventory_analyser.rb
module Suggestions
  class InventoryAnalyser
    def self.call
      # 1. Obtener clima actual del Adapter
      current_weather = ContextFetchers::WeatherAdapter.get_current_condition("Santiago")
      
      # 2. Buscar si hay triggers para climas calurosos (ej: > 30 grados)
      # Usamos el operador -> para buscar dentro del JSONB
      active_triggers = ContextTrigger.where(trigger_type: 'weather')
                                      .where("metadata->>'temp_threshold' <= ?", current_weather[:temp].to_s)

      # 3. Analizar productos cuya categoría coincida con los triggers
      recommendations = []
      
      active_triggers.each do |trigger|
        category_id = trigger.metadata['category_id']

low_stock_products = Product.where(category_id: category_id)
                              .where("stock <= min_stock")
        
        low_stock_products.each do |product|
          recommendations << {
            product: product.name,
            reason: "Clima #{current_weather[:condition]} detectado (#{current_weather[:temp]}°C). Prioridad aumentada por factor #{trigger.impact_factor}",
            new_priority: "ALTA"
          }
        end
      end

      recommendations
    end
  end
end