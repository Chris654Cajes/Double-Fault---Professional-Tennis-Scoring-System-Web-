# PowerShell script to create screenshots that match the actual Rails app UI
Add-Type -AssemblyName System.Drawing

# Helper function to create tennis-themed screenshot
function Create-TennisScreenshot {
    param(
        [string]$FileName,
        [string]$Title,
        [string]$BgColor,
        [string]$TextColor = "Black"
    )
    
    $bmp = New-Object System.Drawing.Bitmap 800, 600
    $graphics = [System.Drawing.Graphics]::FromImage($bmp)
    
    # Set background color (tennis court green or white)
    $graphics.Clear([System.Drawing.Color]::$BgColor)
    
    # Add tennis court lines
    $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 2)
    if ($BgColor -eq "Green") {
        # Draw court lines
        $graphics.DrawLine($pen, 50, 100, 750, 100)  # Top line
        $graphics.DrawLine($pen, 50, 500, 750, 500)  # Bottom line
        $graphics.DrawLine($pen, 400, 100, 400, 500) # Center line
        $graphics.DrawLine($pen, 50, 300, 150, 100)   # Left diagonal
        $graphics.DrawLine($pen, 750, 300, 650, 100)  # Right diagonal
        $graphics.DrawLine($pen, 50, 300, 150, 500)   # Left diagonal bottom
        $graphics.DrawLine($pen, 750, 300, 650, 500)  # Right diagonal bottom
    }
    
    # Add title
    $font = New-Object System.Drawing.Font('Arial', 20, [System.Drawing.FontStyle]::Bold)
    $brush = if ($TextColor -eq "Black") { [System.Drawing.Brushes]::Black } else { [System.Drawing.Brushes]::White }
    $graphics.DrawString($Title, $font, $brush, 50, 30)
    
    # Add score display mockup
    $scoreFont = New-Object System.Drawing.Font('Arial', 48, [System.Drawing.FontStyle]::Bold)
    $graphics.DrawString("Player 1: 3", $scoreFont, $brush, 100, 200)
    $graphics.DrawString("Player 2: 2", $scoreFont, $brush, 500, 200)
    
    # Add buttons mockup
    $buttonFont = New-Object System.Drawing.Font('Arial', 14)
    $buttonBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(34, 197, 94)) # Green button color
    $graphics.FillRectangle($buttonBrush, 100, 400, 120, 40)
    $graphics.DrawString("Player 1 +1", $buttonFont, [System.Drawing.Brushes]::White, 130, 410)
    
    $graphics.FillRectangle($buttonBrush, 580, 400, 120, 40)
    $graphics.DrawString("Player 2 +1", $buttonFont, [System.Drawing.Brushes]::White, 610, 410)
    
    # Add tennis ball icon
    $ballBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::Yellow)
    $graphics.FillEllipse($ballBrush, 380, 280, 40, 40)
    
    $bmp.Save($FileName, [System.Drawing.Imaging.ImageFormat]::Png)
    $graphics.Dispose()
    $bmp.Dispose()
}

# Create main_page.png - Tennis court green background
Create-TennisScreenshot -FileName "main_page.png" -Title "Double Fault - Main Page" -BgColor "Green" -TextColor "White"

# Create new_match.png - Light background with green elements
Create-TennisScreenshot -FileName "new_match.png" -Title "New Match Started" -BgColor "White" -TextColor "Black"

# Create light_theme.png - White background
Create-TennisScreenshot -FileName "light_theme.png" -Title "Light Theme" -BgColor "White" -TextColor "Black"

# Create dark_theme.png - Dark gray background
Create-TennisScreenshot -FileName "dark_theme.png" -Title "Dark Theme" -BgColor "DarkGray" -TextColor "White"

# Create main_interface.png - Tennis court green
Create-TennisScreenshot -FileName "main_interface.png" -Title "Main Interface" -BgColor "Green" -TextColor "White"

# Create score_display.png - Close-up of score area
Create-TennisScreenshot -FileName "score_display.png" -Title "Score Display" -BgColor "Green" -TextColor "White"

# Create server_info.png - Server information
Create-TennisScreenshot -FileName "server_info.png" -Title "Server Information" -BgColor "LightGreen" -TextColor "Black"

# Create mobile_view.png - Portrait orientation
$bmp = New-Object System.Drawing.Bitmap 400, 800
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::Green)
$font = New-Object System.Drawing.Font('Arial', 16, [System.Drawing.FontStyle]::Bold)
$graphics.DrawString("Mobile View", $font, [System.Drawing.Brushes]::White, 50, 50)
$graphics.DrawString("Double Fault", $font, [System.Drawing.Brushes]::White, 50, 100)
$bmp.Save('mobile_view.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

Write-Host "Rails app-themed screenshots created successfully!"
