% Name: Aniket Kumar | ERP: RU-25-10191
% Experiment 7: Greedy Best-First Search

edge(a,b).
edge(a,c).
edge(c,f).
edge(b,e).
edge(b,d).
edge(e,g).

h(b,4).
h(c,5).
h(f,1).
h(e,2).
h(d,3).
h(g,0).

best_first(Start,Goal) :-
    search([Start],Goal).

search([Goal|_],Goal) :-
    write(Goal).

search([Node|_],Goal):-
    write(Node),write(' -> '),
    find_best(Node,Next),
    search([Next],Goal).

find_best(Node,Next) :-
    edge(Node,Next),h(Next,H),
    \+ (edge(Node,Other),h(Other,H2),H2<H).

% Query : best_first(a,g).
