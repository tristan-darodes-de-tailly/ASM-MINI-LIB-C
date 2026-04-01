##
## EPITECH PROJECT, 2024
## asm
## File description:
## Makefile
##

NAME = libasm.so

SRC =   lib/strlen.asm		\
		lib/strchr.asm		\
		lib/strrchr.asm 	\
		lib/memset.asm 		\
		lib/memcpy.asm		\
		lib/strcmp.asm		\
		lib/memmove.asm 	\
		lib/strncmp.asm		\
		lib/strpbrk.asm		\
		lib/strcspn.asm		\
		lib/strcasecmp.asm	\
		lib/strstr.asm		\

CC = ld

ASM = nasm

CFLAGS = -shared -fPIC

ASMFLAGS = -f elf64

OBJ = $(SRC:.asm=.o)

all: $(NAME)

$(NAME): $(OBJ)
	$(CC) -o $(NAME) $(OBJ) $(CFLAGS)
%.o: %.asm
	$(ASM) $(ASMFLAGS) $< -o $@
#$@ nom de la cible
#$< Le nom de la première dépendance

clean:
	$(RM) $(OBJ)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re
