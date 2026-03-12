module ContextFetchers
  class WeatherAdapter
    def self.get_current_condition(city)
      # Aquí es donde más adelante usaremos Faraday para llamar a la API real.
      # Por ahora, devolveremos un dato "hardcodeado" para probar la lógica.
      { temp: 32, condition: "sunny" }
    end
  end
end