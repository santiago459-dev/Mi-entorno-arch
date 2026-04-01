#include <stdio.h>

int main () {
   int arr[] = {0,1,2,3,4,5,6,7,8,9,10};


   for (int i=0; i < 11; i++) {
    if (arr[i] == 5) {
      printf("%d Si es 5\n", arr[i]);
      break;
    }else  {
      printf("%d No es 5\n", arr[i]);
      continue;
    }
   }

   printf("Finalizando el programa\n");

   return 0;
}
