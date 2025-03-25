class ChangeEventStatusEnum < ActiveRecord::Migration[7.2]
  def up
    create_enum :new_event_status, [ "draft", "open", "canceled" ]

    change_column_default :events, :status, nil
    change_column :events, :status, :enum, enum_type: "new_event_status", default: "draft", using: "status::text::new_event_status"

    execute "DROP TYPE event_status"
    execute "ALTER TYPE new_event_status RENAME TO event_status"
  end

  def down
    create_enum :old_event_status, [ "planned", "ongoing", "completed", "canceled" ]

    change_column_default :events, :status, nil
    change_column :events, :status, :enum, enum_type: "old_event_status", default: "planned", using: "status::text::old_event_status"

    execute "DROP TYPE event_status"
    execute "ALTER TYPE old_event_status RENAME TO event_status"
  end
end
