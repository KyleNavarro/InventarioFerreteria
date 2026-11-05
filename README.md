# AppInventory

Inventario, ventas, servicios, compras, caja menor, cruce de caja y reportes de ganancia para la ferretería. Es un solo archivo: `index.html`.

## Cómo abrirla

Doble clic en `index.html`, o desde la versión publicada en GitHub Pages. Ábrela siempre con el **mismo navegador** (Chrome o Edge) y de la **misma forma**: los datos se guardan en la base del navegador (IndexedDB), y el archivo local y la página publicada tienen bases separadas.

## Uso diario

1. **Vender** (pestaña inicial): escribe el nombre en la lupa → `Enter` → escribe la cantidad → `Enter` vuelve a la lupa. Elige la forma de pago y presiona **Cobrar** (`F2`). La siguiente venta queda lista.
2. **Servicios**: cuando el técnico saca material para un trabajo. Descuenta del inventario, pero no cuenta como venta.
3. **Compras**: cuando llega mercancía. Suma al inventario y recalcula el costo promedio. Si el producto no existe, escríbelo en la lupa y elige «Crear producto».
4. **Caja menor**: toda plata que sale de la caja.
5. **Cruce de caja**: al cerrar, cuenta el efectivo, escríbelo y presiona **Cerrar caja del día**.
6. **Reportes**: ganancia de hoy, de la semana, del mes o de un rango. Se puede exportar a Excel.

Atajos: `Alt+1` … `Alt+7` cambian de pestaña; `/` lleva a la lupa.

## Copia de seguridad (importante)

Los datos viven sólo en este navegador de este PC. Si se borran los datos de navegación o el PC falla, se pierden. Usa el botón **Copia** (arriba a la derecha) → **Descargar copia** al menos una vez por semana, y guarda el archivo `.json` en una USB o en tu correo. La app te avisa si pasan 7 días sin hacer copia. Para recuperar los datos: **Restaurar desde copia**.

## Datos de ejemplo

La app trae 5 productos marcados «Ejemplo» para practicar. Bórralos en **Copia → Borrar productos de ejemplo** antes de cargar tu inventario real.
