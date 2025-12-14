#include <stdio.h>
#include <stdint.h>

// Fonction pour calculer la factorielle
uint32_t factorial(uint8_t n) {
    if (n == 0 || n == 1)
        return 1;
    
    uint32_t result = 1;
    for (uint8_t i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}

// Fonction pour calculer la factorielle avec affichage de débogage
uint32_t factorial_debug(uint8_t n) {
    uint32_t result = 1;
    printf("Calcul de %d!\n", n);
    printf("Etapes: ");
    
    for (uint8_t i = 1; i <= n; i++) {
        result *= i;
        printf("%d ", i);
    }
    printf("\nRésultat: %lu\n\n", result);
    return result;
}

// Fonction principale
int main(void) {
    printf("==== Calcul de Factorielles ====\n\n");
    
    // Tests simples
    printf("Test 1: 1! = %lu (attendu: 1)\n", factorial(1));
    printf("Test 2: 2! = %lu (attendu: 2)\n", factorial(2));
    printf("Test 3: 3! = %lu (attendu: 6)\n", factorial(3));
    printf("Test 4: 4! = %lu (attendu: 24)\n", factorial(4));
    printf("Test 5: 5! = %lu (attendu: 120)\n\n", factorial(5));
    
    // Tests avec affichage détaillé
    printf("==== Calcul détaillé ====\n\n");
    factorial_debug(1);
    factorial_debug(2);
    factorial_debug(3);
    factorial_debug(4);
    factorial_debug(5);
    factorial_debug(6);
    
    printf("==== Fin ====\n");
    return 0;
}
