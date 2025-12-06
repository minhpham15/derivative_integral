:- module(parser, [parse_expr/2]).

% parse_expr(+String, -Ast)
parse_expr(String, Ast) :-
    string_codes(String, Codes),
    phrase(expr(Ast), Codes),
    !.
parse_expr(S, _) :-
    format("Khong the phan tich bieu thuc: ~w~n", [S]),
    fail.

% ============ Grammar ============

% Expr = Term ((+|-) Term)
expr(Ast) --> ws, term(T), ws, expr_rest(T, Ast).

expr_rest(Acc, Ast) -->
      "+", ws, term(T), { Acc1 = add(Acc,T) }, ws, expr_rest(Acc1, Ast)
    ; "-", ws, term(T), { Acc1 = add(Acc,mul(const(-1),T)) }, ws, expr_rest(Acc1, Ast)
    ; { Ast = Acc }.


% Term = Factor ((*|\) Factor)
term(Ast) --> factor(F), ws, term_rest(F, Ast).

term_rest(Acc, Ast) -->
      "*", ws, factor(F), { Acc1 = mul(Acc,F) }, ws, term_rest(Acc1, Ast)
    ; "/", ws, factor(F), { Acc1 = div(Acc,F) }, ws, term_rest(Acc1, Ast)
    ; { Ast = Acc }.

% Factor = '-' Factor | Power
factor(Ast) -->
      "-", ws, factor(F), { Ast = mul(const(-1), F) }
    ; power(Ast).

% Power = Atom ('^' exponent)?
power(Ast) -->
      atom(A), ws, "^", ws, exponent(Exp), { Ast = pow(A, Exp) }
    ; atom(A), { Ast = A }.

% Exponent = factor | atom
% Hỗ trợ: x^3, 4^x, x^(2+3), v.v.
exponent(Exp) -->
      "(", ws, expr(Exp), ws, ")"  % Biểu thức trong ngoặc
    ; atom(Exp)                     % Atom (var x, số, hoặc hàm)
    ; integer(N), { Exp = const(N) }.  % Số nguyên trực tiếp

atom(sin(E)) -->
    "sin", ws, "(", ws, expr(E), ws, ")".

atom(cos(E)) -->
    "cos", ws, "(", ws, expr(E), ws, ")".

atom(ln(E)) -->
    "ln",  ws, "(", ws, expr(E), ws, ")".

atom(exp(E)) -->
    "exp", ws, "(", ws, expr(E), ws, ")".

atom(sqrt(E)) -->
    "sqrt", ws, "(", ws, expr(E), ws, ")".

atom(Ast) -->
      "(", ws, expr(Ast), ws, ")"
    ; "x", { Ast = var(x) }
    ; number(Ast).

% biến x
var_x(var(x)) --> "x".

% hằng số
number(const(N)) --> integer(N).

% integer parsing
integer(N) --> digits(Cs), { number_codes(N, Cs) }.

digits([D|Ds]) --> digit(D), !, digits_rest(Ds).
digits_rest([D|Ds]) --> digit(D), !, digits_rest(Ds).
digits_rest([]) --> [].

digit(D) --> [D], { code_type(D, digit) }.

% whitespace
ws --> [C], { code_type(C, space) }, !, ws.
ws --> [].