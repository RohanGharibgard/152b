#include "chess.h"
#include <string.h>

static int row_of(int sq) { return sq >> 3; }
static int col_of(int sq) { return sq & 7; }
static int inside(int r, int c) { return r >= 0 && r < 8 && c >= 0 && c < 8; }
static int sq_at(int r, int c) { return r * 8 + c; }
static int has_color(uint8_t p, int color) {
    return p && (p >= 9 ? CHESS_BLACK : CHESS_WHITE) == color;
}
static uint8_t color_piece(int type, int color) {
    return (uint8_t)(type + (color == CHESS_BLACK ? 8 : 0));
}
int chess_piece_type(uint8_t p) {
    if (p >= 9 && p <= 14) return p - 8;
    if (p >= 1 && p <= 6) return p;
    return 0;
}
int chess_piece_color(uint8_t p) {
    if (p >= 1 && p <= 6) return CHESS_WHITE;
    if (p >= 9 && p <= 14) return CHESS_BLACK;
    return -1;
}
char chess_piece_letter(uint8_t p) {
    static const char white[] = ".PNBRQK";
    static const char black[] = ".pnbrqk";
    int type = chess_piece_type(p);
    return p >= 9 ? black[type] : white[type];
}
void chess_square_name(int square, char out[3]) {
    if (square < 0 || square >= 64) { out[0] = '?'; out[1] = '?'; }
    else { out[0] = (char)('a' + col_of(square)); out[1] = (char)('1' + row_of(square)); }
    out[2] = '\0';
}

int chess_square_attacked(const ChessPosition *p, int square, int by) {
    static const int knight_r[8] = {1,2,2,1,-1,-2,-2,-1};
    static const int knight_c[8] = {2,1,-1,-2,-2,-1,1,2};
    static const int dir_r[8] = {1,1,0,-1,-1,-1,0,1};
    static const int dir_c[8] = {0,1,1,1,0,-1,-1,-1};
    int r, c, i, j, rr, cc, t;
    uint8_t pawn = color_piece(CHESS_PAWN, by);
    if (square < 0 || square >= 64) return 0;
    r = row_of(square); c = col_of(square);
    rr = r + (by == CHESS_WHITE ? -1 : 1);
    if (inside(rr, c - 1) && p->board[sq_at(rr,c-1)] == pawn) return 1;
    if (inside(rr, c + 1) && p->board[sq_at(rr,c+1)] == pawn) return 1;
    for (i = 0; i < 8; ++i) {
        rr = r + knight_r[i]; cc = c + knight_c[i];
        if (inside(rr,cc) && p->board[sq_at(rr,cc)] == color_piece(CHESS_KNIGHT,by)) return 1;
    }
    for (i = 0; i < 8; ++i) {
        rr = r + dir_r[i]; cc = c + dir_c[i]; j = 1;
        while (inside(rr,cc)) {
            t = chess_piece_type(p->board[sq_at(rr,cc)]);
            if (t) {
                if (has_color(p->board[sq_at(rr,cc)],by) &&
                    (t == CHESS_QUEEN ||
                     ((i % 2 == 0) && t == CHESS_ROOK) ||
                     ((i % 2 == 1) && t == CHESS_BISHOP) ||
                     (j == 1 && t == CHESS_KING))) return 1;
                break;
            }
            rr += dir_r[i]; cc += dir_c[i]; ++j;
        }
    }
    return 0;
}
int chess_in_check(const ChessPosition *p, int color) {
    int i;
    for (i = 0; i < 64; ++i)
        if (p->board[i] == color_piece(CHESS_KING,color))
            return chess_square_attacked(p, i, 1-color);
    return 1; /* An absent king is not a legal position. */
}

