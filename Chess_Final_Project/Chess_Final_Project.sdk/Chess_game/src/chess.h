#ifndef CHESS_H
#define CHESS_H

/* Portable chess game logic. No Xilinx dependencies. C99 compatible. */
#include <stdint.h>

#define CHESS_SQUARES 64
#define CHESS_NO_SQUARE 64
#define CHESS_MAX_MOVES 256
/* A pawn move or capture resets the history; a 75-move draw takes 150 plies. */
#define CHESS_HISTORY_CAPACITY 160

/* White pieces 1..6; Black pieces 9..14; empty is 0. */
enum {
    CHESS_EMPTY = 0,
    CHESS_PAWN = 1, CHESS_KNIGHT = 2, CHESS_BISHOP = 3,
    CHESS_ROOK = 4, CHESS_QUEEN = 5, CHESS_KING = 6
};
enum { CHESS_WHITE = 0, CHESS_BLACK = 1 };
enum { CHESS_CASTLE_WHITE_K = 1, CHESS_CASTLE_WHITE_Q = 2,
       CHESS_CASTLE_BLACK_K = 4, CHESS_CASTLE_BLACK_Q = 8 };
enum { CHESS_MOVE_NORMAL = 0, CHESS_MOVE_EP = 1,
       CHESS_MOVE_CASTLE_K = 2, CHESS_MOVE_CASTLE_Q = 4,
       CHESS_MOVE_DOUBLE_PAWN = 8 };

typedef struct {
    uint8_t from, to;
    uint8_t promotion; /* 0 or piece TYPE: QUEEN / ROOK / BISHOP / KNIGHT */
    uint8_t flags;
} ChessMove;

typedef struct {
    uint8_t board[64];
    uint8_t turn;
    uint8_t castling;
    uint8_t ep_square; /* 64 if none */
    uint16_t halfmove_clock;
    uint16_t fullmove_number;
} ChessPosition;

/* Exact representation of a position for repetition counting. */
typedef struct {
    uint8_t board[64];
    uint8_t turn;
    uint8_t castling;
    uint8_t ep_square; /* normalized: only kept if legal EP capture exists */
} ChessPositionKey;

typedef enum {
    CHESS_ONGOING = 0,
    CHESS_WHITE_WINS_CHECKMATE,
    CHESS_BLACK_WINS_CHECKMATE,
    CHESS_DRAW_STALEMATE,
    CHESS_DRAW_DEAD_POSITION,
    CHESS_DRAW_FIVEFOLD,
    CHESS_DRAW_75_MOVE,
    CHESS_DRAW_THREEFOLD_CLAIM,
    CHESS_DRAW_50_MOVE_CLAIM,
    CHESS_WHITE_WINS_RESIGNATION,
    CHESS_BLACK_WINS_RESIGNATION,
    CHESS_DRAW_AGREEMENT
} ChessResult;

typedef struct {
    ChessResult result;
    uint8_t in_check;
    uint8_t can_claim_threefold;
    uint8_t can_claim_fifty;
    uint16_t legal_count;
} ChessStatus;

typedef struct {
    ChessPosition pos;
    ChessPositionKey history[CHESS_HISTORY_CAPACITY];
    uint16_t history_count;
    ChessResult adjudicated;
} ChessGame;

void chess_new_game(ChessGame *game);
/* FEN loader is also useful for repeatable hardware tests. Returns 1 on success. */
int chess_load_fen(ChessGame *game, const char *fen);
int chess_piece_type(uint8_t piece);
int chess_piece_color(uint8_t piece); /* -1 if empty */
char chess_piece_letter(uint8_t piece);
int chess_square_attacked(const ChessPosition *pos, int square, int by_color);
int chess_in_check(const ChessPosition *pos, int color);
/* Return count of legal moves; max_output should be CHESS_MAX_MOVES. */
int chess_legal_moves(const ChessPosition *pos, ChessMove *output, int max_output);
/* Default queen promotion when promotion_type is 0. Returns 1 if accepted. */
int chess_play_move(ChessGame *game, int from, int to, int promotion_type);
/* No side effects: query a full status, including optional draw claims. */
ChessStatus chess_status(const ChessGame *game);
/* Claim an available 3-fold or 50-move draw. Returns 1 if successful. */
int chess_claim_draw(ChessGame *game);
int chess_resign(ChessGame *game);
int chess_agree_draw(ChessGame *game);
/* Parse e2e4 or e7e8q; return 1 if syntactically valid. */
int chess_parse_uci(const char *text, int *from, int *to, int *promotion);
void chess_square_name(int square, char out[3]);

#ifdef CHESS_PERFT_TEST
unsigned long chess_perft(const ChessPosition *pos, unsigned int depth);
#endif

#endif
