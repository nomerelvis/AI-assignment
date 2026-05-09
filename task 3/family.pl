% Facts

male(john).
male(peter).
male(mike).

female(mary).
female(susan).
female(linda).

parent(john, peter).
parent(mary, peter).

parent(john, susan).
parent(mary, susan).

parent(peter, mike).
parent(linda, mike).

% Rules

father(X, Y) :-
    parent(X, Y),
    male(X).

mother(X, Y) :-
    parent(X, Y),
    female(X).

grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.
