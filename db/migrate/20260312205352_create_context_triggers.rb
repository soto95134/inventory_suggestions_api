class CreateContextTriggers < ActiveRecord::Migration[8.1]
  def change
    create_table :context_triggers do |t|
      t.string :trigger_type
      t.jsonb :metadata
      t.float :impact_factor

      t.timestamps
    end
  end
end
