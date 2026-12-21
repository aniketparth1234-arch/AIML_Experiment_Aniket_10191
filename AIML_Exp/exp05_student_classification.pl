% Name: Aniket Kumar | ERP: RU-25-10191
% Experiment 5: Classify students as topper, average, fail

marks(aniket,99).
marks(aditya,98).
marks(amit,13).
marks(ankit,55).
marks(ayush,75).
marks(aman,35).

topper(Student):-
    marks(Student,Marks),
    Marks>=85.
average(Student):-
    marks(Student,Marks),
    Marks<85,
    Marks>40.
fail(Student):-
    marks(Student,Marks),
    Marks<40.

% Query : topper(X).
%         average(aditya).
%         fail(aman).
