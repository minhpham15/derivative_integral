% ui.pl - Giao diện dòng lệnh cho hệ đạo hàm / tích phân

:- ensure_loaded(derivative).
:- ensure_loaded(integral).
:- ensure_loaded(prettier).
:- ensure_loaded(simplify).
:- ensure_loaded(parser).

% Điểm vào chính
start_ui :-
    nl,
    writeln('===== He co so tri thuc Dao ham / Tich phan co ban ====='),
    main_loop.

% Vòng lặp menu
main_loop :-
    nl,
    writeln('Chon chuc nang:'),
    writeln('  1. Dao ham'),
    writeln('  2. Nguyen ham, Tich phan'),
    writeln('  0. Thoat'),
    write('> '),
    read_line_to_string(user_input, Line),
    (   Line = "" ->
            main_loop         
    ;   catch(number_string(Choice, Line), _, fail) ->
            handle_choice(Choice)
    ;   writeln('Lua chon khong hop le.'), main_loop
    ).

    handle_choice(0) :- !.
    handle_choice(1) :- !, do_derivative, main_loop.
    handle_choice(2) :- !, do_integral, main_loop.
    handle_choice(_) :-
        writeln('Lua chon khong hop le.'), main_loop.

% ---------------------------
%  Chuc nang DAO HAM
% ---------------------------

do_derivative :-
    nl,
    writeln('--- Che do DAO HAM ---'),
    writeln('Nhap bieu thuc, sau do nhan Enter'),
    writeln('Ho tro: +, -, *, /, ^, (), integer, x, sin, cos, ln, exp, sqrt'),
    writeln('Vi du: (x^3 + 5*x)'),
    write('Expr = '),
    read_line_to_string(user_input, S),
    (   S = "" ->
            writeln('Vui long nhap bieu thuc.')
    ;   parse_expr(S, Expr) ->
            nl, writeln('Bieu thuc goc:'), 
            show_expr(Expr), nl,
            (
                d(Expr, x, D, Trace)
            ->  nl, writeln('Dao ham (chua rut gon):'),
                show_expr(D), nl,
                simplify(D, SD),
                nl, writeln('Dao ham (da rut gon):'),
                show_expr(SD), nl,
                nl, writeln('Cac cong thuc dao ham duoc su dung:'), print_trace(Trace, derivative)
            ;   nl, writeln('Khong ap dung duoc quy tac dao ham cho bieu thuc nay.')
            )
        ;   writeln('Khong the phan tich bieu thuc.')
    ).     
  

% ---------------------------
%  Chuc nang TICH PHAN
% ---------------------------

do_integral :-
    nl,
    writeln('--- Che do TICH PHAN ---'),
    writeln('Nhap bieu thuc, sau do nhan Enter'),
    writeln('Ho tro: +, -, *, /, ^, (), integer, x, sin, cos, ln, exp, sqrt'),
    writeln('Vi du: (3*x^2 + 5*x)'),
    write('Expr = '),
    read_line_to_string(user_input, S),
    (   S = "" ->
        writeln('Vui long nhap bieu thuc.')
    ;   parse_expr(S, Expr) ->
            nl, writeln('Bieu thuc goc:'),
            show_expr(Expr), nl,
            (
                intg(Expr, x, I, Trace) ->
                nl, writeln('Nguyen ham (chua rut gon):'),
                show_expr(I), nl,
                simplify(I, SI),
                nl, writeln('Nguyen ham (da rut gon):'),
                show_expr(SI), nl,
                nl, writeln('Cac cong thuc tich phan duoc su dung:'), print_trace(Trace, integral)
            ;   nl, writeln('Khong ap dung duoc quy tac tich phan cho bieu thuc nay.')
            )
    ;   writeln('Khong the phan tich bieu thuc.')
    ).     

% In mô tả chi tiết các rule đã sử dụng
print_trace([], _).
print_trace([Id | Rest], Type) :-
    (   rule(Id, Type, Pattern, Note)
    ->  format(" • Rule: ~w~n", [Id]),
        format("   Cong thuc: ~w~n", [Pattern]),
        format("   Mo ta: ~w~n~n", [Note])
    ;   format(" • Rule khong ton tai: ~w~n", [Id])
    ),
    print_trace(Rest, Type).