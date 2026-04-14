class Match < ApplicationRecord
  validates :player1_score, :player2_score, presence: true
  validates :player1_games, :player2_games, :player1_sets, :player2_sets, numericality: { greater_than_or_equal_to: 0 }
  validates :match_status, inclusion: { in: ['in_progress', 'completed', 'paused'] }
  validates :current_server, inclusion: { in: ['player1', 'player2'] }
  validates :serving_side, inclusion: { in: ['left', 'right'] }

  def self.current_match
    order(created_at: :desc).first || create_default_match
  end

  def self.create_default_match
    create(
      player1_score: '0',
      player2_score: '0',
      player1_games: 0,
      player2_games: 0,
      player1_sets: 0,
      player2_sets: 0,
      current_server: 'player1',
      serving_side: 'right',
      match_status: 'in_progress'
    )
  end

  def update_score(player)
    case player
    when 'player1'
      increment_player_score(1)
    when 'player2'
      increment_player_score(2)
    end
  end

  def reset_match
    update!(
      player1_score: '0',
      player2_score: '0',
      player1_games: 0,
      player2_games: 0,
      player1_sets: 0,
      player2_sets: 0,
      current_server: 'player1',
      serving_side: 'right',
      match_status: 'in_progress'
    )
  end

  def new_game
    update!(
      player1_score: '0',
      player2_score: '0',
      serving_side: serving_side == 'right' ? 'left' : 'right'
    )
  end

  def display_score
    "#{player1_score} - #{player2_score}"
  end

  def display_games
    "#{player1_games} - #{player2_games}"
  end

  def display_sets
    "#{player1_sets} - #{player2_sets}"
  end

  def winner
    return nil unless match_status == 'completed'
    player1_sets > player2_sets ? 'Player 1' : 'Player 2'
  end

  private

  def increment_player_score(player_num)
    current_score = player_num == 1 ? player1_score : player2_score
    new_score = calculate_next_score(current_score)
    
    if player_num == 1
      self.player1_score = new_score
    else
      self.player2_score = new_score
    end

    check_game_winner(player_num)
    save!
  end

  def calculate_next_score(current_score)
    case current_score
    when '0'
      '15'
    when '15'
      '30'
    when '30'
      '40'
    when '40'
      if opponent_has_40?
        'AD'  # Advantage
      else
        'game'  # Game won
      end
    when 'AD'
      'game'  # Game won from advantage
    else
      current_score
    end
  end

  def opponent_has_40?
    player1_score == '40' && player2_score == '40'
  end

  def check_game_winner(player_num)
    if player_num == 1 && player1_score == 'game'
      award_game_to_player(1)
    elsif player_num == 2 && player2_score == 'game'
      award_game_to_player(2)
    elsif player1_score == 'AD' && player2_score == '40'
      # Player 1 has advantage, opponent scores
      self.player1_score = '40'
      self.player2_score = '40'
    elsif player2_score == 'AD' && player1_score == '40'
      # Player 2 has advantage, opponent scores
      self.player1_score = '40'
      self.player2_score = '40'
    end
  end

  def award_game_to_player(player_num)
    if player_num == 1
      self.player1_games += 1
      self.player1_score = '0'
      self.player2_score = '0'
    else
      self.player2_games += 1
      self.player1_score = '0'
      self.player2_score = '0'
    end

    check_set_winner
    check_match_winner
  end

  def check_set_winner
    games_needed = 6
    games_margin = 2

    if player1_games >= games_needed && player1_games - player2_games >= games_margin
      self.player1_sets += 1
      self.player1_games = 0
      self.player2_games = 0
    elsif player2_games >= games_needed && player2_games - player1_games >= games_margin
      self.player2_sets += 1
      self.player1_games = 0
      self.player2_games = 0
    end
  end

  def check_match_winner
    sets_needed = 2  # Best of 3 sets

    if player1_sets >= sets_needed || player2_sets >= sets_needed
      self.match_status = 'completed'
    end
  end
end
