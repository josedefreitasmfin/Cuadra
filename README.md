# Cuadra · Las cuentas de casa, en orden

Aplicación web de finanzas familiares: ingresos, gastos, gastos fijos mensuales, presupuestos por categoría, objetivo de ahorro, análisis anual con gráficos y control de la despensa a partir de la foto de los tickets de compra.

La lectura de tickets se hace **en el propio dispositivo** (motor de reconocimiento de texto Tesseract incluido en la carpeta `tess/`), sin enviar la imagen a ningún servicio y sin coste. Las correcciones de nombres y categorías se recuerdan para los siguientes tickets.

## Probar en el ordenador (Windows)

1. Doble clic en **`Abrir Cuadra.bat`**.
2. Se abre una ventana negra (el servidor local) y el navegador en `http://localhost:8765`.
3. Deje la ventana negra abierta mientras usa la aplicación; ciérrela para detenerla.

> No funciona abriendo `index.html` con doble clic: el lector de tickets necesita servirse desde un servidor (local o GitHub Pages).

Alternativa con Python: `python -m http.server 8765` dentro de esta carpeta y abrir `http://localhost:8765`.

## Publicar en GitHub Pages (para usarla en el móvil)

1. Cree un repositorio nuevo en GitHub (por ejemplo `cuadra`) y suba **todo el contenido** de esta carpeta, incluida `tess/`.
2. En el repositorio: **Settings → Pages → Build and deployment → Source: Deploy from a branch**, rama `main`, carpeta `/ (root)`.
3. En uno o dos minutos estará en `https://<usuario>.github.io/cuadra/`.
4. En el móvil, abra esa dirección y use **«Añadir a pantalla de inicio»**: queda instalada como una aplicación, con icono propio.

## Usar Cuadra en pareja (dos móviles)

Mientras no haya sincronización en la nube, cada dispositivo guarda sus propios datos. Para hacer el cuadre de fin de mes:

1. Los dos configuran la **misma unidad familiar** (mismos nombres) en **Configuración → Unidad familiar**.
2. Cada uno registra en su móvil los gastos que paga.
3. A final de mes, uno de los dos va a **Configuración → Exportar copia de seguridad** y envía el archivo `.json` al otro (por WhatsApp, correo…).
4. El otro va a **Configuración → Combinar con otro dispositivo** y elige ese archivo. Se añaden los movimientos que falten, sin duplicar, y el **Cuadre** muestra quién transfiere cuánto a quién.

## Exportar

En **Configuración → Exportar**: informe mensual en PDF (se abre el diálogo de impresión; elija «Guardar como PDF») y todos los datos en Excel.

## Dónde se guardan los datos

En el almacenamiento del navegador de cada dispositivo (no en ningún servidor). Por eso:

- Los datos del ordenador (`localhost`) y los del móvil (GitHub Pages) son independientes.
- Use **Movimientos → Copia de seguridad → Exportar copia** para guardar un archivo `.json`, e **Importar copia** para recuperarlo o pasarlo a otro dispositivo.
- Borrar los datos de navegación del navegador borra también los datos de la aplicación.

## Secciones

- **Resumen**: ahorro previsto al cierre del mes, destino de los ingresos, lo más destacado, presupuesto y pendientes.
- **Movimientos**: todos los ingresos, gastos y tickets del mes, con gasto por día, filtros y búsqueda.
- **＋ Añadir**: escanear ticket, gasto, ingreso o ticket a mano.
- **Compra**: existencias en casa, lista de la compra y gasto y evolución de precios del supermercado.
- **Informes**: evolución anual, comparativas, mapa de gasto, fijos y presupuesto.

## Estructura

| Archivo | Contenido |
|---|---|
| `index.html` | La aplicación completa (interfaz, gráficos, lector de tickets) |
| `lib/` | Librería para exportar a Excel |
| `tess/` | Motor de reconocimiento de texto y datos de idioma español |
| `manifest.webmanifest`, `icon-*.png` | Instalación en el móvil |
| `servidor.ps1`, `Abrir Cuadra.bat` | Servidor local para Windows |
