/* Chess on Basys3 / MicroBlaze: terminal game over AXI UART Lite.
   Requires the BSP's stdout to be set to axi_uartlite_0.
   No platform.h or init_platform() needed for this configuration. */
#include "chess.h"
#include "chess_ui.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "xuartlite_l.h"
#include "xil_io.h"

#ifndef XPAR_AXI_UARTLITE_0_BASEADDR
#error "AXI UART Lite is missing from this BSP. Select the updated hardware platform."
#endif

#ifndef XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#error "Display block RAM is missing from this BSP. Select the updated hardware platform."
#endif

#define UART_BASE XPAR_AXI_UARTLITE_0_BASEADDR
#define DISPLAY_BASE XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#define INPUT_LEN 48

// Display word for each square: bits 3-0 hold the piece, the rest are flags
#define DISPLAY_CURSOR   0x10
#define DISPLAY_SELECTED 0x20
#define DISPLAY_LEGAL    0x40

/* MicroBlaze small local stack: place the large history in global BSS, not on stack. */
static ChessUI ui;

static void show_board(void) {
    int r,c;
    xil_printf("\r\n    a b c d e f g h\r\n");
    for (r=7;r>=0;--r) {
        xil_printf(" %d  ",r+1);
        for (c=0;c<8;++c) xil_printf("%c ",chess_piece_letter(ui.game.pos.board[8*r+c]));
        xil_printf(" %d\r\n",r+1);
    }
    xil_printf("    a b c d e f g h\r\n");
}
static void show_status(void) {
    ChessStatus st=chess_status(&ui.game);
    xil_printf("Turn: %s. ",ui.game.pos.turn==CHESS_WHITE?"White":"Black");
    switch(st.result) {
        case CHESS_ONGOING:
            xil_printf(st.in_check ? "CHECK!\r\n" : "Game ongoing.\r\n");
            if (st.can_claim_threefold) xil_printf("Threefold draw can be claimed: type draw\r\n");
            if (st.can_claim_fifty) xil_printf("50-move draw can be claimed: type draw\r\n");
            break;
        case CHESS_WHITE_WINS_CHECKMATE: xil_printf("CHECKMATE: White wins.\r\n");break;
        case CHESS_BLACK_WINS_CHECKMATE: xil_printf("CHECKMATE: Black wins.\r\n");break;
        case CHESS_DRAW_STALEMATE: xil_printf("DRAW: stalemate.\r\n");break;
        case CHESS_DRAW_DEAD_POSITION: xil_printf("DRAW: dead position.\r\n");break;
        case CHESS_DRAW_FIVEFOLD: xil_printf("DRAW: fivefold repetition.\r\n");break;
        case CHESS_DRAW_75_MOVE: xil_printf("DRAW: 75-move rule.\r\n");break;
        case CHESS_DRAW_THREEFOLD_CLAIM: xil_printf("DRAW: threefold claimed.\r\n");break;
        case CHESS_DRAW_50_MOVE_CLAIM: xil_printf("DRAW: 50 moves claimed.\r\n");break;
        case CHESS_DRAW_AGREEMENT: xil_printf("DRAW by agreement.\r\n");break;
        case CHESS_WHITE_WINS_RESIGNATION: xil_printf("White wins by resignation.\r\n");break;
        case CHESS_BLACK_WINS_RESIGNATION: xil_printf("Black wins by resignation.\r\n");break;
        default:break;
    }
}
static int same_word(const char *a,const char *b) {
    while (*a && *b && *a==*b) {++a;++b;}
    return *a=='\0' && *b=='\0';
}
static void show_legal(const char *square) {
    ChessMove moves[CHESS_MAX_MOVES];
    char dst[3];
    int from,to,promo,i,n,found=0;
    if (!square || !square[0] || !square[1] || square[2] ||
        square[0]<'a'||square[0]>'h'||square[1]<'1'||square[1]>'8') {
        xil_printf("Use: legal e2\r\n");return;
    }
    from=(square[1]-'1')*8+(square[0]-'a');
    n=chess_legal_moves(&ui.game.pos,moves,CHESS_MAX_MOVES);
    xil_printf("Legal destinations for %c%c: ",square[0],square[1]);
    for (i=0;i<n && i<CHESS_MAX_MOVES;++i) {
        if (moves[i].from!=from)continue;
        chess_square_name(moves[i].to,dst);
        xil_printf("%s",dst);
        if (moves[i].promotion) xil_printf("%c",chess_piece_letter((uint8_t)moves[i].promotion));
        xil_printf(" ");++found;
    }
    if (!found) xil_printf("none");
    xil_printf("\r\n");
    (void)to;(void)promo;
}
static void handle_line(char *line) {
    int from,to,promo,i=0;
    char *arg=0;
    while(line[i] && line[i]!=' ') ++i;
    if(line[i]==' ') {line[i]=0;arg=line+i+1;while(*arg==' ')++arg;}
    if (same_word(line,"help")) {
        xil_printf("Commands: e2e4, e7e8q, board, legal e2, status, new, draw, agree, resign, help\r\n");
    } else if (same_word(line,"new")) {
        chess_ui_init(&ui); show_board();show_status();
    } else if (same_word(line,"board")) show_board();
    else if (same_word(line,"status")) show_status();
    else if (same_word(line,"legal")) show_legal(arg);
    else if (same_word(line,"draw")) {
        xil_printf(chess_claim_draw(&ui.game) ? "Draw claimed.\r\n" : "No claimable draw yet.\r\n");show_status();
    } else if (same_word(line,"agree")) {
        xil_printf(chess_agree_draw(&ui.game) ? "Draw agreed.\r\n" : "Game already over.\r\n");show_status();
    } else if (same_word(line,"resign")) {
        xil_printf(chess_resign(&ui.game) ? "Resignation accepted.\r\n" : "Game already over.\r\n");show_status();
    } else if (arg==0 && chess_parse_uci(line,&from,&to,&promo)) {
        if(chess_play_move(&ui.game,from,to,promo)) {
            ui.selected=CHESS_NO_SQUARE;
            ui.promotion_pending=0;
            xil_printf("Move accepted: %s\r\n",line);
            show_board();show_status();
        } else xil_printf("Illegal move or finished game. Type legal e2 or status.\r\n");
    } else if (line[0]) xil_printf("Unknown command. Type help.\r\n");
}
// Writes one word per square to the block RAM that the VGA display reads
static void update_display(void) {
    static ChessDisplayFrame frame;
    int square;

    chess_ui_frame(&ui, &frame);

    for (square = 0; square < CHESS_SQUARES; square++) {
        u32 value = frame.board[square];

        if (square == frame.cursor)
            value |= DISPLAY_CURSOR;
        if (square == frame.selected)
            value |= DISPLAY_SELECTED;
        if (frame.legal_destinations[square])
            value |= DISPLAY_LEGAL;

        Xil_Out32(DISPLAY_BASE + 4 * square, value);
    }
}

int main(void) {
    char input[INPUT_LEN];
    unsigned int n=0;
    uint8_t c;
    chess_ui_init(&ui);
    update_display();
    xil_printf("\r\n=== Basys3 MicroBlaze Chess ===\r\n");
    xil_printf("White plays first. Example move: e2e4\r\n");
    xil_printf("Type help for commands. Promotion: a7a8q (or r,b,n).\r\n");
    show_board();show_status();
    while(1) {
        xil_printf("chess> ");
        n=0;
        while(1) {
            c=XUartLite_RecvByte(UART_BASE);
            if (c=='\r' || c=='\n') {
                if (c=='\n' && n==0) continue;
                input[n]='\0';xil_printf("\r\n");break;
            }
            if (c==8 || c==127) {
                if(n>0) {--n;xil_printf("\b \b");}
            } else if (c>=32 && c<127 && n+1<INPUT_LEN) {
                input[n++]=(char)c;xil_printf("%c",c);
            }
        }
        handle_line(input);
        update_display();
    }
    return 0;
}