/* Apply a candidate move to a small position copy (never copy game history). */
static void apply_position(ChessPosition *p, ChessMove m) {
    int color = p->turn;
    uint8_t moving = p->board[m.from], target = p->board[m.to];
    int type = chess_piece_type(moving);
    if (m.from == 0 || m.to == 0) p->castling &= (uint8_t)~CHESS_CASTLE_WHITE_Q;
    if (m.from == 7 || m.to == 7) p->castling &= (uint8_t)~CHESS_CASTLE_WHITE_K;
    if (m.from == 56 || m.to == 56) p->castling &= (uint8_t)~CHESS_CASTLE_BLACK_Q;
    if (m.from == 63 || m.to == 63) p->castling &= (uint8_t)~CHESS_CASTLE_BLACK_K;
    if (type == CHESS_KING) p->castling &= (uint8_t)~(color == CHESS_WHITE ? 3 : 12);
    p->board[m.from] = CHESS_EMPTY;
    p->board[m.to] = m.promotion ? color_piece(m.promotion,color) : moving;
    if (m.flags & CHESS_MOVE_EP) {
        p->board[m.to + (color == CHESS_WHITE ? -8 : 8)] = CHESS_EMPTY;
    }
    if (m.flags & CHESS_MOVE_CASTLE_K) {
        int rook_from = color == CHESS_WHITE ? 7 : 63;
        int rook_to = color == CHESS_WHITE ? 5 : 61;
        p->board[rook_to] = p->board[rook_from]; p->board[rook_from] = CHESS_EMPTY;
    } else if (m.flags & CHESS_MOVE_CASTLE_Q) {
        int rook_from = color == CHESS_WHITE ? 0 : 56;
        int rook_to = color == CHESS_WHITE ? 3 : 59;
        p->board[rook_to] = p->board[rook_from]; p->board[rook_from] = CHESS_EMPTY;
    }
    p->ep_square = CHESS_NO_SQUARE;
    if (m.flags & CHESS_MOVE_DOUBLE_PAWN)
        p->ep_square = (uint8_t)((m.from + m.to) / 2);
    p->halfmove_clock = (type == CHESS_PAWN || target || (m.flags & CHESS_MOVE_EP))
        ? 0 : (uint16_t)(p->halfmove_clock + 1);
    if (color == CHESS_BLACK) ++p->fullmove_number;
    p->turn = (uint8_t)(1-color);
}

static void append_if_legal(const ChessPosition *p, ChessMove *out, int max, int *count,
                            int from, int to, int promotion, int flags) {
    ChessMove m;
    ChessPosition next;
    if (to < 0 || to >= 64) return;
    if (has_color(p->board[to],p->turn) || chess_piece_type(p->board[to]) == CHESS_KING) return;
    m.from = (uint8_t)from; m.to = (uint8_t)to;
    m.promotion = (uint8_t)promotion; m.flags = (uint8_t)flags;
    next = *p;
    apply_position(&next,m);
    if (chess_in_check(&next,p->turn)) return;
    if (*count < max && out != 0) out[*count] = m;
    ++(*count);
}
static void add_pawn_move(const ChessPosition *p, ChessMove *out, int max, int *count,
                          int from, int to, int flags) {
    if (row_of(to) == (p->turn == CHESS_WHITE ? 7 : 0)) {
        append_if_legal(p,out,max,count,from,to,CHESS_QUEEN,flags);
        append_if_legal(p,out,max,count,from,to,CHESS_ROOK,flags);
        append_if_legal(p,out,max,count,from,to,CHESS_BISHOP,flags);
        append_if_legal(p,out,max,count,from,to,CHESS_KNIGHT,flags);
    } else append_if_legal(p,out,max,count,from,to,0,flags);
}
int chess_legal_moves(const ChessPosition *p, ChessMove *out, int max) {
    static const int nr[8] = {1,2,2,1,-1,-2,-2,-1};
    static const int nc[8] = {2,1,-1,-2,-2,-1,1,2};
    static const int dr[8] = {1,1,0,-1,-1,-1,0,1};
    static const int dc[8] = {0,1,1,1,0,-1,-1,-1};
    int from, type, r,c, i, rr,cc, to, count=0, step, color=p->turn;
    for (from = 0; from < 64; ++from) {
        if (!has_color(p->board[from],color)) continue;
        type = chess_piece_type(p->board[from]);
        r = row_of(from); c = col_of(from);
        if (type == CHESS_PAWN) {
            step = color == CHESS_WHITE ? 1 : -1;
            rr = r+step;
            if (inside(rr,c) && !p->board[sq_at(rr,c)]) {
                add_pawn_move(p,out,max,&count,from,sq_at(rr,c),0);
                if (r == (color == CHESS_WHITE ? 1 : 6) &&
                    !p->board[sq_at(r+2*step,c)])
                    add_pawn_move(p,out,max,&count,from,sq_at(r+2*step,c),CHESS_MOVE_DOUBLE_PAWN);
            }
            for (i = -1; i <= 1; i += 2) {
                cc = c+i;
                if (!inside(rr,cc)) continue;
                to = sq_at(rr,cc);
                if (p->board[to] && has_color(p->board[to],1-color))
                    add_pawn_move(p,out,max,&count,from,to,0);
                else if (to == p->ep_square && !p->board[to] &&
                         p->board[sq_at(r,cc)] == color_piece(CHESS_PAWN,1-color))
                    add_pawn_move(p,out,max,&count,from,to,CHESS_MOVE_EP);
            }
        } else if (type == CHESS_KNIGHT) {
            for (i = 0; i < 8; ++i) {
                rr=r+nr[i]; cc=c+nc[i];
                if (inside(rr,cc)) append_if_legal(p,out,max,&count,from,sq_at(rr,cc),0,0);
            }
        } else {
            for (i = 0; i < 8; ++i) {
                if (type == CHESS_BISHOP && i%2 == 0) continue;
                if (type == CHESS_ROOK && i%2 == 1) continue;
                rr=r+dr[i]; cc=c+dc[i];
                while (inside(rr,cc)) {
                    to=sq_at(rr,cc);
                    if (has_color(p->board[to],color)) break;
                    append_if_legal(p,out,max,&count,from,to,0,0);
                    if (p->board[to] || type == CHESS_KING) break;
                    rr+=dr[i]; cc+=dc[i];
                }
            }
            if (type == CHESS_KING && !chess_in_check(p,color) &&
                from == (color == CHESS_WHITE ? 4 : 60)) {
                int offset = color == CHESS_WHITE ? 0 : 56;
                int k_right = color == CHESS_WHITE ? CHESS_CASTLE_WHITE_K : CHESS_CASTLE_BLACK_K;
                int q_right = color == CHESS_WHITE ? CHESS_CASTLE_WHITE_Q : CHESS_CASTLE_BLACK_Q;
                if ((p->castling & k_right) &&
                    p->board[offset+7] == color_piece(CHESS_ROOK,color) &&
                    !p->board[offset+5] && !p->board[offset+6] &&
                    !chess_square_attacked(p,offset+5,1-color))
                    append_if_legal(p,out,max,&count,from,offset+6,0,CHESS_MOVE_CASTLE_K);
                if ((p->castling & q_right) &&
                    p->board[offset] == color_piece(CHESS_ROOK,color) &&
                    !p->board[offset+1] && !p->board[offset+2] && !p->board[offset+3] &&
                    !chess_square_attacked(p,offset+3,1-color))
                    append_if_legal(p,out,max,&count,from,offset+2,0,CHESS_MOVE_CASTLE_Q);
            }
        }
    }
    return count;
}

