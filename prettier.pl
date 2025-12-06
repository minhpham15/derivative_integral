% ============================================
% prettier.pl - In biểu thức
% show_expr(+Expr).
% ============================================

show_expr(const(C)) :- write(C).
show_expr(var(X))   :- write(X).

show_expr(mul(const(-1), E)) :-
    write('-'),
    (   E = add(_,_)
    ;   E = sub(_,_)
    ->  write('('), show_expr(E), write(')')
    ;   show_expr(E)
    ).

show_expr(add(A,B)) :-
    write('('),
    show_expr(A),
    write(' + '),
    show_expr(B),
    write(')').

show_expr(sub(A,B)) :-
    write('('),
    show_expr(A),
    write(' - '),
    show_expr(B),
    write(')').

show_expr(mul(A,B)) :-
    write('('),
    show_expr(A),
    write(' * '),
    show_expr(B),
    write(')').

show_expr(div(A,B)) :-
    write('('),
    show_expr(A),
    write(' / '),
    show_expr(B),
    write(')').

show_expr(pow(E,N)) :-
    write('('),
    show_expr(E),
    write('^'),
    (   number(N) -> write(N)
    ;   show_expr(N)
    ),
    write(')').

show_expr(exp(E)) :-
    write('exp('),
    show_expr(E),
    write(')').

show_expr(ln(E)) :-
    write('ln('),
    show_expr(E),
    write(')').

show_expr(sin(E)) :-
    write('sin('),
    show_expr(E),
    write(')').

show_expr(cos(E)) :-
    write('cos('),
    show_expr(E),
    write(')').

show_expr(sqrt(E)) :-
    write('sqrt('),
    show_expr(E),
    write(')').

show_expr(abs(E)) :-
    write('|'),
    show_expr(E),
    write('|').
