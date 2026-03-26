s(Sem)--> np(X, SemVP, Sem), vp(X,SemVP).
np --> pn.
np --> det, noun.
pn(vincent) --> [vincent].
pn(mia) --> [mia].

% what about representing something like 'my' (possessives)?

det(X,Restr,Scope,Some(X,and(Restr,Scope))) --> [a].
det(X,Restr,Scope,all(X,imp(Restr,Scope))) --> [every].

noun(X, woman(X))) --> [woman].
noun(X, footmassage(X))) --> [foot, massage].

vp(X,Sem) --> tv(X,Y,SemTV), np(Y, SemTV, Sem).
vp(X,Sem) --> iv(X, Sem).

iv(snort(_)) --> [snorts].
iv(walks(_)) --> [walks].
tv(loves(_,_)) --> [loves].

% Modified DCG for sentence S
s(Sem) --> np(Sem), vp(SemVP),
 {
  arg(1,SemVP,X),
  arg(1,Sem,X),
  arg(2,Sem,Matrix),
  arg(2,Matrix,SemVP)
 }.

np(Sem) --> pn(Sem).

vp(Sem) --> tv(Sem), np(SemNP),
 {
  arg(2, Sem, SemNP)
 }.

% Having some trouble understanding the arg(N,P,I) function, especially with the matrix...
vp(Sem) --> tv(SemTV), np(Sem),
 {
  arg(2,SemTV,X),
  arg(1,Sem,X),
  arg(2,Sem,Matrix),
  arg(2,Matrix,SemTV)
 }.

vp(Sem) --> iv(Sem).

% For some reason, this produces detForm(_A, detArg(noun(_A), _)).
% instead of detForm(X, and(noun(X), Y)).
% I'm not sure why. My code is the exact same as the book...
% Claude told me that 'X' is the books pretty printing...
% I'm not sure why. My code is the exact same as the book...
% Claude told me that 'X' is the books pretty printing...
np(Sem) --> det(Sem), noun(SemNoun),
  {
   arg(1,SemNoun,X),
   arg(1,Sem,X),
   arg(2,Sem,Matrix),
   arg(1,Matrix,SemNoun)
  }.




