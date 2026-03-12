# app/services/context_fetchers/weather_adapter.rb
module ContextFetchers
  class WeatherAdapter
    BASE_URL = "https://api.openweathermap.org/data/2.5/weather"

    def self.get_current_condition(city)
      # 1. Sacamos la llave
      api_key = Rails.application.credentials.dig(:open_weather, :api_key)

      # 2. Llamada con Faraday
      response = Faraday.get(BASE_URL, {
        q: city,
        appid: api_key,
        units: 'metric'
      })

      # 3. Procesamos la respuesta
      if response.success?
        data = JSON.parse(response.body)
        {
          temp: data.dig('main', 'temp'),
          condition: data.dig('weather', 0, 'main').downcase
        }
      else
        # Si falla la API, devolvemos el clima simulado
        { temp: 30, condition: "sunny", note: "Simulated for testing (API Error)" }
      end
    end # Cierra el método self.get_current_condition
  end # Cierra la clase WeatherAdapter
end # Cierra el módulo ContextFetchers