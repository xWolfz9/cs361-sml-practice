3;
3+2;
Math.sqrt(2.0);
not(true);
true andalso false;

val three = 3;
three;
val five = 3+2;
three + five;

fun double(x) = 2*x;
double(222);

fun max(x:int,y:int,z:int) =
  if ((x>y) andalso (x>z)) then x
  else (if (y>z) then y else z);
max(3,2,2);

fun factorial(x) = if x=0 then 1
  else x*factorial(x-1);
factorial(5);
factorial(10);

fun fib(n) =
  if n=0 orelse n = 1
  then n
  else fib(n-1) + fib(n-2);

fib(24);

fun sum(n) =
  if n = 0 then 0
  else n + sum(n-1);

sum(46340);

fun gcd(m,n):int = if m=n then n
  else if m>n then gcd(m-n,n)
  else gcd(m,n-m);

gcd(12,30);
gcd(1,20);
gcd(126,2357);
gcd(125,56345);

val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");

#1(t1);
#1(t2);
#2(t2);
#2(#2(t2));
#3(t3);

[1,2,3];
[true, false, true];
[[1,2,3],[4,5],[6]];

[];
nil;

hd[1,2,3];
hd[[1,2],[3]];
tl[1,2,3];
tl[[1,2],[3]];
hd;
tl;

5::[];
1::[2,3];
[1,2]::[[3],[4,5,6,7]];

[1,2,3]=[1,2,3];
[1,2]=[2,1];
tl[1] = [];

[1,2,3]=1::[2,3];

fun concat(x,y) = if x=[] then y
  else hd(x)::concat(tl(x),y);

concat([1,2],[3]);
concat([1,2],[3,4,5]);
concat([],[1,2]);
concat([1,2],[]);

concat([],[]);

fun concat([],L) = L
  | concat(h::t,L) = h::concat(t,L);

concat([1,2],[3,4,5]);
concat([],[1,2]);
concat([1,2],[]);

(*new*)

fun length(L) =
  if (L=nil) then 0
  else 1+length(tl(L));
 
length[1,2,3];
length[[5],[4],[3],[2,1]];
length[];
 
fun doubleall(L) =
  if L=[] then []
  else (2*hd(L))::doubleall(tl(L));
 
doubleall[1,3,5,7];
 
fun reverse(L) =
  if L = nil then nil
  else reverse(tl(L)) @ [hd(L)];
 
reverse [1,2,3];
reverse nil;
 
(1,2) = (2,3);
[1, 2] = [1, 2, 3];
[1, 2] <> [1, 2, 3];
 
fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];
 
reverse [1,2,3];
 
fun fact(0) = 1
  | fact(n) = n*fact(n-1);
 
fact(5);
 
fun reverse(L) =
  if L = nil then nil
  else reverse(tl(L)) @ [hd(L)];
 
fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];
 
reverse1 [1.0,2.0,3.0];
 
fun apply(f,L) =
  if (L=[]) then []
  else f(hd(L))::(apply(f,tl(L)));
 
fun square(x) = (x:int)*x;
 
apply(square,[2,3,4]);
 
apply(double,[1,3,5,7]);
 
map;
 
fun f(x) = if x = 0 then 1 else 5;
 
map f [1, 2, 4];