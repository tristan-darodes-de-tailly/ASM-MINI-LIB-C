# MiniLibC - ASM

Ré-implémentation de fonctions de la bibliothèque standard C en assembleur x86-64 (NASM), compilée sous forme de bibliothèque partagée (`libasm.so`).

## Fonctions implémentées

### Fonctions mémoire
| Fonction | Description |
|----------|-------------|
| `memcpy` | Copie n octets d'une zone mémoire vers une autre |
| `memmove` | Copie n octets avec gestion des zones mémoire qui se chevauchent |
| `memset` | Remplit une zone mémoire avec un octet donné |

### Fonctions chaînes de caractères
| Fonction | Description |
|----------|-------------|
| `strlen` | Calcule la longueur d'une chaîne |
| `strcmp` | Compare deux chaînes |
| `strncmp` | Compare n caractères de deux chaînes |
| `strcasecmp` | Compare deux chaînes sans tenir compte de la casse |
| `strchr` | Recherche la première occurrence d'un caractère |
| `strrchr` | Recherche la dernière occurrence d'un caractère |
| `strstr` | Recherche une sous-chaîne dans une chaîne |
| `strpbrk` | Recherche le premier caractère appartenant à un ensemble |
| `strcspn` | Calcule la longueur du préfixe ne contenant aucun caractère d'un ensemble |

## Prérequis

- **NASM** (Netwide Assembler)
- **ld** (GNU Linker)
- Système Linux x86-64

## Compilation

```bash
make        # Compile la bibliothèque libasm.so
make clean  # Supprime les fichiers objets (.o)
make fclean # Supprime les fichiers objets et libasm.so
make re     # Recompile entièrement le projet
```

## Utilisation

La compilation produit un fichier `libasm.so`. Pour l'utiliser avec un programme C, il suffit de le précharger via `LD_PRELOAD` :

```bash
# Compilation du programme de test
gcc -o my_program main.c -L. -lasm

# Exécution avec préchargement de la bibliothèque
LD_PRELOAD=./libasm.so ./my_program
```

### Exemple

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    printf("strlen = %ld\n", strlen("Hello World"));
    printf("strcmp = %d\n", strcmp("abc", "abd"));
    return 0;
}
```

```bash
gcc -o test main.c -L. -lasm
LD_PRELOAD=./libasm.so ./test
```

Les appels à `strlen`, `strcmp`, etc. utiliseront automatiquement les implémentations assembleur de `libasm.so`.

## Structure du projet

```
.
├── Makefile
├── README.md
└── lib/
    ├── memcpy.asm
    ├── memmove.asm
    ├── memset.asm
    ├── strcasecmp.asm
    ├── strchr.asm
    ├── strcspn.asm
    ├── strcmp.asm
    ├── strlen.asm
    ├── strncmp.asm
    ├── strpbrk.asm
    ├── strrchr.asm
    └── strstr.asm
```

## Détails techniques

- **Architecture** : x86-64
- **Syntaxe** : Intel (NASM)
- **Convention d'appel** : System V AMD64 ABI
  - Paramètres : `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9`
  - Valeur de retour : `rax`
- **Format de sortie** : ELF64 shared object (`.so`)
