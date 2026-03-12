# app/services/suggestions/inventory_analyser.rb
module Suggestions
  class InventoryAnalyser
    def self.call
      weather = ContextFetchers::WeatherAdapter.get_current_condition("Chillan")
      date    = ContextFetchers::DateAdapter.get_current_context

      generate_recommendations(weather, date)
    end

    private

    def self.generate_recommendations(weather, date)
      recommendations = []

      # 1. Procesar Clima
      weather_triggers = ContextTrigger.where(trigger_type: 'weather')
                                       .where("metadata->>'temp_threshold' <= ?", weather[:temp].to_s)
      
      weather_triggers.each do |t| 
        process_trigger(t, "Clima #{weather[:condition]} (#{weather[:temp]}°C)", recommendations) 
      end

      # 2. Procesar Fecha (Refactorizado)
      day_type = date[:is_weekend] ? 'weekend' : 'weekday'
      context_label = date[:is_weekend] ? "Fin de semana" : "Día de semana"

      date_triggers = ContextTrigger.where(trigger_type: 'date')
                                    .where("metadata->>'day_type' = ?", day_type)

      date_triggers.each do |t| 
        process_trigger(t, context_label, recommendations) 
      end

      recommendations
    end

    def self.process_trigger(trigger, context_info, list)
      category_id = trigger.metadata['category_id']
      
      # Lógica de prioridad dinámica basada en el factor de impacto
      # Si el factor es alto (> 1.8), la prioridad sube a CRÍTICA
      calculated_priority = trigger.impact_factor > 1.8 ? "CRÍTICA" : "ALTA"

      Product.where(category_id: category_id)
             .where("stock <= min_stock")
             .each do |product|
               list << {
                 product_name: product.name,
                 priority: calculated_priority,
                 reason: "Trigger [#{trigger.trigger_type}] activo (Factor: #{trigger.impact_factor}). Contexto: #{context_info}",
                 current_stock: product.stock,
                 price: product.price # Asegúrate de haber hecho la migración de 'price'
               }
             end
    end
  end
end