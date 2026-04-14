class SettingsController < ApplicationController
  def index
    @current_theme = cookies[:theme] || 'light'
  end

  def update_theme
    theme = params[:theme]
    valid_themes = ['light', 'dark']
    
    if valid_themes.include?(theme)
      cookies[:theme] = { value: theme, expires: 1.year.from_now }
      
      respond_to do |format|
        format.turbo_stream { render :update_theme }
        format.html { redirect_to settings_path, notice: "Theme changed to #{theme}." }
        format.json { render json: { theme: theme, message: "Theme updated successfully" }}
      end
    else
      respond_to do |format|
        format.html { redirect_to settings_path, alert: "Invalid theme selection." }
        format.json { render json: { error: "Invalid theme" }, status: :unprocessable_entity }
      end
    end
  end
end
