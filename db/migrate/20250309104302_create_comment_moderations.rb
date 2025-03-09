class CreateCommentModerations < ActiveRecord::Migration[7.2]
  def change
    create_table :comment_moderations do |t|
      t.references :comment, null: false, foreign_key: true
      t.references :moderator, null: false, foreign_key: { to_table: :event_participants }
      t.integer :action, null: false, default: 1
      t.text :reason, null: false

      t.timestamps
    end
  end
end
