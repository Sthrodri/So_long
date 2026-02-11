# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: sthrodri <sthrodri@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2024/12/15 14:38:07 by sthrodri          #+#    #+#              #
#    Updated: 2024/12/15 14:38:07 by sthrodri         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME			= so_long

LIBFT 			= ./libraries/Libft/libft.a
MLX_DIR			= ./libraries/minilibx-linux
MLX_LIB			= ${MLX_DIR}/libmlx.a
GNL_DIR			= ./libraries/Get_Next_Line

CC 				= cc

STANDARD_FLAGS 	= -Wall -Werror -Wextra
MINILIBX_FLAGS	= -L${MLX_DIR} -lmlx -lXext -lX11
INCLUDES		= -I${MLX_DIR} -I${GNL_DIR}

VALGRIND		= @valgrind --leak-check=full --show-leak-kinds=all \
--track-origins=yes --quiet --tool=memcheck --keep-debuginfo=yes

REMOVE 			= rm -f

SRCS_DIR		= ./sources/

SRCS 			= $(addprefix $(SRCS_DIR),\
				so_long.c			\
				ft_check_map.c		\
				ft_close_game.c		\
				ft_free_memory.c	\
				ft_handle_input.c	\
				ft_init_game.c		\
				ft_init_map.c		\
				ft_render_map.c		\
				ft_utils.c)

SRCS 			+= ${GNL_DIR}/get_next_line.c

all:			${LIBFT} ${MLX_LIB} ${NAME}


${NAME}:		
				${CC} ${SRCS} ${LIBFT} ${STANDARD_FLAGS} ${INCLUDES} ${MINILIBX_FLAGS} -no-pie -o ${NAME}
				@echo "$(NAME): $(GREEN)$(NAME) was compiled.$(RESET)"
				@echo

${LIBFT}:
				@echo
				make bonus -C libraries/Libft

${MLX_LIB}:
				make -C ${MLX_DIR}

clean:
				make clean -C libraries/Libft
				make clean -C ${MLX_DIR}
				@echo

fclean:
				${REMOVE} ${NAME} ${NAME_BONUS}
				@echo "${NAME}: ${RED}${NAME} and ${NAME_BONUS} were deleted${RESET}"
				@echo

re:				fclean all

run:			${NAME}
				${VALGRIND} ./${NAME} assets/maps/valid/map4.ber

.PHONY:			all clean fclean re valgrind run
