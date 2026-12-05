param([string]$OutputPath = (Join-Path $PSScriptRoot '..\entry.png'))

$ErrorActionPreference = 'Stop'

# 以两倍分辨率绘制原创新闻插图，再缩小为参赛尺寸。
Add-Type -AssemblyName System.Drawing
$canvas = New-Object System.Drawing.Bitmap 2048,2048
$script:g = [System.Drawing.Graphics]::FromImage($canvas)
$g.ScaleTransform(2,2)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.Clear([System.Drawing.ColorTranslator]::FromHtml('#F4F0E7'))

function Color([string]$Hex) { return [System.Drawing.ColorTranslator]::FromHtml($Hex) }
function Brush([string]$Hex) { return New-Object System.Drawing.SolidBrush (Color $Hex) }
function Box($X,$Y,$W,$H,[string]$Fill) {
    $b = Brush $Fill
    $g.FillRectangle($b,[single]$X,[single]$Y,[single]$W,[single]$H)
    $b.Dispose()
}
function Oval($X,$Y,$W,$H,[string]$Fill) {
    $b = Brush $Fill
    $g.FillEllipse($b,[single]$X,[single]$Y,[single]$W,[single]$H)
    $b.Dispose()
}
function Line($X1,$Y1,$X2,$Y2,[string]$Ink,$Width=3) {
    $p = New-Object System.Drawing.Pen (Color $Ink),([single]$Width)
    $p.StartCap = $p.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $g.DrawLine($p,[single]$X1,[single]$Y1,[single]$X2,[single]$Y2)
    $p.Dispose()
}
function Polygon($Coordinates,[string]$Fill) {
    [System.Drawing.PointF[]]$points = for ($i=0; $i -lt $Coordinates.Count; $i+=2) {
        New-Object System.Drawing.PointF ([single]$Coordinates[$i]),([single]$Coordinates[$i+1])
    }
    $b = Brush $Fill
    $g.FillPolygon($b,$points)
    $b.Dispose()
}
function Arc($X,$Y,$W,$H,$Start,$Sweep,[string]$Ink,$Width=3) {
    $p = New-Object System.Drawing.Pen (Color $Ink),([single]$Width)
    $g.DrawArc($p,[single]$X,[single]$Y,[single]$W,[single]$H,[single]$Start,[single]$Sweep)
    $p.Dispose()
}
function Text([string]$Value,$X,$Y,$Size,[string]$Ink='#182F35',[string]$Weight='Regular',[string]$Family='Segoe UI',$MaxWidth=1000) {
    $font = New-Object System.Drawing.Font $Family,([single]$Size),([System.Drawing.FontStyle]::$Weight),([System.Drawing.GraphicsUnit]::Pixel)
    $b = Brush $Ink
    $format = [System.Drawing.StringFormat]::GenericTypographic.Clone()
    $format.FormatFlags = [System.Drawing.StringFormatFlags]::NoWrap
    $measure = $g.MeasureString($Value,$font,1000,$format)
    if ($measure.Width -gt $MaxWidth) { throw "文字超出可用宽度：$Value ($($measure.Width) > $MaxWidth)" }
    $g.DrawString($Value,$font,$b,[single]$X,[single]$Y,$format)
    $format.Dispose(); $b.Dispose(); $font.Dispose()
}
function Picture([string]$Name,$X,$Y) {
    $saved = $g.Save()
    $g.TranslateTransform([single]$X,[single]$Y)
    switch ($Name) {
        'rescue' {
            Oval 3 7 133 133 '#DCE9E5'
            $b = Brush '#E5A03B'
            $g.FillPie($b,[single]40,[single]12,[single]65,[single]60,[single]180,[single]180)
            $b.Dispose()
            Arc 40 12 65 60 180 180 '#182F35' 2
            Line 40 42 70 81 '#182F35' 1.6
            Line 105 42 70 81 '#182F35' 1.6
            Line 60 42 70 81 '#182F35' 1.2
            Line 85 42 70 81 '#182F35' 1.2
            Oval 66 78 9 9 '#182F35'
            Line 70 88 70 99 '#182F35' 3
            Line 65 91 76 91 '#182F35' 2
            Polygon @(16,105,64,105,55,116,26,116) '#176E75'
            Box 29 96 21 10 '#176E75'
            Line 42 96 42 86 '#182F35' 2
            Oval 84 103 16 16 '#D65B43'
            Oval 88 107 8 8 '#F6F3EA'
            foreach ($yy in @(123,132)) {
                for ($xx=4; $xx -lt 122; $xx+=26) { Arc $xx $yy 26 9 0 180 '#176E75' 2 }
            }
        }
        'chip' {
            Oval 0 7 138 132 '#D9E8DE'
            Oval 13 11 106 106 '#176E75'
            $savedClip = $g.Save()
            $path = New-Object System.Drawing.Drawing2D.GraphicsPath
            $path.AddEllipse([single]20,[single]18,[single]92,[single]92)
            $g.SetClip($path)
            for ($xx=23; $xx -lt 112; $xx+=23) {
                for ($yy=20; $yy -lt 110; $yy+=23) {
                    Box $xx $yy 18 18 '#B9D2B4'
                    Box ($xx+5) ($yy+5) 8 8 '#4F9290'
                }
            }
            $g.Restore($savedClip); $path.Dispose()
            Line 104 87 123 117 '#A6663B' 7
            Line 100 81 111 93 '#182F35' 4
            Polygon @(117,113,134,112,131,131,124,136) '#182F35'
            Polygon @(7,131,28,121,45,127,62,120,85,131,111,124,133,137,7,137) '#A6663B'
        }
        'winter' {
            Oval 0 6 138 133 '#DDE6EE'
            Box 38 73 71 56 '#476B84'
            Polygon @(28,76,74,36,120,76) '#182F35'
            Polygon @(38,71,74,41,110,71,109,78,74,49,39,79) '#F8F6EF'
            Box 51 88 16 20 '#E3AD45'
            Box 81 88 16 20 '#203B50'
            Box 71 111 13 18 '#203B50'
            Box 5 134 128 5 '#F8F6EF'
            Line 18 65 18 128 '#182F35' 4
            Line 7 73 30 73 '#182F35' 3
            Line 30 72 43 83 '#182F35' 1.5
            Line 43 83 38 93 '#182F35' 1.5
            Line 113 17 125 17 '#E3AD45' 3
            Line 113 22 125 22 '#476B84' 3
            foreach ($pt in @(@(36,25),@(91,17),@(120,53),@(15,48))) {
                Line ($pt[0]-3) $pt[1] ($pt[0]+3) $pt[1] '#FFFFFF' 2
                Line $pt[0] ($pt[1]-3) $pt[0] ($pt[1]+3) '#FFFFFF' 2
            }
        }
        'peace' {
            Oval 0 6 138 133 '#E1E6D4'
            Polygon @(62,12,87,15,99,33,120,39,105,58,96,79,79,95,65,119,57,93,44,73,29,48,40,24) '#B4C39B'
            Line 74 55 74 110 '#182F35' 3
            Box 40 32 68 37 '#F8F6EF'
            Text 'PEACE' 49 41 16 '#52704C' 'Bold' 'Segoe UI' 55
            foreach ($person in @(@(20,105),@(47,98),@(79,107),@(107,102))) {
                Oval $person[0] $person[1] 14 14 '#182F35'
                $bodyX = $person[0]-4; $bodyY = $person[1]+16
                $b = Brush '#52704C'
                $g.FillPie($b,[single]$bodyX,[single]$bodyY,[single]23,[single]37,[single]180,[single]180)
                $b.Dispose()
            }
            Line 49 123 72 97 '#182F35' 3
            Line 85 123 75 103 '#182F35' 3
        }
        'havana' {
            Oval 0 7 138 132 '#F1DFC9'
            Box 9 113 120 22 '#B9754D'
            Box 31 90 77 44 '#D3A37A'
            Box 50 74 40 56 '#D3A37A'
            $b = Brush '#B9754D'
            $g.FillPie($b,[single]50,[single]53,[single]40,[single]44,[single]180,[single]180)
            $b.Dispose()
            Box 65 50 10 10 '#B9754D'
            Line 70 43 70 53 '#182F35' 2
            foreach ($xx in @(37,51,66,81,96)) { Box $xx 101 4 27 '#F6F0E3' }
            Box 55 128 29 8 '#182F35'
            # 以带支撑杆、螺旋桨及浮筒的小型飞机示意民用飞行器。
            Line 33 29 100 29 '#182F35' 6
            Polygon @(31,28,25,15,32,15,41,28) '#182F35'
            Oval 68 19 21 12 '#182F35'
            Line 46 19 97 19 '#182F35' 4
            Line 57 20 66 29 '#182F35' 1.5
            Line 90 20 80 29 '#182F35' 1.5
            Line 103 17 103 39 '#182F35' 2
            Line 62 31 67 39 '#182F35' 1.5
            Line 87 31 83 39 '#182F35' 1.5
            Line 55 40 95 40 '#182F35' 3
            foreach ($paper in @(@(30,45),@(43,58),@(106,48),@(115,71))) {
                Polygon @($paper[0],$paper[1],($paper[0]+8),($paper[1]-2),($paper[0]+10),($paper[1]+8),($paper[0]+2),($paper[1]+10)) '#FFFFFF'
                Line ($paper[0]+3) ($paper[1]+3) ($paper[0]+6) ($paper[1]+2) '#B9754D' 1
            }
        }
        'curfew' {
            Oval 0 7 138 132 '#E3E0EE'
            Oval 16 14 96 96 '#645C7B'
            Oval 21 19 86 86 '#F8F6EF'
            for ($i=0; $i -lt 12; $i++) {
                $angle = $i * [Math]::PI/6
                Line (64+[Math]::Sin($angle)*35) (62-[Math]::Cos($angle)*35) (64+[Math]::Sin($angle)*39) (62-[Math]::Cos($angle)*39) '#645C7B' 2
            }
            Line 64 62 64 34 '#182F35' 4
            Line 64 62 64 43 '#182F35' 6
            Oval 60 58 8 8 '#182F35'
            Oval 108 10 24 24 '#D8A344'
            Oval 115 7 21 21 '#E3E0EE'
            Box 9 116 121 24 '#645C7B'
            Text '00:00 - 05:00' 18 118 16 '#FFFFFF' 'Bold' 'Segoe UI' 110
            Box 100 88 27 18 '#FFFFFF'
            Oval 109 92 10 10 '#C44943'
        }
    }
    $g.Restore($saved)
}

