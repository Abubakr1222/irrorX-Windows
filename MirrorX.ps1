# MirrorX - Uzbek quick launcher for UxPlay Desktop (AirPlay receiver)
# Requires Windows PowerShell 5.1+ and Windows 10/11 x64.
$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase
Add-Type -AssemblyName System.Windows.Forms

[xml]$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="MirrorX" Height="760" Width="1120" MinHeight="680" MinWidth="980"
        WindowStartupLocation="CenterScreen" Background="#0B1020" Foreground="#F3F5FA"
        FontFamily="Segoe UI" ResizeMode="CanResizeWithGrip">
  <Window.Resources>
    <Style x:Key="ActionButton" TargetType="Button">
      <Setter Property="Foreground" Value="#FFFFFF"/>
      <Setter Property="FontSize" Value="14"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Padding" Value="20,13"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="ButtonBorder" Background="{TemplateBinding Background}" CornerRadius="11" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="ButtonBorder" Property="Opacity" Value="0.88"/></Trigger>
              <Trigger Property="IsPressed" Value="True"><Setter TargetName="ButtonBorder" Property="Opacity" Value="0.72"/></Trigger>
              <Trigger Property="IsEnabled" Value="False"><Setter TargetName="ButtonBorder" Property="Opacity" Value="0.42"/></Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
    <Style x:Key="SecondaryButton" TargetType="Button" BasedOn="{StaticResource ActionButton}">
      <Setter Property="Background" Value="#222B40"/>
      <Setter Property="Foreground" Value="#E6ECF7"/>
    </Style>
  </Window.Resources>
  <Grid Margin="28">
    <Grid.RowDefinitions>
      <RowDefinition Height="68"/>
      <RowDefinition Height="*"/>
      <RowDefinition Height="32"/>
    </Grid.RowDefinitions>

    <Grid Grid.Row="0" Margin="0,0,0,18">
      <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
      <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
        <Border Width="42" Height="42" CornerRadius="13" Background="#6C5CE7" Margin="0,0,12,0">
          <TextBlock Text="M" FontSize="24" FontWeight="Bold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="White"/>
        </Border>
        <StackPanel VerticalAlignment="Center">
          <TextBlock Text="MirrorX" FontSize="24" FontWeight="Bold" Foreground="#F7F8FC"/>
          <TextBlock Text="IPHONE SCREEN • WINDOWS RECEIVER" FontSize="10" FontWeight="SemiBold" Foreground="#8995AD"/>
        </StackPanel>
      </StackPanel>
      <Border Grid.Column="1" Background="#172238" BorderBrush="#2A3851" BorderThickness="1" CornerRadius="20" Padding="14,8" VerticalAlignment="Center">
        <StackPanel Orientation="Horizontal">
          <Ellipse Width="7" Height="7" Fill="#48D6A0" Margin="0,0,8,0" VerticalAlignment="Center"/>
          <TextBlock Text="LOCAL AIRPLAY" FontSize="10" FontWeight="Bold" Foreground="#AFC0D9" VerticalAlignment="Center"/>
        </StackPanel>
      </Border>
    </Grid>

    <Grid Grid.Row="1">
      <Grid.ColumnDefinitions><ColumnDefinition Width="1.08*"/><ColumnDefinition Width="0.92*"/></Grid.ColumnDefinitions>
      <Border Grid.Column="0" Background="#121B2D" BorderBrush="#26344D" BorderThickness="1" CornerRadius="22" Padding="28" Margin="0,0,12,0">
        <StackPanel>
          <TextBlock Text="iPhone ekranini" FontSize="34" FontWeight="Bold" Foreground="#F7F8FC"/>
          <TextBlock Text="kompyuterda ko'ring." FontSize="34" FontWeight="Bold" Foreground="#A99CFF" Margin="0,-2,0,12"/>
          <TextBlock Text="Telefoningizdagi tasvirni Windows ekraniga uzating. Boshqarish iPhone'ning o'zida qoladi." FontSize="14" Foreground="#AAB5C9" TextWrapping="Wrap" LineHeight="22" Margin="0,0,0,24"/>

          <Border Background="#0D1525" BorderBrush="#273650" BorderThickness="1" CornerRadius="13" Padding="14" Margin="0,0,0,22">
            <StackPanel Orientation="Horizontal">
              <Ellipse x:Name="StatusDot" Width="10" Height="10" Fill="#F1B95B" VerticalAlignment="Center" Margin="0,0,10,0"/>
              <StackPanel>
                <TextBlock Text="HOLAT" FontSize="9" FontWeight="Bold" Foreground="#7686A2"/>
                <TextBlock x:Name="StatusText" Text="Qabul qiluvchi hali o'rnatilmagan" FontSize="13" FontWeight="SemiBold" Foreground="#E8EDF7" Margin="0,2,0,0"/>
              </StackPanel>
            </StackPanel>
          </Border>

          <Button x:Name="OpenReceiverButton" Content="Qabul qiluvchini ochish  →" Background="#6C5CE7" Style="{StaticResource ActionButton}" HorizontalAlignment="Stretch" Margin="0,0,0,10"/>
          <Button x:Name="InstallReceiverButton" Content="Qabul qiluvchini o'rnatish" Background="#222B40" Style="{StaticResource SecondaryButton}" HorizontalAlignment="Stretch" Margin="0,0,0,10"/>
          <Button x:Name="StopReceiverButton" Content="Qabul qiluvchini yopish" Background="#222B40" Style="{StaticResource SecondaryButton}" HorizontalAlignment="Stretch"/>

          <TextBlock Text="Qabul qiluvchi ochilgach, uning ichida 'Start AirPlay Server' tugmasini bosing. So'ng iPhone'dan ulaning." TextWrapping="Wrap" Foreground="#8795AE" FontSize="12" LineHeight="19" Margin="0,20,0,0"/>
        </StackPanel>
      </Border>

      <Border Grid.Column="1" Background="#121B2D" BorderBrush="#26344D" BorderThickness="1" CornerRadius="22" Padding="25" Margin="12,0,0,0">
        <StackPanel>
          <TextBlock Text="3 qadamda ulaning" FontSize="21" FontWeight="Bold" Foreground="#F7F8FC" Margin="0,0,0,5"/>
          <TextBlock Text="iPhone 7 va iOS 15 uchun" FontSize="12" Foreground="#8997B0" Margin="0,0,0,21"/>

          <Grid Margin="0,0,0,16">
            <Grid.ColumnDefinitions><ColumnDefinition Width="42"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
            <Border Width="32" Height="32" CornerRadius="10" Background="#29234D" VerticalAlignment="Top"><TextBlock Text="1" Foreground="#B8AEFF" FontSize="15" FontWeight="Bold" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
            <StackPanel Grid.Column="1">
              <TextBlock Text="Kompyuterda serverni yoqing" FontSize="14" FontWeight="SemiBold" Foreground="#E9EDF7"/>
              <TextBlock Text="Qabul qiluvchi oynasida Start AirPlay Server tugmasini bosing." FontSize="12" Foreground="#9AA8BF" TextWrapping="Wrap" Margin="0,4,0,0" LineHeight="18"/>
            </StackPanel>
          </Grid>
          <Border Height="1" Background="#26344D" Margin="42,0,0,16"/>

          <Grid Margin="0,0,0,16">
            <Grid.ColumnDefinitions><ColumnDefinition Width="42"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
            <Border Width="32" Height="32" CornerRadius="10" Background="#183C3A" VerticalAlignment="Top"><TextBlock Text="2" Foreground="#78DCC0" FontSize="15" FontWeight="Bold" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
            <StackPanel Grid.Column="1">
              <TextBlock Text="iPhone'da Повтор экрана" FontSize="14" FontWeight="SemiBold" Foreground="#E9EDF7"/>
              <TextBlock Text="Pastdan yuqoriga suring → Повтор экрана tugmasini bosing." FontSize="12" Foreground="#9AA8BF" TextWrapping="Wrap" Margin="0,4,0,0" LineHeight="18"/>
            </StackPanel>
          </Grid>
          <Border Height="1" Background="#26344D" Margin="42,0,0,16"/>

          <Grid Margin="0,0,0,20">
            <Grid.ColumnDefinitions><ColumnDefinition Width="42"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
            <Border Width="32" Height="32" CornerRadius="10" Background="#3A2B1D" VerticalAlignment="Top"><TextBlock Text="3" Foreground="#F3BF7A" FontSize="15" FontWeight="Bold" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
            <StackPanel Grid.Column="1">
              <TextBlock Text="UxPlay Windows'ni tanlang" FontSize="14" FontWeight="SemiBold" Foreground="#E9EDF7"/>
              <TextBlock Text="Ro'yxatdan UxPlay Windows qurilmasini tanlang. Ekran kompyuterda chiqadi." FontSize="12" Foreground="#9AA8BF" TextWrapping="Wrap" Margin="0,4,0,0" LineHeight="18"/>
            </StackPanel>
          </Grid>

          <Border Background="#0D1525" BorderBrush="#273650" BorderThickness="1" CornerRadius="13" Padding="15">
            <StackPanel>
              <TextBlock Text="RAVONLIK UCHUN TAVSIYA" FontSize="10" FontWeight="Bold" Foreground="#A99CFF"/>
              <TextBlock Text="UxPlay sozlamalarida Low Latency &amp; Gaming profilini tanlang. Kompyuter Ethernet kabelda, iPhone esa shu routerning 5 GHz Wi-Fi tarmog'ida bo'lsa, odatda yaxshiroq natija beradi." FontSize="12" Foreground="#AAB5C9" TextWrapping="Wrap" Margin="0,7,0,0" LineHeight="18"/>
            </StackPanel>
          </Border>
        </StackPanel>
      </Border>
    </Grid>

    <Grid Grid.Row="2" Margin="2,13,2,0">
      <TextBlock Text="MirrorX 0.1  •  Qabul qiluvchi dvijok: UxPlay Desktop (GPL-3.0)" FontSize="10" Foreground="#64728B" VerticalAlignment="Center"/>
      <TextBlock Grid.Column="1" Text="Wi-Fi orqali uzatish • Kechikish tarmoqqa bog'liq" FontSize="10" Foreground="#64728B" HorizontalAlignment="Right" VerticalAlignment="Center"/>
    </Grid>
  </Grid>
