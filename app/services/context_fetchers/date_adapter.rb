module ContextFetchers
  class DateAdapter
    def self.get_current_context
      today = Date.today
      {
        day_name: today.strftime("%A").downcase, # ej: "monday"
        is_weekend: today.saturday? || today.sunday?,
        month: today.month,
        # Aquí podrías añadir lógica de feriados manual por ahora
        is_holiday: holiday_check(today)
      }
    end

    private

    def self.holiday_check(date)
      # Un ejemplo simple: Navidad o Año Nuevo
      (date.month == 12 && date.day == 25) || (date.month == 1 && date.day == 1)
    end
  end
end