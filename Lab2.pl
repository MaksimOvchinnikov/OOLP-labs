% Лабораторная работа 2. Задания 1–3

% Задание 1. Целое число в неотрицательной целой степени.
% Нулевая степень даёт 1, в том числе при основании 0.
integer_power(Base, Exponent, Result) :-
    integer(Base),
    integer(Exponent),
    Exponent >= 0,
    power_acc(Base, Exponent, 1, Result).

power_acc(Base, Exponent, Acc, Result) :-
    (   Exponent =:= 0
    ->  Result = Acc
    ;   NextExponent is Exponent - 1,
        NextAcc is Acc * Base,
        power_acc(Base, NextExponent, NextAcc, Result)
    ).

% Задание 2. Сумма целых чисел от 1 до N.
% Для N = 0 сумма пустого диапазона равна 0.
sum_to(N, Sum) :-
    integer(N),
    N >= 0,
    sum_to_acc(N, 0, Sum).

sum_to_acc(N, Acc, Sum) :-
    (   N =:= 0
    ->  Sum = Acc
    ;   Previous is N - 1,
        NextAcc is Acc + N,
        sum_to_acc(Previous, NextAcc, Sum)
    ).

% Задание 3. Сумма положительных нечётных чисел, не превышающих N.
sum_odds_to(N, Sum) :-
    integer(N),
    N >= 0,
    LargestOdd is N - (1 - N mod 2),
    sum_odds_acc(LargestOdd, 0, Sum).

sum_odds_acc(Odd, Acc, Sum) :-
    (   Odd < 1
    ->  Sum = Acc
    ;   Previous is Odd - 2,
        NextAcc is Acc + Odd,
        sum_odds_acc(Previous, NextAcc, Sum)
    ).