</Window>
'@

$reader = New-Object System.Xml.XmlNodeReader $xaml
$window = [Windows.Markup.XamlReader]::Load($reader)

$statusText = $window.FindName('StatusText')
$statusDot = $window.FindName('StatusDot')
$openButton = $window.FindName('OpenReceiverButton')
$installButton = $window.FindName('InstallReceiverButton')
$stopButton = $window.FindName('StopReceiverButton')

function Get-UxPlayPath {
    $candidates = @()
    if ($env:ProgramFiles) {
        $candidates += (Join-Path $env:ProgramFiles 'UxPlayDesktop\UxPlayDesktop.exe')
    }
    $programFilesX86 = [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
    if ($programFilesX86) {
        $candidates += (Join-Path $programFilesX86 'UxPlayDesktop\UxPlayDesktop.exe')
    }
    if ($env:LOCALAPPDATA) {
        $candidates += (Join-Path $env:LOCALAPPDATA 'Programs\UxPlayDesktop\UxPlayDesktop.exe')
    }

    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate) {
            return $candidate
        }
    }

    return $null
}

function Set-MirrorStatus {
    param(
        [string]$Message,
        [string]$Color = '#F1B95B'
    )

    $statusText.Text = $Message
    $statusDot.Fill = [System.Windows.Media.BrushConverter]::new().ConvertFromString($Color)
}

