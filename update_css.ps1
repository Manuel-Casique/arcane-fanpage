$lines = Get-Content .\style.css -Raw

$pattern1 = '(?ms)#group-7-2121-60.*?#diseo-sin-ttulo-5-photoroom-2-2091-19 \{.*?background-repeat: no-repeat;\r?\n\}'
$replacement1 = @"
#fondo-galeria {
    position: absolute;
    left: 0;
    top: 2619px;
    width: 402px;
    height: 1124px;
    background-image: url('images/FONDO GALERIA.png');
    background-size: 100% 100%;
    background-position: center;
    background-repeat: no-repeat;
    z-index: 1;
}
"@

$pattern2 = '(?ms)#on-twitter_x__credits_-0homi_-1-2163-45.*?#image-4-2144-31 \{.*?background-repeat: no-repeat;\r?\n\}'
$replacement2 = @"
#galeria-fotos {
    position: absolute;
    left: 23px;
    top: 2980px;
    width: 355px;
    height: 607px;
    background-image: url('images/GALERIA.png');
    background-size: 100% 100%;
    background-position: center;
    background-repeat: no-repeat;
    z-index: 2;
}
"@

$lines = $lines -replace $pattern1, $replacement1
$lines = $lines -replace $pattern2, $replacement2
$lines | Set-Content .\style.css
