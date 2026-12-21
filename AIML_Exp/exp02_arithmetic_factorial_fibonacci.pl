% Name: Aniket Kumar | ERP: RU-25-10191
% Experiment 2: Arithmetic operations, Factorial and Fibonacci using recursion

% 1 --> Arithmetic Operations
add(A,B,R):- R is A+B.   % add(1,2,R).
sub(A,B,S):- S is A-B.   % sub(1,2,S).
mul(A,B,M):- M is A*B.   % mul(1,2,M).
div(A,B,D):- D is A/B.   % div(1,2,D).
% Query : add(1,2,R),sub(1,2,S),mul(1,2,M),div(1,2,D).

% 2 --> Factorial
fact(0,1).
fact(N,F):-
    N>0,
    N1 is N-1,
    fact(N1,F1),
    F is N*F1.
% Query : fact(5,F).

% 3 --> Fibonacci
fib(0,0).
fib(1,1).
fib(N,F) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fib(N1, F1),
    fib(N2, F2),
    F is F1 + F2.
% Query : fib(7, X).
