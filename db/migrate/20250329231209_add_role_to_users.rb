class AddRoleToUsers < ActiveRecord::Migration[7.2]
  def up
    create_enum :user_role, [ "user", "admin" ]

    change_table :users do |t|
      t.enum :role, enum_type: "user_role", default: "user", null: false
    end
  end

  def down
    remove_column :users, :role

    execute "DROP TYPE user_role"
  end
end
