# PowerShell script to create placeholder screenshots
Add-Type -AssemblyName System.Drawing

# Create main_page.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::White)
$font = New-Object System.Drawing.Font('Arial', 16)
$graphics.DrawString('Main Page - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('main_page.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create new_match.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::LightBlue)
$graphics.DrawString('New Match - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('new_match.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create light_theme.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::White)
$graphics.DrawString('Light Theme - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('light_theme.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create dark_theme.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::DarkGray)
$graphics.DrawString('Dark Theme - Double Fault Tennis App', $font, [System.Drawing.Brushes]::White, 50, 50)
$bmp.Save('dark_theme.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create scoring_interface.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::LightGreen)
$graphics.DrawString('Scoring Interface - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('scoring_interface.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create main_interface.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::LightYellow)
$graphics.DrawString('Main Interface - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('main_interface.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create score_display.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::LightCyan)
$graphics.DrawString('Score Display - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('score_display.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create server_info.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::LightPink)
$graphics.DrawString('Server Information - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('server_info.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create settings_page.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::Lavender)
$graphics.DrawString('Settings Page - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('settings_page.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create mobile_view.png
$bmp = New-Object System.Drawing.Bitmap 400, 800
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::LightSteelBlue)
$graphics.DrawString('Mobile View - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('mobile_view.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

# Create completed_match.png
$bmp = New-Object System.Drawing.Bitmap 800, 600
$graphics = [System.Drawing.Graphics]::FromImage($bmp)
$graphics.Clear([System.Drawing.Color]::Gold)
$graphics.DrawString('Completed Match - Double Fault Tennis App', $font, [System.Drawing.Brushes]::Black, 50, 50)
$bmp.Save('completed_match.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bmp.Dispose()

Write-Host "All screenshot placeholders created successfully!"
