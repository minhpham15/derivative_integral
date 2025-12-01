% Quy tắc đạo hàm 
% Biểu thức dạng:
% const(C), var(X), add(E1, E2),
% sub(E1, E2), mul(E1, E2), div(E1, E2),
% pow(E1, n), exp(E), log(E),
% sin(E), cos(E), tan(E), cot(E), ln(E)

:- ensure_loaded(rules).

% d(Expr, Var, DExpr, TraceIds)

% Đạo hàm cơ bản

d(const(_C), _X, const(0), [d_const]).
d(var(X), X, const(1), [d_var]).
d(var(Y), X, const(0), [d_other_var]) :- Y \= X.

d(add(E1, E2), X, add(DE1, DE2), [d_sum|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

d(sub(E1, E2), X, sub(DE1, DE2), [d_sub|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

d(mul(E1, E2), X, add(mul(DE1, E2), mul(E1, DE2)), [d_product|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

d(div(E1, E2), X, div(sub(mul(DE1, E2), mul(E1, DE2)), pow(E2, 2)), [d_quotient|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

d(pow(var(X), const(N)), X, mul(const(N), pow(var(X), N1)), [d_power]) :- 
    number(N), 
    N =\= 0, 
    N1 is N - 1.

