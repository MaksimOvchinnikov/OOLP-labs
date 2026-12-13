% Лабораторная работа 1. Задания 1–3.
% Первый аргумент animal и animal_color — номер задачи.

% Задание 1.
animal(1, flash, dog).
animal(1, rover, dog).
animal(1, butsy, cat).
animal(1, star, horse).
animal_color(1, flash, black).
animal_color(1, butsy, brown).
animal_color(1, rover, red).
animal_color(1, star, white).

% Задание 2
animal(2, butsy, cat).
animal(2, corny, cat).
animal(2, mactevity, cat).
animal(2, flash, dog).
animal(2, rover, dog).
animal(2, spot, dog).
animal_color(2, butsy, brown).
animal_color(2, corny, black).
animal_color(2, mactevity, red).
animal_color(2, flash, spotted).
animal_color(2, rover, red).
animal_color(2, spot, white).

pet(Animal) :-
    animal(1, Animal, Kind),
    (Kind = dog ; Kind = cat).

is_animal(Animal) :-
    (pet(Animal) ; animal(1, Animal, horse)).

% Дизъюнкция в условии даёт варианты для Кейта.
% Из условия следует, что у него есть хотя бы один из этих вариантов.
ownership_candidate(tom, Animal) :-
    animal(1, Animal, dog),
    animal_color(1, Animal, Color),
    dif(Color, black).
ownership_candidate(keith, Animal) :-
    (animal(1, Animal, horse) ; animal_color(1, Animal, black)).

possible_owner_with_nonwhite_animal(Owner) :-
    ownership_candidate(Owner, Animal),
    is_animal(Animal),
    animal_color(1, Animal, Color),
    dif(Color, white).

owner(tom, Animal) :-
    animal(2, Animal, _),
    animal_color(2, Animal, Color),
    (Color = black ; Color = brown).
owner(keith, Dog) :-
    animal(2, Dog, dog),
    animal_color(2, Dog, Color),
    dif(Color, white),
    \+ owner(tom, Dog).
owner(alan, mactevity) :-
    \+ owner(keith, butsy),
    \+ pedigree(spot).

pedigree(Animal) :-
    (owner(tom, Animal) ; owner(keith, Animal)).

unowned_animal(Animal) :-
    animal(2, Animal, _),
    \+ owner(_, Animal).

% Задание 3.
man(ivan).
man(pavel).
man(oleg).
woman(anna).
woman(elena).

parent(ivan, pavel).
parent(ivan, oleg).
parent(ivan, elena).
parent(anna, pavel).
parent(anna, oleg).
parent(anna, elena).

father(Father, Child) :-
    parent(Father, Child),
    man(Father).

mother(Mother, Child) :-
    parent(Mother, Child),
    woman(Mother).

son(Son, Parent) :-
    parent(Parent, Son),
    man(Son).

daughter(Daughter, Parent) :-
    parent(Parent, Daughter),
    woman(Daughter).