# 日期与版头是整张图的第一阅读层级。
Text 'WORLD NEWS / FRIDAY' 40 27 18 '#176E75' 'Bold'
Text '4 DECEMBER' 36 54 78 '#182F35' 'Bold' 'Georgia' 728
Text '2026' 802 69 57 '#176E75' 'Bold' 'Georgia' 192
Text 'Six stories. One day.' 40 153 24 '#596466'
Line 40 193 984 193 '#182F35' 2

$cards = @(
    @{X=40;Y=212;Region='GULF / STRAIT OF HORMUZ';Title=@('F-16 pilot','rescued');Body=@('Jet down near Hormuz;','cause still under investigation.');Source='AIR & SPACE FORCES';Icon='rescue';Accent='#176E75'},
    @{X=524;Y=212;Region='TECHNOLOGY / TAIWAN - U.S.';Title=@('TSMC: fifth U.S. fab','breaks ground');Body=@('Arizona expansion advances.','U.S. investment plan: $265bn.');Source='TSMC / REUTERS';Icon='chip';Accent='#176E75'},
    @{X=40;Y=462;Region='EUROPE / UKRAINE';Title=@('Winter crisis:','IRC sounds alarm');Body=@('Attacks leave homes cold;','aid group calls for support.');Source='INTERNATIONAL RESCUE COMMITTEE';Icon='winter';Accent='#476B84'},
    @{X=524;Y=462;Region='AFRICA / DR CONGO';Title=@('Goma marches','for peace');Body=@('Rallies mark one year since','DR Congo-Rwanda accord.');Source='AFRICANEWS';Icon='peace';Accent='#52704C'},
    @{X=40;Y=712;Region='CARIBBEAN / CUBA';Title=@('Leaflets dropped','over Havana');Body=@('Cuba condemns the flight;','plane later lands in Florida.');Source='CBC / REUTERS';Icon='havana';Accent='#AA653E'},
    @{X=524;Y=712;Region='ASIA / JAPAN';Title=@('U.S. troops face','new curfew');Body=@('Japan policy announced;','rules take effect 7 December.');Source='CNN';Icon='curfew';Accent='#645C7B'}
)

