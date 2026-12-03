
edge('Makkah','Madinah').
edge('Madinah','Makkah').
edge('Makkah','Riyadh').
edge('Madinah','Taif').
edge('Madinah','Tabuk').
edge('Tabuk','Taif').
edge('Taif','Tabuk').
edge('Taif','Dammam').
edge('Al-Qatif','Madinah').
edge('Al-Qatif','Dammam').
edge('Dammam','Al-Qatif').
edge('Dammam','Riyadh').
edge('Riyadh','Dammam').

%

travel(From,To,Path):-
    path(From,To,[From],Path).

path(From,To,Visited,[From,To]):-
    edge(From,To).

path(From,To,Visited,[From|Path]):-
    edge(From,Z),
    not(member(Z,Visited)),
    path(Z,To,[Z|Visited],Path).
