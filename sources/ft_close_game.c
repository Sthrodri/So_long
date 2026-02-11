/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_close_game.c                                    :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: sthrodri <sthrodri@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/12/15 14:36:51 by sthrodri          #+#    #+#             */
/*   Updated: 2024/12/15 14:36:51 by sthrodri         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "so_long.h"

int	ft_victory(t_game *game);
int	ft_close_game(t_game *game);
int	ft_error_msg(char *message, t_game *game);

int	ft_victory(t_game *game)
{
	ft_free_all_allocated_memory(game);
	ft_putstr_fd("Congratulations, you won!!!!!!\n", 1);
	exit (EXIT_SUCCESS);
}

int	ft_close_game(t_game *game)
{
	ft_free_all_allocated_memory(game);
	ft_putstr_fd("CLOSED\n", 1);
	exit (EXIT_FAILURE);
}

int	ft_error_msg(char *message, t_game *game)
{
	if (game->map_alloc == true)
		ft_free_map(game);
	free(game);
	ft_putstr_fd("Error\n", 2);
	ft_putstr_fd(message, 2);
	ft_putstr_fd("\n", 2);
	exit (EXIT_FAILURE);
}
