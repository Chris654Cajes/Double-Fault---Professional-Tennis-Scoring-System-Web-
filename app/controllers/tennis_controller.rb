class TennisController < ApplicationController
  def index
    @match = Match.current_match
  end

  def update_score
    @match = Match.current_match
    player = params[:player]
    
    if @match.match_status == 'completed'
      redirect_to tennis_path, alert: 'Match is already completed. Start a new match.'
      return
    end

    @match.update_score(player)
    
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to tennis_path }
      format.json { render json: { 
        score: @match.display_score,
        games: @match.display_games,
        sets: @match.display_sets,
        status: @match.match_status,
        winner: @match.winner
      }}
    end
  end

  def reset_match
    @match = Match.current_match
    @match.reset_match
    
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to tennis_path, notice: 'Match has been reset.' }
      format.json { render json: { message: 'Match reset successfully' }}
    end
  end

  def new_game
    @match = Match.current_match
    
    if @match.match_status == 'completed'
      redirect_to tennis_path, alert: 'Cannot start new game in completed match.'
      return
    end

    @match.new_game
    
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to tennis_path, notice: 'New game started.' }
      format.json { render json: { message: 'New game started successfully' }}
    end
  end
end
