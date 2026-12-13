import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      let Color := Fin (n + 1)
      let Weight := Color → Fin (n + 1)
      let WeightedBlock := Finset (Fin n) × Weight
      let WeightedPartition := Finset WeightedBlock
      let ColorPolynomial := MvPolynomial Color ℤ

      let components : Finset (Finset (Fin n)) :=
        Finset.univ.filter fun block =>
          ∃ v ∈ block, ∀ w : Fin n, w ∈ block ↔ G.Reachable v w
      let partitions : Finset WeightedPartition :=
        Finset.univ.filter fun p =>
          (∀ v : Fin n, ∃ block ∈ p, v ∈ block.1) ∧
          (∀ block ∈ p,
            block.1.Nonempty ∧
            (G.induce (↑block.1 : Set (Fin n))).Connected ∧
            (Finset.sum Finset.univ fun color : Color => (block.2 color).val) =
              block.1.card - 1) ∧
          (∀ a ∈ p, ∀ b ∈ p, a ≠ b → Disjoint a.1 b.1)
      let bottom : WeightedPartition :=
        Finset.univ.image fun v : Fin n => ({v}, fun _ => 0)
      let below (lower upper : WeightedPartition) : Prop :=
        (∀ a ∈ lower, ∃ b ∈ upper, a.1 ⊆ b.1) ∧
        (∀ b ∈ upper, ∀ color : Color,
          (Finset.sum (lower.filter fun a => a.1 ⊆ b.1) fun a => (a.2 color).val) ≤
            (b.2 color).val)

      -- The iteration stabilizes at each partition by its rank.
      let mobius : ℕ → WeightedPartition → ℤ :=
        Nat.rec (motive := fun _ => WeightedPartition → ℤ)
          (fun p => if p = bottom then 1 else 0)
          (fun _ previous p =>
            if p = bottom then 1
            else -(Finset.sum (partitions.filter fun q => q ≠ p ∧ below q p) previous))
      let maximalPartitions : Finset WeightedPartition :=
        partitions.filter fun p => p.image Prod.fst = components
      let colorVariable (color : Color) : ColorPolynomial := MvPolynomial.X color
      let mobiusPolynomial : ColorPolynomial :=
        Finset.sum maximalPartitions fun p =>
          (MvPolynomial.C (mobius n p) : ColorPolynomial) *
            Finset.prod Finset.univ (fun color : Color =>
              colorVariable color ^ (Finset.sum p fun block => (block.2 color).val))

      let degree := n - components.card
      let elementary (j : ℕ) : ColorPolynomial :=
        Finset.sum ((Finset.univ : Finset Color).powersetCard j) (fun s => s.prod colorVariable)
      -- The value at index i counts parts of size i.val + 1.
      let multiplicities : Finset Weight :=
        Finset.univ.filter fun m =>
          (Finset.sum Finset.univ fun i : Color => (i.val + 1) * (m i).val) = degree
      ∃ coefficient : Weight → ℕ,
        (-1 : ColorPolynomial) ^ degree * mobiusPolynomial =
          Finset.sum multiplicities fun m =>
            (MvPolynomial.C (coefficient m : ℤ) : ColorPolynomial) *
              Finset.prod Finset.univ (fun i : Color => elementary (i.val + 1) ^ (m i).val)
