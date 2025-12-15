n = 12; p = Prime[Range[n]]; \[Phi] = {7, 50, 5, 50, 7} \[Pi]/119;
x[u_, v_] :=
  Sum[Cos[2 \[Pi] u/p[[k]] + \[Phi][[1 + Mod[k, 5]]]] Sin[
     2 \[Pi] v/p[[k]] + \[Phi][[1 + Mod[k + 1, 5]]]], {k, n}];
y[u_, v_] :=
  Sum[Sin[2 \[Pi] u/p[[k]] + \[Phi][[1 + Mod[k, 5]]]] Cos[
     2 \[Pi] v/p[[k]] + \[Phi][[1 + Mod[k + 1, 5]]]], {k, n}];
z[u_, v_] :=
  Sum[Cos[2 \[Pi] (u + v)/p[[k]] + \[Phi][[1 + Mod[k + 2, 5]]]], {k,
    n}];
r[u_, v_] := 1/2 (1 + Sin[2 \[Pi] x[u, v]/650 + \[Pi]/6]);
g[u_, v_] := 1/2 (1 + Sin[2 \[Pi] y[u, v]/550 + \[Pi]/3]);
b[u_, v_] := 1/2 (1 + Sin[2 \[Pi] z[u, v]/450 + \[Pi]/2]);
s[u_, v_] :=
  Abs[{D[z[u, v], u], D[z[u, v], v]}] . {1,
     1} Exp[-Abs[z[u, v] - 1/2]/0.1];
ParametricPlot3D[{x[u, v], y[u, v], z[u, v]}, {u, 0, 2 \[Pi]}, {v, 0,
  2 \[Pi]},
 ColorFunction -> (RGBColor[r[#4, #5], g[#4, #5], b[#4, #5]] &),
 PlotPoints -> 50, Mesh -> None, Boxed -> False, Axes -> False]
