#include <stdio.h>
#include <string.h>

int main () {

  char *diccionario[] = {"perro", "gato", "chivo", "burro"};
  char *letras[] = {"a","b","e","i","o","u","p","r"};

  int sizeArrLetras =  sizeof(letras) / sizeof(letras[0]);

  printf("%d", sizeArrLetras);

  for (int i = 0; i < 4; i++) {
    int lenStr = strlen(diccionario[i]);

    for (int ii = 0 ; ii <= lenStr; ii++) {

      for (int iii = 0; iii <= sizeArrLetras; iii++) {
      
        // Aprende sobre converciones o posibles tipos de comparacion de tipos
        if (diccionario[i][ii] == letras[iii][iii]) {
          printf("%c", letras[iii][0]);
        
          // Aprehder liberacion de memeoria
        }
      }

    }
  }

  return 0;
}
