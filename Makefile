CC = c++
CFLAGS = -Wall -Werror -Wextra -g
NAME = inception

OBJS_D := ./obj

SRC = main.cpp	\
	Span.cpp

SUCCESS_MSG = @echo "\033[32mYAAAA\033[0m"

OBJ = $(SRC:%.cpp=$(OBJS_D)/%.o)

all: $(NAME)

$(NAME): $(OBJ)
	@$(CC) $(OBJ) $(CFLAGS) -o ${NAME}
	$(SUCCESS_MSG)

$(OBJS_D)/%.o: %.cpp
	@mkdir -p $(dir $@)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(OBJS_D)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
