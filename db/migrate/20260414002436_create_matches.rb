class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.string :player1_score
      t.string :player2_score
      t.integer :player1_games
      t.integer :player2_games
      t.integer :player1_sets
      t.integer :player2_sets
      t.string :current_server
      t.string :serving_side
      t.string :match_status

      t.timestamps
    end
  end
end
