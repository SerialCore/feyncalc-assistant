(*
    FeynCalc Core Calculation Template
    Basic structure for fundamental QFT calculations
*)

(* Load FeynCalc *)
$LoadFeynCalc = True;
<< FeynCalc`

(* Define basic parameters *)
(*Clear all variables*)
ClearAll["Global`*"];

(* Kinematic parameters *)
s = MandelstamS;
t = MandelstamT;
u = MandelstamU;

(* Particle masses *)
massElectron = 0;  (* massless approximation *)
massPhoton = 0;

(* Define four-vectors *)
p1 = {Sqrt[s]/2, 0, 0, Sqrt[s]/2};
p2 = {Sqrt[s]/2, 0, 0, -Sqrt[s]/2};

(* Example: Build a simple Lorentz invariant *)
amplitude = 1;

(* Contract indices *)
result = Contract[amplitude];

(* Simplify *)
simplified = Simplify[result];

(* Output *)
Print["Result: ", simplified];
Print["Numerical check: ", N[simplified /. {s -> 1}]];
