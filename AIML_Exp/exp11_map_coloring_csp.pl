% Name: Aniket Kumar | ERP: RU-25-10191
% Experiment 11: Map-Coloring as a CSP (backtracking)

color(red).
color(green).
color(blue).

diff(X,Y):-
    X\=Y.

map(A,B,C,D):-
    color(A),
    color(B),
    color(C),
    color(D),
    diff(A,B),
    diff(A,C),
    diff(C,D),
    diff(B,D),
    diff(B,C).

% Query : map(A,B,C,D).
