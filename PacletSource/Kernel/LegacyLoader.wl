(* ::Package:: *)

(* Compatibility loader.  Versions 0.1.x of BorderedFJReduction lived in the
   context BorderedFJReduction`.  From 0.2.0 the paclet is
   EChanLopez/BorderedFJReduction with context EChanLopez`BorderedFJReduction`;
   Needs["BorderedFJReduction`"] loads it and puts its context on $ContextPath,
   so notebooks written for 0.1.x keep working unchanged. *)

BeginPackage["BorderedFJReduction`", {"EChanLopez`BorderedFJReduction`"}];
EndPackage[];

If[! MemberQ[$ContextPath, "EChanLopez`BorderedFJReduction`"],
  PrependTo[$ContextPath, "EChanLopez`BorderedFJReduction`"]];
