% Name: Aniket Kumar | ERP: RU-25-10191
% Experiment 1: Simple Knowledge Base using facts, predicates, clauses, goals (Student-Course Database)

student(aniket).
student(aditya).
student(amit).
student(aman).

branch(cse).
branch(ai).
branch(ds).
branch(cs).

enroll(aniket,ai).
enroll(aniket,cse).
enroll(aditya,ds).
enroll(amit,ai).

count:-findall(X,enroll(X,ai),List),length(List,C),write(C).

% Query : count
