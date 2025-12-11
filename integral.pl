% Quy tắc nguyên hàm, tích phân
% Biểu thức dạng:
% const(C), var(X), add(E1, E2),
% sub(E1, E2), mul(E1, E2), div(E1, E2),
% pow(E1, n), exp(E), log(E), ln(E),
% sin(E), cos(E), tan(E), cot(E)

:- ensure_loaded(rules).

% intg(Expr, Var, ResultExpr, TraceIds)
% Nguyên hàm cơ bản

% Nguyên hàm của một tổng
 intg(add(E1,E2), X, add(I1,I2), [intg_sum|Trace]) :-
     intg(E1, X, I1, T1),
     intg(E2, X, I2, T2),
     append(T1, T2, Trace).

% Nguyên hàm của một hằng số nhân với một biểu thức
 intg(mul(const(C), E), X, mul(const(C), IE), [intg_const_mul|Trace]) :-
     number(C),
     intg(E, X, IE, Trace).

% Nguyên hàm của một biểu thức chia cho hằng số
intg(div(E, const(C)), X, div(IE, const(C)), [intg_const_div|Trace]) :-
    number(C),
    C =\= 0,
    intg(E, X, IE, Trace).

% Nguyên hàm của hằng số
intg(const(C), X, mul(const(C), var(X)), [intg_const]) :- 
    atom(X).

% Nguyên hàm của lũy thừa
% Xử lý trường hợp N là const(C)
intg(pow(var(X), const(N)), X, div(pow(var(X), const(N1)), const(N1)), [intg_power]) :- 
    number(N),
    N =\= -1,
    N1 is N + 1,
    atom(X).
% Xử lý trường hợp N là số trực tiếp
intg(pow(var(X), N), X, div(pow(var(X), N1), const(N1)), [intg_power]) :- 
    number(N),
    N =\= -1,
    N1 is N + 1,
    atom(X).

% Nguyên hàm lũy thừa của hàm tuyến tính
intg(pow(add(mul(const(A), var(X)), const(B)), N), X, div(pow(add(mul(const(A), var(X)), const(B)), N1), mul(const(A), N1)), [intg_pow_linear]) :- 
    N =\= -1,
    N1 is N + 1,
    number(A),
    number(B),
    atom(X).

% Nguyên hàm của x
intg(var(X), X, div(pow(var(X), 2), const(2)), [intg_var]) :- 
    atom(X).

% Nguyên hàm của 1/x
intg(div(const(1), var(X)), X, ln(abs(var(X))), [intg_reverse_var]) :- 
    atom(X).

% Nguyên hàm của e^x
intg(exp(var(X)), X, exp(var(X)), [intg_exponential]) :- 
    atom(X).

% Nguyên hàm của sin(x)
intg(sin(var(X)), X, mul(const(-1), cos(var(X))), [intg_sin]) :- 
    atom(X).

% Nguyên hàm của cos(x)
intg(cos(var(X)), X, sin(var(X)), [intg_cos]) :- 
    atom(X).

% Nguyên hàm của (ax + b)^n
intg(pow(add(mul(const(A), var(X)), const(B)), N), X, div(pow(add(mul(const(A), var(X)), const(B)), N1), mul(const(A), N1)), [intg_pow_linear]) :- 
    N =\= -1,
    N1 is N + 1.

% Nguyên hàm của sin(ax + b)
intg(sin(add(mul(const(A), X), const(B))), X, div(mul(const(-1), cos(add(mul(const(A), X), const(B)))), const(A)), [intg_sin_linear]) :- 
    A =\= 0,
    atom(X).

% Nguyên hàm của cos(ax + b)
intg(cos(add(mul(const(A), X), const(B))), X, div(sin(add(mul(const(A), X), const(B))), const(A)), [intg_cos_linear]) :- 
    A =\= 0,
    atom(X).

% Nguyên hàm của 1/(ax + b)
intg(div(const(1), add(mul(const(A), X), const(B))), X, mul(const(K), ln(abs(add(mul(const(A), X), const(B))))), [intg_reciprocal_linear]) :- 
    A =\= 0,
    atom(X),
    K is 1/A.

% Nguyên hàm của a^x
intg(pow(const(A), X), X, div(pow(const(A), X), ln(const(A))), [intg_ax]) :- 
    A > 0, A =\= 1,
    atom(X).

% Nguyên hàm của căn bậc 2: integral(sqrt(x))dx = (2/3) * x^(3/2)
% Biểu diễn x^(3/2) = x * sqrt(x)
intg(sqrt(var(X)), X, mul(div(const(2), const(3)), mul(var(X), sqrt(var(X)))), [intg_sqrt]) :-
    atom(X).

% Nguyên hàm của 1/sqrt(x): integral(1/sqrt(x))dx = 2*sqrt(x)
intg(div(const(1), sqrt(var(X))), X, mul(const(2), sqrt(var(X))), [intg_1_sqrt]) :-
    atom(X).

% Nguyên hàm của 1/(k*sqrt(x)): integral(1/(k*sqrt(x)))dx = (2/k)*sqrt(x)
intg(div(const(1), mul(const(K), sqrt(var(X)))), X, mul(div(const(2), const(K)), sqrt(var(X))), [intg_1_ksqrt]) :-
    number(K),
    K =\= 0,
    atom(X).

% Nguyên hàm của k/sqrt(x): integral(k/sqrt(x))dx = 2*k*sqrt(x)
intg(div(const(K), sqrt(var(X))), X, mul(mul(const(2), const(K)), sqrt(var(X))), [intg_k_sqrt]) :-
    number(K),
    atom(X).

    