% Quy tắc đạo hàm 
% Biểu thức dạng:
% const(C), var(X), add(E1, E2),
% sub(E1, E2), mul(E1, E2), div(E1, E2),
% pow(E1, n), exp(E), log(E),
% sin(E), cos(E), tan(E), cot(E), ln(E)

:- ensure_loaded(rules).

% d(Expr, Var, DExpr, TraceIds)

% Đạo hàm cơ bản

% Đạo hàm của hằng số
d(const(_C), _X, const(0), [d_const]).

% Đạo hàm của biến
d(var(X), X, const(1), [d_var]).

% Đạo hàm của biến khác
d(var(Y), X, const(0), [d_other_var]) :- Y \= X.

% Đạo hàm của tổng
d(add(E1, E2), X, add(DE1, DE2), [d_sum|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

% Đạo hàm của hiệu
d(sub(E1, E2), X, sub(DE1, DE2), [d_sub|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

% Đạo hàm của tích với hằng số
d(mul(const(C), E), X, mul(const(C), DE), [d_const_mul|Trace]) :-
    d(E, X, DE, Trace).

% Đạo hàm của tích
d(mul(E1, E2), X, add(mul(DE1, E2), mul(E1, DE2)), [d_product|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

% Đạo hàm của 1/x: d(1/x) = -1/x^2
d(div(const(1), var(X)), X, div(const(-1), pow(var(X), 2)), [d_reciprocal]) :-
    atom(X).

% Đạo hàm của thương (quy tắc tổng quát - đặt sau các quy tắc đặc biệt)
d(div(E1, E2), X, div(sub(mul(DE1, E2), mul(E1, DE2)), pow(E2, 2)), [d_quotient|Trace]) :-
    d(E1, X, DE1, TE1),
    d(E2, X, DE2, TE2),
    append(TE1, TE2, Trace).

% Đạo hàm của lũy thừa: d(x^n) = n*x^(n-1)
% Hỗ trợ cả pow(var(X), const(N)) và pow(var(X), N)
d(pow(var(X), const(N)), X, mul(const(N), pow(var(X), const(N1))), [d_power]) :- 
    number(N),
    N =\= 0,
    atom(X),
    N1 is N - 1.
d(pow(var(X), N), X, mul(const(N), pow(var(X), N1)), [d_power]) :- 
    number(N),
    N =\= 0,
    atom(X),
    N1 is N - 1.

% Đạo hàm của a^x (với a là hằng số)
d(pow(const(A), var(X)), X, mul(pow(const(A), var(X)), ln(const(A))), [d_ax]) :-
    number(A),
    A > 0,
    A =\= 1.

% Đạo hàm của hàm mũ e^x
d(exp(E), X, mul(exp(E), DE), [d_exponential|Trace]) :-
    d(E, X, DE, Trace).

% Đạo hàm của hàm logarit
d(ln(E), X, div(DE, E), [d_logarithm|Trace]) :-
    d(E, X, DE, Trace).

% Đạo hàm của hàm sin
d(sin(E), X, mul(cos(E), DE), [d_sin|Trace]) :-
    d(E, X, DE, Trace).

% Đạo hàm của hàm cos
d(cos(E), X, mul(mul(const(-1), sin(E)), DE), [d_cos|Trace]) :-
    d(E, X, DE, Trace).

% Đạo hàm của căn bậc 2: d(sqrt(u)) = d(u) / (2*sqrt(u))
d(sqrt(E), X, div(DE, mul(const(2), sqrt(E))), [d_sqrt|Trace]) :-
    d(E, X, DE, Trace).
