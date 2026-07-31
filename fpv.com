const char index_html[] PROGMEM = R"rawliteral(
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ESP32 Flycam</title>

<style>
body{
    background:#111;
    color:white;
    font-family:Arial;
    text-align:center;
}
button{
    width:120px;
    height:50px;
    margin:8px;
    font-size:18px;
    border:none;
    border-radius:10px;
    background:#00bcd4;
    color:white;
}
input[type=range]{
    width:300px;
}
</style>

</head>

<body>

<h1>🚁 ESP32 Flycam</h1>

<h2>Motor</h2>

<button onclick="send('m1?value=1200')">Motor 1</button>
<button onclick="send('m2?value=1200')">Motor 2</button><br>

<button onclick="send('m3?value=1200')">Motor 3</button>
<button onclick="send('m4?value=1200')">Motor 4</button>

<h2>Throttle</h2>

<input type="range" min="1000" max="2000" value="1000"
oninput="document.getElementById('v').innerHTML=this.value;
send('throttle?value='+this.value)">

<h2 id="v">1000</h2>

<br>

<button onclick="send('arm')">ARM</button>
<button onclick="send('stop')">STOP</button>

<script>

function send(url){
    fetch('/'+url);
}

</script>

</body>
</html>
)rawliteral";
