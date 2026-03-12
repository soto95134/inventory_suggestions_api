class SuggestionsController < ApplicationController
  def index
    # Llamamos a nuestro "cerebro" (el Analyser) que ya programaste
    recommendations = Suggestions::InventoryAnalyser.call
    
    # Respondemos con el resultado en formato JSON
    render json: recommendations
  end
end