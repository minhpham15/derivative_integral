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

simplify(sub(A,B), S, TraceAll) :-
    simplify(A, SA, TA),
    simplify(B, SB, TB),
    local_simplify_sub(SA, SB, S1, TLocal),
    append(TA, TB, T0),
    append(T0, TLocal, TraceAll),
    S = S1.

simplify(mul(A,B), S, TraceAll) :-
    simplify(A, SA, TA),
    simplify(B, SB, TB),
    local_simplify_mul(SA, SB, S1, TLocal),
    append(TA, TB, T0),
    append(T0, TLocal, TraceAll),
    S = S1.

simplify(div(A,B), S, TraceAll) :-
    simplify(A, SA, TA),
    simplify(B, SB, TB),
    local_simplify_div(SA, SB, S1, TLocal),
    append(TA, TB, T0),
    append(T0, TLocal, TraceAll),
    S = S1.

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

simplify(sqrt(E), sqrt(SE), Trace) :-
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

% sub
local_simplify_sub(E, const(0), E, [s_sub0_right]) :- !.
local_simplify_sub(const(0), E, mul(const(-1), E), [s_sub0_left]) :- !.
local_simplify_sub(const(A), const(B), const(C), [s_subc]) :-
    number(A), number(B), C is A - B, !.
local_simplify_sub(A, B, sub(A,B), []).

% mul
local_simplify_mul(const(0), _E, const(0), [s_mul0_left]) :- !.
local_simplify_mul(_E, const(0), const(0), [s_mul0_right]) :- !.
local_simplify_mul(const(1), E, E, [s_mul1_left]) :- !.
local_simplify_mul(E, const(1), E, [s_mul1_right]) :- !.
local_simplify_mul(const(A), const(B), const(C), [s_mulc]) :-
    number(A), number(B), C is A * B, !.
% Rút gọn mul với div hằng số: mul(div(const(A), const(B)), E) = mul(const(A/B), E)
local_simplify_mul(div(const(A), const(B)), E, mul(const(C), E), [s_muldiv]) :-
    number(A), number(B), B =\= 0,
    C is A / B, !.
local_simplify_mul(E, div(const(A), const(B)), mul(E, const(C)), [s_muldiv_right]) :-
    number(A), number(B), B =\= 0,
    C is A / B, !.
local_simplify_mul(A, B, mul(A,B), []).

% div
local_simplify_div(_E, const(0), _, [s_div0]) :-
    !, fail.  % Chia cho 0 - không hợp lệ
local_simplify_div(E, const(1), E, [s_div1]) :- !.
local_simplify_div(const(A), const(B), const(C), [s_divc]) :-
    number(A), number(B), B =\= 0,
    C is A / B, !.
local_simplify_div(A, B, div(A,B), []).

% pow
local_simplify_pow(E, 1, E, [s_pow1]) :- !.
local_simplify_pow(E, N, pow(E,N), []).
