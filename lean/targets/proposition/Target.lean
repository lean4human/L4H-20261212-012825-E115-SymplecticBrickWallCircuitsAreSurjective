import Mathlib

def wishpool_target_prop : Prop :=
  let Gate (n : ℕ) := Sum (Fin n × Bool) (Fin n)
  let zGate {n : ℕ} (wire : Fin n) : Gate n := .inl (wire, true)
  let yGate {n : ℕ} (wire : Fin n) : Gate n := .inl (wire, false)
  let entangler {n : ℕ} (control : Fin n) : Gate n := .inr control
  let fullBrick {n : ℕ} (special control : Fin n) : List (Gate n) :=
    [entangler control, zGate special, yGate special, yGate control]
  let covers (n : ℕ) (special : Fin n) (controls : List (Fin n))
      (repetitions angleCount : ℕ) (remainder : List (Gate n)) : Prop :=
    let Basis := Fin n → Bool
    let Mat := Matrix Basis Basis ℂ
    letI : DecidableEq Basis := Classical.decEq Basis
    let liftGate (wire : Fin n) (gate : Bool → Bool → ℂ) : Mat :=
      fun row col =>
        @ite ℂ (∀ k : Fin n, k ≠ wire → row k = col k)
          (Classical.propDecidable _) (gate (row wire) (col wire)) 0
    let rotateY (angle : ℝ) (row col : Bool) : ℂ :=
      if row = col then ↑(Real.cos (angle / 2))
      else if row then ↑(Real.sin (angle / 2)) else -(↑(Real.sin (angle / 2)) : ℂ)
    let rotateZ (angle : ℝ) (row col : Bool) : ℂ :=
      if row = col then
        ↑(Real.cos (angle / 2)) +
          (if row then Complex.I else -Complex.I) * ↑(Real.sin (angle / 2))
      else 0
    let iY (row col : Bool) : ℂ :=
      if row = col then 0 else if row then -1 else 1
    let symplecticForm : Mat := liftGate special iY
    let controlledIY (control : Fin n) : Mat :=
      fun row col => if col control then symplecticForm row col else (1 : Mat) row col
    let initial := [zGate special, yGate special, zGate special] ++ controls.map yGate
    let layer := controls.flatMap (fullBrick special)
    let circuit := initial ++ (List.replicate repetitions layer).flatten ++ remainder
    let step : List ℝ × Mat → Gate n → List ℝ × Mat := fun (angles, total) gate =>
      match gate with
      | .inl (wire, isZ) =>
        let rotation := if isZ then rotateZ else rotateY
        (angles.drop 1, liftGate wire (rotation (angles.headD 0)) * total)
      | .inr control => (angles, controlledIY control * total)
    ∀ Q : Mat,
      Matrix.conjTranspose Q * Q = 1 →
      Q * symplecticForm * Matrix.transpose Q = symplecticForm →
      ∃ angles : Fin angleCount → ℝ,
        (circuit.foldl step (List.ofFn angles, 1)).2 = Q
  covers 3 0 [1, 2] 5 36 [entangler 1, zGate 0] ∧
  covers 4 0 [1, 2, 3] 14 136 (fullBrick 0 1 ++ [entangler 2, zGate 0]) ∧
  covers 5 0 [1, 2, 3, 4] 43 528 (fullBrick 0 1 ++ [entangler 2, zGate 0, yGate 0])
