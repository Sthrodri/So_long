# Libft

O primeiro projeto da 42. Uma biblioteca de funções em C reimplementadas para entender o funcionamento interno da Standard C Library e gerenciamento de memória.

## 🛠️ Funções principais

- **Manipulação de Memória:** `memset`, `bzero`, `memcpy`, `memmove`, `memchr`, `memcmp`, `calloc`.
- **Manipulação de Strings:** `strlen`, `strlcpy`, `strlcat`, `strchr`, `strrchr`, `strncmp`, `strnstr`, `strdup`.
- **Conversão e Verificação:** `atoi`, `isalpha`, `isdigit`, `isalnum`, `isascii`, `isprint`.
- **Funções Complementares (Part 2):** `ft_substr`, `ft_strjoin`, `ft_strtrim`, `ft_split`, `ft_itoa`, `ft_strmapi`, `ft_striteri`, `ft_putchar_fd`, `ft_putstr_fd`, `ft_putendl_fd`, `ft_putnbr_fd`.

## 🚀 Como utilizar

1. Clone o repositório.
2. Compile a biblioteca:
   ```bash
   make

```

3. Use o arquivo `libft.a` ao compilar seu projeto:
```bash
cc main.c libft.a -I.

```



## 📜 Regras do Makefile

* `all`: Compila a biblioteca.
* `clean`: Remove os arquivos objeto (.o).
* `fclean`: Remove os objetos e o arquivo estático (.a).
* `re`: Recompila tudo do zero.# Libft
