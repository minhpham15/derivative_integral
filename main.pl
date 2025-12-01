:- ensure_loaded(rules).
:- ensure_loaded(simplify).
:- ensure_loaded(derivative).
:- ensure_loaded(integral).
:- ensure_loaded(prettier).

demo_derivative :-
    Expr = add(pow(var(x), const(3)), mul(const(5), var(x))),
    % Expr = div(const(1), var(x)),
    % Expr = pow(var(x), 3),
    writeln('--- Bieu thuc goc ---'),
    show_expr(Expr), nl,
    d(Expr, x, D, Trace),
    writeln('--- Dao ham (chua rut gon) ---'),
    show_expr(D), nl,
    writeln('Trace:'), writeln(Trace),
    simplify(D, SD),
    writeln('--- Dao ham (da rut gon) ---'),
    show_expr(SD), nl.

demo_integral :-
    Expr = pow(var(x), const(3)),
    writeln('--- Bieu thuc goc ---'),
    show_expr(Expr), nl,
    int(Expr, x, I, Trace),
    writeln('--- Tich phan (chua rut gon) ---'),
    show_expr(I), nl,
    writeln('Trace:'), writeln(Trace),
    simplify(I, SI),
    writeln('--- Tich phan (da rut gon) ---'),
    show_expr(SI), nl.