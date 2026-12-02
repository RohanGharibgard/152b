#include "chess_ui.h"
#include <string.h>
static const uint8_t choices[4] = {CHESS_QUEEN,CHESS_ROOK,CHESS_BISHOP,CHESS_KNIGHT};
void chess_ui_init(ChessUI *ui) {
    chess_new_game(&ui->game);
    ui->cursor=12; /* e2 */
    ui->selected=CHESS_NO_SQUARE;
    ui->promotion_to=CHESS_NO_SQUARE;
    ui->promotion_pending=0;
    ui->promotion_index=0;
}
int chess_ui_press(ChessUI *ui, ChessButton button) {
    ChessMove moves[CHESS_MAX_MOVES];
    ChessStatus status;
    int r,c,i,n,has_move=0,has_promotion=0;
    if (button==CHESS_BUTTON_CANCEL) {
        if (ui->promotion_pending) { ui->promotion_pending=0;return 1; }
        if (ui->selected!=CHESS_NO_SQUARE) { ui->selected=CHESS_NO_SQUARE;return 1; }
        return 0;
    }
    if (ui->promotion_pending) {
        if (button==CHESS_BUTTON_LEFT || button==CHESS_BUTTON_DOWN)
            ui->promotion_index=(uint8_t)((ui->promotion_index+3)%4);
        else if (button==CHESS_BUTTON_RIGHT || button==CHESS_BUTTON_UP)
            ui->promotion_index=(uint8_t)((ui->promotion_index+1)%4);
        else if (button==CHESS_BUTTON_CENTER) {
            int ok=chess_play_move(&ui->game,ui->selected,ui->promotion_to,choices[ui->promotion_index]);
            if (ok) {
                ui->selected=CHESS_NO_SQUARE;
                ui->promotion_pending=0;
                return 1;
            }
            return 0;
        }
        return 1;
    }
    status=chess_status(&ui->game);
    if (status.result!=CHESS_ONGOING) return 0;
    r=ui->cursor/8; c=ui->cursor%8;
    if (button==CHESS_BUTTON_UP && r<7) ++r;
    if (button==CHESS_BUTTON_DOWN && r>0) --r;
    if (button==CHESS_BUTTON_LEFT && c>0) --c;
    if (button==CHESS_BUTTON_RIGHT && c<7) ++c;
    if (button!=CHESS_BUTTON_CENTER) {
        if (ui->cursor!=r*8+c) {ui->cursor=(uint8_t)(r*8+c);return 1;}
        return 0;
    }
    if (ui->selected==CHESS_NO_SQUARE) {
        if (chess_piece_color(ui->game.pos.board[ui->cursor])==ui->game.pos.turn) {
            ui->selected=ui->cursor;return 1;
        }
        return 0;
    }
    if (ui->selected==ui->cursor) {ui->selected=CHESS_NO_SQUARE;return 1;}
    n=chess_legal_moves(&ui->game.pos,moves,CHESS_MAX_MOVES);
    for (i=0;i<n&&i<CHESS_MAX_MOVES;++i) {
        if (moves[i].from!=ui->selected || moves[i].to!=ui->cursor)continue;
        has_move=1;
        if (moves[i].promotion) has_promotion=1;
    }
    if (has_move) {
        if (has_promotion) {
            ui->promotion_pending=1;
            ui->promotion_index=0;
            ui->promotion_to=ui->cursor;
            return 1;
        }
        if(chess_play_move(&ui->game,ui->selected,ui->cursor,0)) {
            ui->selected=CHESS_NO_SQUARE;
            return 1;
        }
    }
    /* Tapping another friendly piece switches the selection. */
    if (chess_piece_color(ui->game.pos.board[ui->cursor])==ui->game.pos.turn) {
        ui->selected=ui->cursor;return 1;
    }
    return 0;
}
void chess_ui_frame(const ChessUI *ui, ChessDisplayFrame *frame) {
    ChessMove moves[CHESS_MAX_MOVES];
    ChessStatus status=chess_status(&ui->game);
    int i,n;
    memcpy(frame->board,ui->game.pos.board,64);
    memset(frame->legal_destinations,0,64);
    frame->cursor=ui->cursor;
    frame->selected=ui->selected;
    frame->turn=ui->game.pos.turn;
    frame->check=status.in_check;
    frame->game_result=(uint8_t)status.result;
    frame->promotion_pending=ui->promotion_pending;
    frame->promotion_piece=choices[ui->promotion_index];
    // Preview the chosen promotion piece on the destination square
    if (ui->promotion_pending) {
        uint8_t piece = choices[ui->promotion_index];
        if (ui->game.pos.turn == CHESS_BLACK)
            piece = piece + 8;   // black pieces are 9..14
        frame->board[ui->promotion_to] = piece;
    }
    if (ui->selected!=CHESS_NO_SQUARE && !ui->promotion_pending && status.result==CHESS_ONGOING) {
        n=chess_legal_moves(&ui->game.pos,moves,CHESS_MAX_MOVES);
        for (i=0;i<n&&i<CHESS_MAX_MOVES;++i)
            if (moves[i].from==ui->selected)
                frame->legal_destinations[moves[i].to]=1;
    }
}