/* Canonical en-passant field: only distinguish it if a LEGAL capture exists.
   Check only the two potential pawns, avoiding a large temporary move array. */
static uint8_t canonical_ep(const ChessPosition *p) {
    int ep=p->ep_square, r, c, origin_r, origin_c, i;
    ChessMove m;
    ChessPosition after;
    if (ep<0 || ep>=64) return CHESS_NO_SQUARE;
    r=row_of(ep); c=col_of(ep);
    origin_r=r+(p->turn==CHESS_WHITE?-1:1);
    for(i=-1;i<=1;i+=2) {
        origin_c=c+i;
        if(!inside(origin_r,origin_c)) continue;
        if(p->board[sq_at(origin_r,origin_c)]!=color_piece(CHESS_PAWN,p->turn)) continue;
        if(p->board[ep] ||
           p->board[sq_at(origin_r,c)]!=color_piece(CHESS_PAWN,1-p->turn)) continue;
        m.from=(uint8_t)sq_at(origin_r,origin_c);
        m.to=(uint8_t)ep;
        m.promotion=0;
        m.flags=CHESS_MOVE_EP;
        after=*p;
        apply_position(&after,m);
        if(!chess_in_check(&after,p->turn)) return (uint8_t)ep;
    }
    return CHESS_NO_SQUARE;
}
#ifdef CHESS_PERFT_TEST
/* Move-generation regression tool: excluded from firmware unless requested. */
unsigned long chess_perft(const ChessPosition *p, unsigned int depth) {
    ChessMove moves[CHESS_MAX_MOVES];
    ChessPosition next;
    unsigned long count=0;
    int i,n;
    if(depth==0) return 1;
    n=chess_legal_moves(p,moves,CHESS_MAX_MOVES);
    if(depth==1) return (unsigned long)n;
    for(i=0;i<n && i<CHESS_MAX_MOVES;++i) {
        next=*p;
        apply_position(&next,moves[i]);
        count+=chess_perft(&next,depth-1);
    }
    return count;
}
#endif
static ChessPositionKey position_key(const ChessPosition *p) {
    ChessPositionKey k;
    memcpy(k.board,p->board,64);
    k.turn=p->turn; k.castling=p->castling; k.ep_square=canonical_ep(p);
    return k;
}
static void remember_position(ChessGame *g) {
    if (g->pos.halfmove_clock == 0) g->history_count=0;
    if (g->history_count < CHESS_HISTORY_CAPACITY)
        g->history[g->history_count++] = position_key(&g->pos);
}
static int repetitions(const ChessGame *g) {
    ChessPositionKey k = position_key(&g->pos);
    int i, n=0;
    for (i=0; i<g->history_count; ++i)
        if (memcmp(&g->history[i],&k,sizeof(k)) == 0) ++n;
    return n;
}
/* Only declare proven dead positions; never confuse 'not forced' with 'impossible'. */
static int dead_position(const ChessPosition *p) {
    int i, count=0, first_bishop_color=-1, t, square_color, bishops_only=1;
    for (i=0; i<64; ++i) {
        t=chess_piece_type(p->board[i]);
        if (!t || t==CHESS_KING) continue;
        ++count;
        if (t!=CHESS_BISHOP && t!=CHESS_KNIGHT) return 0;
        if (t!=CHESS_BISHOP) bishops_only=0;
        else {
            square_color=(row_of(i)+col_of(i)) & 1;
            if (first_bishop_color < 0) first_bishop_color=square_color;
            else if (square_color != first_bishop_color) bishops_only=0;
        }
    }
    return count==0 || count==1 || bishops_only;
}
ChessStatus chess_status(const ChessGame *g) {
    ChessStatus s;
    s.result=g->adjudicated;
    s.in_check=(uint8_t)chess_in_check(&g->pos,g->pos.turn);
    s.can_claim_threefold=0;
    s.can_claim_fifty=0;
    s.legal_count=0;
    if (s.result != CHESS_ONGOING) return s;
    s.legal_count=(uint16_t)chess_legal_moves(&g->pos,0,0);
    if (s.legal_count==0) {
        s.result = s.in_check ? (g->pos.turn == CHESS_WHITE ? CHESS_BLACK_WINS_CHECKMATE : CHESS_WHITE_WINS_CHECKMATE)
                              : CHESS_DRAW_STALEMATE;
        return s;
    }
    if (dead_position(&g->pos)) s.result=CHESS_DRAW_DEAD_POSITION;
    else if (g->pos.halfmove_clock>=150) s.result=CHESS_DRAW_75_MOVE;
    else if (repetitions(g)>=5) s.result=CHESS_DRAW_FIVEFOLD;
    if (s.result==CHESS_ONGOING) {
        s.can_claim_fifty=(uint8_t)(g->pos.halfmove_clock>=100);
        s.can_claim_threefold=(uint8_t)(repetitions(g)>=3);
    }
    return s;
}
void chess_new_game(ChessGame *g) {
    static const uint8_t back[8]={CHESS_ROOK,CHESS_KNIGHT,CHESS_BISHOP,CHESS_QUEEN,
                                   CHESS_KING,CHESS_BISHOP,CHESS_KNIGHT,CHESS_ROOK};
    int i;
    memset(g,0,sizeof(*g));
    for (i=0;i<8;++i) {
        g->pos.board[i]=back[i]; g->pos.board[8+i]=CHESS_PAWN;
        g->pos.board[48+i]=CHESS_PAWN+8; g->pos.board[56+i]=back[i]+8;
    }
    g->pos.turn=CHESS_WHITE;
    g->pos.castling=15;
    g->pos.ep_square=CHESS_NO_SQUARE;
    g->pos.fullmove_number=1;
    g->adjudicated=CHESS_ONGOING;
    remember_position(g);
}
int chess_play_move(ChessGame *g, int from, int to, int promotion) {
    ChessMove moves[CHESS_MAX_MOVES];
    int i,n;
    if (from<0 || from>=64 || to<0 || to>=64 ||
        (promotion && promotion!=CHESS_QUEEN && promotion!=CHESS_ROOK &&
         promotion!=CHESS_BISHOP && promotion!=CHESS_KNIGHT)) return 0;
    if (chess_status(g).result != CHESS_ONGOING) return 0;
    n=chess_legal_moves(&g->pos,moves,CHESS_MAX_MOVES);
    for (i=0; i<n && i<CHESS_MAX_MOVES; ++i) {
        if (moves[i].from!=from || moves[i].to!=to) continue;
        if (moves[i].promotion != (promotion ? promotion : (moves[i].promotion ? CHESS_QUEEN : 0))) continue;
        apply_position(&g->pos,moves[i]);
        remember_position(g);
        return 1;
    }
    return 0;
}
int chess_claim_draw(ChessGame *g) {
    ChessStatus s=chess_status(g);
    if (s.result!=CHESS_ONGOING) return 0;
    if (s.can_claim_threefold) g->adjudicated=CHESS_DRAW_THREEFOLD_CLAIM;
    else if (s.can_claim_fifty) g->adjudicated=CHESS_DRAW_50_MOVE_CLAIM;
    else return 0;
    return 1;
}
int chess_resign(ChessGame *g) {
    if (chess_status(g).result!=CHESS_ONGOING) return 0;
    g->adjudicated=(g->pos.turn==CHESS_WHITE) ? CHESS_BLACK_WINS_RESIGNATION : CHESS_WHITE_WINS_RESIGNATION;
    return 1;
}
int chess_agree_draw(ChessGame *g) {
    if (chess_status(g).result!=CHESS_ONGOING) return 0;
    g->adjudicated=CHESS_DRAW_AGREEMENT;
    return 1;
}
static int read_uint(const char **s, unsigned *out) {
    unsigned v=0; int digits=0;
    while (**s >= '0' && **s <= '9') {
        v=v*10u+(unsigned)(**s-'0');
        if (v>65535) return 0;
        ++(*s); ++digits;
    }
    *out=v;
    return digits>0;
}
int chess_load_fen(ChessGame *g, const char *fen) {
    ChessPosition p;
    unsigned h=0, full=1;
    int r=7,c=0,white_king=0,black_king=0;
    const char *s=fen;
    memset(&p,0,sizeof(p)); p.ep_square=CHESS_NO_SQUARE;
    if (!s) return 0;
    while (*s && *s!=' ') {
        char ch=*s++; int type=0,black=0;
        if (ch=='/') { if(c!=8 || r==0) return 0; --r; c=0; continue; }
        if (ch>='1' && ch<='8') { c+=ch-'0'; if(c>8)return 0; continue; }
        if (ch>='a' && ch<='z') {black=1; ch=(char)(ch-32);}
        switch(ch) {
            case 'P':type=CHESS_PAWN;break; case 'N':type=CHESS_KNIGHT;break;
            case 'B':type=CHESS_BISHOP;break; case 'R':type=CHESS_ROOK;break;
            case 'Q':type=CHESS_QUEEN;break; case 'K':type=CHESS_KING;break;
            default:return 0;
        }
        if (c>=8) return 0;
        p.board[sq_at(r,c++)]=color_piece(type,black);
        if(type==CHESS_KING) { if(black)++black_king;else ++white_king; }
    }
    if (r!=0 || c!=8 || *s++!=' ' || white_king!=1 || black_king!=1) return 0;
    if (*s=='w')p.turn=CHESS_WHITE;
    else if(*s=='b')p.turn=CHESS_BLACK;
    else return 0;
    ++s; if (*s++!=' ') return 0;
    if (*s=='-') ++s;
    else {
        while (*s && *s!=' ') {
            switch(*s++) {
                case 'K':p.castling|=1;break;case 'Q':p.castling|=2;break;
                case 'k':p.castling|=4;break;case 'q':p.castling|=8;break;
                default:return 0;
            }
        }
    }
    if (*s++!=' ') return 0;
    if (*s=='-')++s;
    else {
        if(s[0]<'a'||s[0]>'h'||(s[1]!='3'&&s[1]!='6'))return 0;
        p.ep_square=(uint8_t)((s[1]-'1')*8 + (s[0]-'a'));
        s+=2;
    }
    if (*s==' ') {
        ++s; if(!read_uint(&s,&h))return 0;
        if(*s==' ') {++s;if(!read_uint(&s,&full)||full==0)return 0;}
    }
    if (*s!='\0' || h>150) return 0;
    p.halfmove_clock=(uint16_t)h; p.fullmove_number=(uint16_t)full;
    /* Cannot infer past repeated positions from a FEN, only the current one. */
    g->pos=p; g->adjudicated=CHESS_ONGOING; g->history_count=0;
    remember_position(g);
    return 1;
}
int chess_parse_uci(const char *s, int *from, int *to, int *promotion) {
    int p=0;
    if (!s || s[0]<'a'||s[0]>'h'||s[1]<'1'||s[1]>'8'||
        s[2]<'a'||s[2]>'h'||s[3]<'1'||s[3]>'8')return 0;
    if (s[4]) {
        if (s[5])return 0;
        switch(s[4]) {
            case 'q':case 'Q':p=CHESS_QUEEN;break;
            case 'r':case 'R':p=CHESS_ROOK;break;
            case 'b':case 'B':p=CHESS_BISHOP;break;
            case 'n':case 'N':p=CHESS_KNIGHT;break;
            default:return 0;
        }
    }
    *from=(s[1]-'1')*8+(s[0]-'a');
    *to=(s[3]-'1')*8+(s[2]-'a');
    *promotion=p;
    return 1;
}
