#ifndef CHESS_UI_H
#define CHESS_UI_H
#include "chess.h"
/* Board cursor/UI logic; independent of buttons, VGA, GPIO or SDK. */
typedef enum {
    CHESS_BUTTON_UP, CHESS_BUTTON_DOWN, CHESS_BUTTON_LEFT,
    CHESS_BUTTON_RIGHT, CHESS_BUTTON_CENTER, CHESS_BUTTON_CANCEL
} ChessButton;
typedef struct {
    ChessGame game;
    uint8_t cursor;          /* board square 0..63 */
    uint8_t selected;        /* 64 means no selection */
    uint8_t promotion_to;    /* destination when promotion_pending */
    uint8_t promotion_pending;
    uint8_t promotion_index; /* queen, rook, bishop, knight */
} ChessUI;
/* Small snapshot that the VGA interface can consume. */
typedef struct {
    uint8_t board[64];
    uint8_t legal_destinations[64]; /* 1 means highlighted */
    uint8_t cursor, selected, turn;
    uint8_t check, game_result;
    uint8_t promotion_pending, promotion_piece;
} ChessDisplayFrame;
void chess_ui_init(ChessUI *ui);
/* Returns 1 only when accepted button action changes the game state. */
int chess_ui_press(ChessUI *ui, ChessButton button);
void chess_ui_frame(const ChessUI *ui, ChessDisplayFrame *frame);
#endif
