# Servidor local para probar "Cuadra" en este ordenador.
# Se cierra al cerrar esta ventana.
$root = [IO.Path]::GetFullPath((Split-Path -Parent $MyInvocation.MyCommand.Path))
$port = 8765
$url  = "http://localhost:$port/"
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add($url)
try { $l.Start() } catch {
  Write-Host "La aplicacion ya parece estar abierta en $url"
  Start-Process $url; Start-Sleep -Seconds 3; exit
}
$mime = @{ '.html'='text/html; charset=utf-8'; '.js'='text/javascript; charset=utf-8'; '.json'='application/json'; '.webmanifest'='application/manifest+json'; '.png'='image/png'; '.svg'='image/svg+xml'; '.css'='text/css'; '.wasm'='application/wasm'; '.md'='text/plain; charset=utf-8' }
Write-Host ""
Write-Host "  Cuadra funcionando en $url"
Write-Host "  Deje esta ventana abierta mientras usa la aplicacion. Cierrela para detenerla."
Write-Host ""
Start-Process $url
while ($l.IsListening) {
  try {
    $c = $l.GetContext()
    $p = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath.TrimStart('/'))
    if ($p -eq '') { $p = 'index.html' }
    $f = [IO.Path]::GetFullPath((Join-Path $root $p))
    if ($f.StartsWith($root) -and (Test-Path -LiteralPath $f -PathType Leaf)) {
      $b = [IO.File]::ReadAllBytes($f)
      $e = [IO.Path]::GetExtension($f).ToLower()
      if ($mime.ContainsKey($e)) { $c.Response.ContentType = $mime[$e] } else { $c.Response.ContentType = 'application/octet-stream' }
      $c.Response.Headers.Add('Cache-Control','no-cache')
      $c.Response.ContentLength64 = $b.Length
      $c.Response.OutputStream.Write($b, 0, $b.Length)
    } else { $c.Response.StatusCode = 404 }
    $c.Response.Close()
  } catch { }
}
