% Quy tắc nguyên hàm, tích phân
% Biểu thức dạng:
% const(C), var(X), add(E1, E2),
% sub(E1, E2), mul(E1, E2), div(E1, E2),
% pow(E1, n), exp(E), log(E), ln(E),
% sin(E), cos(E), tan(E), cot(E)

:- ensure_loaded(rules).

% int(Expr, Var, ResultExpr, TraceIds)

% Nguyên hàm cơ bản

int(const(C), X, mul(const(C), var(X)), [int_const]) :- 
    atom(X).
    number(C).

int(pow(var(X), N), X, div(pow(var(X), N1), const(N1)), [int_power]) :- 
    number(N), 
    N =\= -1,
    N1 is N + 1.

int(div(const(1), var(X)), X, ln(abs(var(X))), [int_reverse_var]) :- 
    atom(X).

int(exp(var(X)), X, exp(var(X)), [int_exponential]) :- 
    atom(X).

int(sin(var(X)), X, mul(const(-1), cos(var(X))), [int_sin]) :- 
    atom(X).

int(cos(var(X)), X, sin(var(X)), [int_cos]) :- 
    atom(X).

int(pow(add(mul(const(A), var(X)), const(B)), N), X, div(pow(add(mul(const(A), var(X)), const(B)), N1), mul(const(A), N1)), [int_pow_linear]) :- 
    number(N), 
    N =\= -1,
    N1 is N + 1.

int(sin(add(mul(const(A), var(X)), const(B))), X, div(mul(const(-1), cos(add(mul(const(A), var(X)), const(B)))), const(A)), [int_sin_linear]) :- 
    number(A), A =\= 0,
    atom(X).

int(cos(add(mul(const(A), var(X)), const(B))), X, div(sin(add(mul(const(A), var(X)), const(B))), const(A)), [int_cos_linear]) :- 
    number(A), A =\= 0,
    atom(X).

int(div(const(1), add(mul(const(A), var(X)), const(B))), X, mul(const(K), ln(abs(add(mul(const(A), var(X)), const(B))))), X, [int_reciprocal_linear]) :- 
    number(A), A =\= 0,
    number(B),
    atom(X),
    K is 1/A.

int(pow(const(A), var(X)), X, div(pow(const(A), var(X)), ln(const(A))), [int_ax]) :- 
    number(A), A > 0, A =\= 1,
    atom(X).

    