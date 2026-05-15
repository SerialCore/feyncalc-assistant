(*
    FeynCalc Loop Reduction Template
    Structure for IBP reduction with FIRE
*)

(* Load FeynCalc and FeynHelpers *)
$LoadFeynCalc = True;
<< FeynCalc`
<< FeynHelpers`

ClearAll["Global`*"];

(* Define working directory *)
workingDir = NotebookDirectory[] <> "reduction/";
If[! DirectoryQ[workingDir], CreateDirectory[workingDir]];

(* Define loop integral topology *)
(* Example: one-loop box diagram *)
topology = FCTopology[
    prop1L,
    {FeynAmpDenominator[
        PropagatorDenominator[p, m1],
        PropagatorDenominator[p + q1, m2],
        PropagatorDenominator[p + q1 + q2, m3],
        PropagatorDenominator[p + Q, m4]
    ]},
    {p},
    {Q, q1, q2},
    {}
];

(* List of integrals to reduce *)
integrals = {
    FCTopology[...][...],  (* Specify your integrals *)
    (* Add more integrals *)
};

(* Create FIRE configuration files *)
FIRECreateConfigFile[workingDir, topology];
FIRECreateIntegralFile[workingDir, topology, integrals];

(* Alternative: Create symbolic reduction *)
(* Use ApartFF for partial fraction decomposition *)
apartResult = ApartFF[integrals, {p}];

(* Use TID for tensor decomposition *)
tidResult = TID[apartResult, p];

(* Simplify *)
result = Simplify[tidResult];

(* Output *)
Print["Reduced integrals: ", result];
Print["Working directory: ", workingDir];