foreach ($card in $cards) {
    $x=$card.X; $y=$card.Y
    Box $x $y 460 232 '#FCFAF5'
    Box $x $y 4 232 $card.Accent
    Text $card.Region ($x+19) ($y+15) 14 $card.Accent 'Bold' 'Segoe UI' 420
    for ($i=0; $i -lt 2; $i++) { Text $card.Title[$i] ($x+19) ($y+42+37*$i) 31 '#182F35' 'Bold' 'Segoe UI' 292 }
    Picture $card.Icon ($x+305) ($y+38)
    for ($i=0; $i -lt 2; $i++) { Text $card.Body[$i] ($x+19) ($y+145+25*$i) 20 '#34494E' 'Regular' 'Segoe UI' 423 }
    Text $card.Source ($x+19) ($y+207) 12 '#6B7473' 'Bold' 'Segoe UI' 420
}

Line 40 967 984 967 '#B2B8AF' 1
Text '4 DEC 2026  /  EVENTS & REPORTS OF THE DAY' 40 981 13 '#596466' 'Bold'
Text 'Original illustration - sources named in each panel' 599 981 13 '#596466' 'Regular' 'Segoe UI' 390

$g.Dispose()
$result = New-Object System.Drawing.Bitmap 1024,1024
$resize = [System.Drawing.Graphics]::FromImage($result)
$resize.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$resize.DrawImage($canvas,0,0,1024,1024)
$resize.Dispose(); $canvas.Dispose()
$result.Save([IO.Path]::GetFullPath($OutputPath),[System.Drawing.Imaging.ImageFormat]::Png)
$result.Dispose()
Write-Output "已绘制：$([IO.Path]::GetFullPath($OutputPath))"
