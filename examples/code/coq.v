(* comment *)
(** Doc comment *)
Require Import Coq.Lists.List.
Require Import Arith.
Import ListNotations.
Open Scope nat_scope.

Definition max_count : nat := 10.

Inductive color : Type :=
  | Red
  | Green
  | Custom (r g b : nat).

Record person := mkPerson {
  name : string;
  age : nat;
}.

Inductive tree (A : Type) : Type :=
  | Leaf : tree A
  | Node : tree A -> A -> tree A -> tree A.

Fixpoint factorial (n : nat) : nat :=
  match n with
  | 0 => 1
  | S p => n * factorial p
  end.

Definition square (value : nat) : nat := value * value.

Fixpoint sum_list (items : list nat) : nat :=
  match items with
  | [] => 0
  | head :: tail => head + sum_list tail
  end.

Class Speaker (A : Type) := { speak : A -> string }.

Notation "x ^2" := (square x) (at level 30).

Theorem square_zero : square 0 = 0.
Proof.
  unfold square.
  reflexivity.
Qed.

Lemma add_comm_example : forall a b : nat, a + b = b + a.
Proof.
  intros a b.
  induction a as [| n IH].
  - simpl. rewrite <- plus_n_O. reflexivity.
  - simpl. rewrite IH. rewrite plus_n_Sm. reflexivity.
Qed.

Theorem and_example : forall P Q : Prop, P /\ Q -> Q \/ ~P.
Proof.
  intros P Q [HP HQ].
  left; assumption.
Qed.

Example test_factorial : factorial 3 = 6.
Proof. auto. Qed.

Compute (sum_list [1; 2; 3; 4]).
Check @square_zero.
Print factorial.
Eval compute in (if Nat.eqb 1 2 then "yes"%string else "no"%string).
Definition incomplete : nat. Admitted.
