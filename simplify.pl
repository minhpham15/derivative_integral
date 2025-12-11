% ============================================
% simplify.pl - Rút gọn biểu thức
% simplify(Expr, Simplified).
% simplify(Expr, Simplified, TraceIds).
% ============================================

:- ensure_loaded(rules).

% Helper: Tính ước chung lớn nhất (GCD) của hai số dương
gcd(A, 0, A) :- A >= 0, !.
gcd(0, B, B) :- B >= 0, !.
gcd(A, B, G) :-
    A >= 0, B > 0,
    R is A mod B,
    gcd(B, R, G).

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
    (   N = const(C) ->
        simplify(C, SC, TC),
        append(TE, TC, T0),
        local_simplify_pow(SE, SC, S1, TLocal),
        append(T0, TLocal, TraceAll)
    ;   local_simplify_pow(SE, N, S1, TLocal),
        append(TE, TLocal, TraceAll)
    ),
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
% Rút gọn phép nhân liên tiếp với hằng số: mul(const(A), mul(E, const(B))) → mul(const(C), E)
local_simplify_mul(const(A), mul(E, const(B)), mul(const(C), E), [s_mul_const_assoc]) :-
    number(A), number(B),
    C is A * B, !.
% Rút gọn phép nhân liên tiếp với hằng số: mul(mul(const(A), E), const(B)) → mul(const(C), E)
local_simplify_mul(mul(const(A), E), const(B), mul(const(C), E), [s_mul_const_assoc_left]) :-
    number(A), number(B),
    C is A * B, !.
% Rút gọn phép nhân liên tiếp với hằng số: mul(E, mul(const(A), const(B))) → mul(const(C), E)
local_simplify_mul(E, mul(const(A), const(B)), mul(const(C), E), [s_mul_const_assoc_right]) :-
    number(A), number(B),
    C is A * B, !.
% Rút gọn phép nhân liên tiếp: mul(mul(A, B), C) → mul(A, mul(B, C)) để tính toán dễ hơn
local_simplify_mul(mul(A, B), C, mul(A, mul(B, C)), [s_mul_assoc]) :-
    (   A = const(_) ; B = const(_) ; C = const(_)
    ), !.
local_simplify_mul(A, mul(B, C), mul(A, mul(B, C)), [s_mul_assoc_right]) :-
    (   A = const(_) ; B = const(_) ; C = const(_)
    ), !.
local_simplify_mul(A, B, mul(A,B), []).

% div
local_simplify_div(_E, const(0), _, [s_div0]) :-
    !, fail.  % Chia cho 0 - không hợp lệ
local_simplify_div(E, const(1), E, [s_div1]) :- !.
local_simplify_div(const(A), const(B), const(C), [s_divc]) :-
    number(A), number(B), B =\= 0,
    C is A / B, !.
% Rút gọn chia hết: div(mul(const(A), E), const(A)) → E (nếu A != 0)
local_simplify_div(mul(const(A), E), const(A), E, [s_div_factor]) :-
    number(A), A =\= 0, !.
local_simplify_div(mul(E, const(A)), const(A), E, [s_div_factor_right]) :-
    number(A), A =\= 0, !.
% Rút gọn phân số: div(mul(const(A), E), const(B)) → rút gọn bằng GCD
local_simplify_div(mul(const(A), E), const(B), Result, [s_div_factor_const]) :-
    number(A), number(B), B =\= 0,
    A1 is abs(A), B1 is abs(B),
    gcd(A1, B1, G),
    (   G =:= B1 ->
        % Chia hết: tính A/B và nhân với E
        C is A // B,
        (   C =:= 1 ->
            Result = E
        ;   C =:= -1 ->
            Result = mul(const(-1), E)
        ;   Result = mul(const(C), E)
        )
    ;   % Rút gọn phân số
        A2 is A // G, B2 is B // G,
        (   B2 =:= 1 ->
            Result = mul(const(A2), E)
        ;   Result = div(mul(const(A2), E), const(B2))
        )
    ), !.
local_simplify_div(mul(E, const(A)), const(B), Result, [s_div_factor_const_right]) :-
    number(A), number(B), B =\= 0,
    A1 is abs(A), B1 is abs(B),
    gcd(A1, B1, G),
    (   G =:= B1 ->
        % Chia hết: tính A/B và nhân với E
        C is A // B,
        (   C =:= 1 ->
            Result = E
        ;   C =:= -1 ->
            Result = mul(const(-1), E)
        ;   Result = mul(const(C), E)
        )
    ;   % Rút gọn phân số
        A2 is A // G, B2 is B // G,
        (   B2 =:= 1 ->
            Result = mul(const(A2), E)
        ;   Result = div(mul(const(A2), E), const(B2))
        )
    ), !.
local_simplify_div(A, B, div(A,B), []).

% pow
% Xử lý khi N là số
local_simplify_pow(E, 1, E, [s_pow1]) :- !.
local_simplify_pow(E, const(1), E, [s_pow1_const]) :- !.
% Rút gọn pow(const(A), const(B)) → const(C) với C = A^B
local_simplify_pow(const(A), const(B), const(C), [s_powc]) :-
    number(A), number(B),
    C is A ** B, !.
% Rút gọn pow(const(A), N) → const(C) với C = A^N (N là số)
local_simplify_pow(const(A), N, const(C), [s_powc_num]) :-
    number(A), number(N),
    C is A ** N, !.
local_simplify_pow(E, N, pow(E,N), []).
