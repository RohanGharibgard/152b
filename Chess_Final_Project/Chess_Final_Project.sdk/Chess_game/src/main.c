// Chess on Basys3 / MicroBlaze: Pmod keypad (JA) input, VGA output.
#include "chess.h"
#include "chess_ui.h"
#include "xparameters.h"
#include "xil_io.h"
#include "PmodKYPD.h"
#include "sleep.h"

#define DISPLAY_BASE XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#define KEYPAD_BASE  XPAR_PMODKYPD_0_AXI_LITE_GPIO_BASEADDR

// Same key layout as Lab 3
#define KEYPAD_KEYTABLE "0FED789C456B123A"

// Delay between keypad checks (simulation build passes a smaller value)
#ifndef KEYPAD_POLL_US
#define KEYPAD_POLL_US 10000
#endif

// Empty checks in a row before a key counts as released (debounce)
#define KEYPAD_RELEASE_CHECKS 3

// Display word flags; bits 3-0 hold the piece
#define DISPLAY_CURSOR   0x10
#define DISPLAY_SELECTED 0x20
#define DISPLAY_LEGAL    0x40

// Global, not on the small MicroBlaze stack
static ChessUI ui;
static PmodKYPD keypad;

// Writes one word per square to the VGA block RAM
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

// 2/8/4/6 = up/down/left/right, 5 = select, 0 = cancel.
// Returns 0 for keys with no job.
static int key_to_button(u8 key, ChessButton *button) {
    switch (key) {
        case '2': *button = CHESS_BUTTON_UP;     return 1;
        case '8': *button = CHESS_BUTTON_DOWN;   return 1;
        case '4': *button = CHESS_BUTTON_LEFT;   return 1;
        case '6': *button = CHESS_BUTTON_RIGHT;  return 1;
        case '5': *button = CHESS_BUTTON_CENTER; return 1;
        case '0': *button = CHESS_BUTTON_CANCEL; return 1;
        default:  return 0;
    }
}

// Checks the keypad once; acts on each press only when the key goes down
static void poll_keypad(void) {
    static int key_is_down = 0;
    static int checks_without_key = 0;
    u16 key_states;
    u32 status;
    u8 key;
    ChessButton button;

    key_states = KYPD_getKeyStates(&keypad);
    status = KYPD_getKeyPressed(&keypad, key_states, &key);

    if (status == KYPD_NO_KEY) {
        checks_without_key++;
        if (checks_without_key >= KEYPAD_RELEASE_CHECKS)
            key_is_down = 0;
        return;
    }
    checks_without_key = 0;

    // Ignore a held key and multiple keys
    if (key_is_down || status != KYPD_SINGLE_KEY)
        return;
    key_is_down = 1;

    if (!key_to_button(key, &button))
        return;

    if (chess_ui_press(&ui, button))
        update_display();
}

int main(void) {
    chess_ui_init(&ui);
    update_display();

    KYPD_begin(&keypad, KEYPAD_BASE);
    KYPD_loadKeyTable(&keypad, (u8 *)KEYPAD_KEYTABLE);

    while (1) {
        poll_keypad();
        usleep(KEYPAD_POLL_US);
    }
    return 0;
}
