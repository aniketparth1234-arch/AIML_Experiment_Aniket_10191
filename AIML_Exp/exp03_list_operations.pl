% Name: Aniket Kumar | ERP: RU-25-10191
% Experiment 3: append, reverse, member search and list length

% 1 --> append, insert, reverse list
list([1,2,3,4,5]).
append([],L,L).
append([H|T],L,[H|R]):-
    append(T,L,R).
insert_3rd(X,[A,B|T],[A,B,X|T]).
rev_list([],[]).
rev_list([H|T],R):-
    rev_list(T,R1),
    append(R1,[H],R).
% Query : list(L),append(L,[6,7],R).
%         list(L),insert_3rd(10,L,R).
%         list(L),rev_list(L,R).

% 2 --> member search and list length
mylist_ht([Head|Tail],Head,Tail).
mylist_t([_|Tail],Tail).
mylist_h([Head|_],Head).
mylist([1,2,3,4,5]).

search(X):-
    mylist(L),member(X,L).

mylength(N):-
    mylist(L),
    length(L,N).
% Query : search(3).
%         search(X).
%         mylength(N).
%         mylist_h([1,2,3,4,5],H).
%         mylist_ht([1,2,3,4,5,6,7],H,T).