function Update-MirrorStatus {
    $receiverPath = Get-UxPlayPath

    if ($receiverPath) {
        Set-MirrorStatus "Qabul qiluvchi o'rnatilgan - ishga tushirishga tayyor" '#48D6A0'
        $installButton.Content = "Qayta o'rnatish / yangilash"
        $openButton.IsEnabled = $true
    }
    else {
        Set-MirrorStatus "Qabul qiluvchi hali o'rnatilmagan" '#F1B95B'
        $installButton.Content = "Qabul qiluvchini o'rnatish"
        $openButton.IsEnabled = $false
    }
}

# Event handlers are declared separately and attached as delegates.
$openHandler = {
    try {
        $receiverPath = Get-UxPlayPath
        if (-not $receiverPath) {
            [System.Windows.MessageBox]::Show("Avval 'Qabul qiluvchini o'rnatish' tugmasini bosing.", 'MirrorX', [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information) | Out-Null
            return
        }

        Set-MirrorStatus "UxPlay Desktop ishga tushirilmoqda..." '#A99CFF'
        Start-Process -FilePath $receiverPath
        Set-MirrorStatus "UxPlay ochildi - ichidan Start AirPlay Server ni bosing" '#48D6A0'
    }
    catch {
        Set-MirrorStatus "Dastur ochilmadi" '#F07178'
        [System.Windows.MessageBox]::Show($_.Exception.Message, 'MirrorX xatoligi', [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error) | Out-Null
    }
}.GetNewClosure()
$openButton.Add_Click([System.Windows.RoutedEventHandler]$openHandler)

$installHandler = {
    $installButton.IsEnabled = $false
    $openButton.IsEnabled = $false
    $tempInstaller = Join-Path $env:TEMP 'UxPlayDesktop-Setup-x64.exe'

    try {
        Set-MirrorStatus "Rasmiy o'rnatuvchi topilmoqda..." '#A99CFF'
        [System.Windows.Forms.Application]::DoEvents()
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        $release = Invoke-RestMethod -Uri 'https://api.github.com/repos/jorjanion/uxplay-desktop/releases/latest' -Headers @{ 'User-Agent' = 'MirrorX-Setup' }
        $asset = $release.assets | Where-Object { $_.name -eq 'UxPlayDesktop-Setup-x64.exe' } | Select-Object -First 1

        if (-not $asset) {
            throw 'Rasmiy x64 o''rnatuvchi fayl topilmadi.'
        }
        if (-not $asset.digest -or -not $asset.digest.StartsWith('sha256:')) {
            throw 'GitHub SHA-256 tekshiruv qiymati mavjud emas.'
        }

        Set-MirrorStatus "O'rnatuvchi yuklanmoqda..." '#A99CFF'
        [System.Windows.Forms.Application]::DoEvents()
        Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $tempInstaller -UseBasicParsing

        Set-MirrorStatus "Yuklangan fayl tekshirilmoqda..." '#A99CFF'
        [System.Windows.Forms.Application]::DoEvents()
        $actualHash = (Get-FileHash -LiteralPath $tempInstaller -Algorithm SHA256).Hash.ToLowerInvariant()
        $expectedHash = ($asset.digest -replace '^sha256:', '').ToLowerInvariant()

        if ($actualHash -ne $expectedHash) {
            throw 'SHA-256 tekshiruvi muvaffaqiyatsiz. Fayl ishga tushirilmadi.'
        }

        Set-MirrorStatus "O'rnatish oynasi ochilmoqda. Windows ruxsat so'rashi mumkin." '#F1B95B'
        [System.Windows.Forms.Application]::DoEvents()
        Start-Process -FilePath $tempInstaller -Wait
        Start-Sleep -Seconds 2

        $receiverPath = Get-UxPlayPath
        if ($receiverPath) {
            Set-MirrorStatus "O'rnatildi - qabul qiluvchi ochilmoqda..." '#48D6A0'
            Start-Process -FilePath $receiverPath
        }
        else {
            Set-MirrorStatus "O'rnatish yakunlandi. UxPlay Desktop Start menyusida bo'lishi kerak." '#F1B95B'
            [System.Windows.MessageBox]::Show("O'rnatish oynasi yopildi. UxPlay Desktop dasturini Start menyusidan oching.", 'MirrorX', [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information) | Out-Null
        }
    }
    catch {
        Set-MirrorStatus "O'rnatish amalga oshmadi" '#F07178'
        $details = "O'rnatish amalga oshmadi: " + $_.Exception.Message
        [System.Windows.MessageBox]::Show($details, 'MirrorX xatoligi', [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error) | Out-Null
    }
    finally {
        if (Test-Path -LiteralPath $tempInstaller) {
            Remove-Item -LiteralPath $tempInstaller -Force -ErrorAction SilentlyContinue
        }
        $installButton.IsEnabled = $true
        Update-MirrorStatus
    }
}.GetNewClosure()
$installButton.Add_Click([System.Windows.RoutedEventHandler]$installHandler)

$stopHandler = {
    try {
        $receiver = Get-Process -Name 'UxPlayDesktop' -ErrorAction SilentlyContinue
        if ($receiver) {
            $receiver | Stop-Process -Force
            Set-MirrorStatus "Qabul qiluvchi yopildi" '#F1B95B'
        }
        else {
            Set-MirrorStatus "Qabul qiluvchi hozir ishlamayapti" '#8997B0'
        }
    }
    catch {
        [System.Windows.MessageBox]::Show($_.Exception.Message, 'MirrorX xatoligi', [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error) | Out-Null
    }
}.GetNewClosure()
$stopButton.Add_Click([System.Windows.RoutedEventHandler]$stopHandler)

Update-MirrorStatus
$null = $window.ShowDialog()
