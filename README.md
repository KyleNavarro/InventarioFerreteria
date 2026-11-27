# AppInventory

Inventario, ventas, compras, caja menor, cruce de caja y reportes de ganancia para la ferretería. Es un solo archivo: `index.html`.

## Cómo abrirla

Entra a **https://kylenavarro.github.io/InventarioFerreteria/** (o doble clic en `index.html`) e inicia sesión con el correo y la contraseña de la dueña. El navegador recuerda la sesión; sólo se vuelve a pedir si cierras sesión.

Los datos se guardan en **Supabase** (en la nube): se ven iguales desde cualquier computador o celular donde inicies sesión. Se necesita internet para registrar; si se va, la app lo avisa y no guarda nada hasta que vuelva.

## Uso diario

1. **Vender** (pestaña inicial): escribe el nombre en la lupa → `Enter` → escribe la cantidad → `Enter` vuelve a la lupa. Elige la forma de pago y presiona **Cobrar** (`F2`). La siguiente venta queda lista.
2. **Compras**: cuando llega mercancía. Suma al inventario y recalcula el costo promedio. Si el producto no existe, escríbelo en la lupa y elige «Crear producto».
3. **Caja menor**: toda plata que sale de la caja.
4. **Cruce de caja**: al cerrar, cuenta el efectivo, escríbelo y presiona **Cerrar caja del día**.
5. **Reportes**: ganancia de hoy, de la semana, del mes o de un rango. Se puede exportar a Excel.

Atajos: `Alt+1` … `Alt+6` cambian de pestaña; `/` lleva a la lupa.

## Copia de seguridad

Los datos están en la nube, pero una copia extra nunca sobra: **Copia → Descargar copia** baja un archivo `.json`; guárdalo en tu correo o en una USB una vez al mes. Para volver a esa copia: **Restaurar desde copia** (reemplaza todo lo que hay en la nube).

La primera vez que se inicia sesión en un navegador que tenía datos de la versión anterior (guardados en el navegador), la app ofrece subirlos a la nube.

## Base de datos (Supabase)

- Proyecto `xbudpsbtzsqfanlzyfnp`. El esquema está en `supabase/schema.sql`.
- Sólo puede entrar la cuenta de la dueña: el registro público está desactivado y cada tabla tiene reglas (RLS) que permiten leer y escribir sólo a las cuentas en `app_duenos`.
- La llave que va dentro de `index.html` es la pública (`anon`); sin sesión no da acceso a ningún dato.
- Cada tabla guarda el registro completo en `data` (jsonb); columnas como `nombre`, `existencia`, `total` o `dia` se calculan solas para poder consultar desde el panel.

- **Pausa por inactividad:** Supabase gratis pausa el proyecto tras 7 días sin uso y la app deja de iniciar sesión. Para evitarlo, `.github/workflows/mantener-supabase-activo.yml` llama a la función `ping()` cada 3 días. Si aun así se pausa, la dueña entra a supabase.com/dashboard, abre el proyecto y presiona **Restore project** (los datos no se pierden).

## Datos de ejemplo

La app trae 5 productos marcados «Ejemplo» para practicar. Bórralos en **Copia → Borrar productos de ejemplo** antes de cargar tu inventario real.
