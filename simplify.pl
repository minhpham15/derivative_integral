% ============================================
% simplify.pl - Rút gọn biểu thức
% simplify(Expr, Simplified).
% simplify(Expr, Simplified, TraceIds).
% ============================================

:- ensure_loaded(rules).

% API chính (không cần trace)
simplify(E, S) :-
    simplify(E, S, _).

% --------------------------------------------
% simplify/3 - có trace
% --------------------------------------------

simplify(const(C), const(C), []).
simplify(var(X), var(X), []).

% Cấu trúc: rút gọn các nhánh con trước
simplify(add(A,B), S, TraceAll) :-
    simplify(A, SA, TA),
    simplify(B, SB, TB),
    local_simplify_add(SA, SB, S1, TLocal),
    append(TA, TB, T0),
    append(T0, TLocal, TraceAll),
    S = S1.

simplify(sub(A,B), sub(SA,SB), TraceAll) :-
    simplify(A, SA, TA),
    simplify(B, SB, TB),
    append(TA, TB, TraceAll).

simplify(mul(A,B), S, TraceAll) :-
    simplify(A, SA, TA),
    simplify(B, SB, TB),
    local_simplify_mul(SA, SB, S1, TLocal),
    append(TA, TB, T0),
    append(T0, TLocal, TraceAll),
    S = S1.

simplify(div(A,B), div(SA,SB), TraceAll) :-
    simplify(A, SA, TA),
    simplify(B, SB, TB),
    append(TA, TB, TraceAll).

simplify(pow(E,N), S, TraceAll) :-
    simplify(E, SE, TE),
    local_simplify_pow(SE, N, S1, TLocal),
    append(TE, TLocal, TraceAll),
    S = S1.

simplify(exp(E), exp(SE), Trace) :-
    simplify(E, SE, Trace).

simplify(ln(E), ln(SE), Trace) :-
    simplify(E, SE, Trace).

simplify(sin(E), sin(SE), Trace) :-
    simplify(E, SE, Trace).

simplify(cos(E), cos(SE), Trace) :-
    simplify(E, SE, Trace).

% Fallback: nếu chưa định nghĩa, giữ nguyên
simplify(E, E, []).

% --------------------------------------------
% Local simplify cho add/mul/pow (1 bước)
% --------------------------------------------

% add
local_simplify_add(const(0), E, E, [s_add0_left]) :- !.
local_simplify_add(E, const(0), E, [s_add0_right]) :- !.
local_simplify_add(const(A), const(B), const(C), [s_addc]) :-
    number(A), number(B), C is A + B, !.
local_simplify_add(A, B, add(A,B), []).

% mul
local_simplify_mul(const(0), _E, const(0), [s_mul0_left]) :- !.
local_simplify_mul(_E, const(0), const(0), [s_mul0_right]) :- !.
local_simplify_mul(const(1), E, E, [s_mul1_left]) :- !.
local_simplify_mul(E, const(1), E, [s_mul1_right]) :- !.
local_simplify_mul(const(A), const(B), const(C), [s_mulc]) :-
    number(A), number(B), C is A * B, !.
local_simplify_mul(A, B, mul(A,B), []).

% pow
local_simplify_pow(E, 1, E, [s_pow1]) :- !.
local_simplify_pow(E, N, pow(E,N), []).
