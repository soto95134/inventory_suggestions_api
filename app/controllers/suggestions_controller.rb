class SuggestionsController < ApplicationController
  def index
    recommendations = Suggestions::InventoryAnalyser.call
    
    # Usamos el serializador en lugar de renderizar el JSON crudo
    render json: SuggestionSerializer.render(recommendations)
  end
end