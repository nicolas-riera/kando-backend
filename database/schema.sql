CREATE TABLE "user" (
    user_id UUID PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hashed VARCHAR(60) NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE board (
    board_id UUID PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    user_id UUID NOT NULL,
    CONSTRAINT fk_board_user
        FOREIGN KEY (user_id)
        REFERENCES "user" (user_id)
        ON DELETE CASCADE
);

CREATE TABLE "column" (
    column_id UUID PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    position INTEGER NOT NULL,
    board_id UUID NOT NULL,
    CONSTRAINT fk_column_board
        FOREIGN KEY (board_id)
        REFERENCES board (board_id)
        ON DELETE CASCADE
);

CREATE TABLE card (
    card_id UUID PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    position INTEGER NOT NULL,
    column_id UUID NOT NULL,
    CONSTRAINT fk_card_column
        FOREIGN KEY (column_id)
        REFERENCES "column" (column_id)
        ON DELETE CASCADE
);