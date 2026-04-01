# Señales y callbacks

Una **señal** es un aviso que **emite** un widget cuando algo pasa: un botón dice `“¡me hicieron 
clic!”`, una entrada dice `“¡cambiaron mi texto!”`, etc...

Un callback es simplemente la **función que ejecutas cuando recibes ese aviso**. Tú **conectas** ambos, y
cuando `GTK` emite la **señal**, tu **función** se ejecuta automáticamente. En resumen:

- El **widget** avisa → tú reaccionas.
- `clicked` → tu función corre cuando se hace clic.
- `changed` → tu función corre cuando algo cambia.
