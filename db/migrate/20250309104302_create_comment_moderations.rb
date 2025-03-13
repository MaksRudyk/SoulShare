class CreateCommentModerations < ActiveRecord::Migration[7.2]
  def change
    create_enum :comment_moderation_action, [ "remove", "block", "unblock" ]

    create_table :comment_moderations do |t|
      t.references :comment, null: false, foreign_key: true
      t.references :moderator, null: false, foreign_key: { to_table: :event_participants }
      t.enum :action, enum_type: "comment_moderation_action", default: "block", null: false
      t.text :reason, null: false
      t.text :comment_text, null: false
      t.string :comment_user_name, null: false

      t.timestamps
    end
  end
end
