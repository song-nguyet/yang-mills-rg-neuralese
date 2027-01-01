import NeuraleseVerify.Basic

/-!
# Yang–Mills RG Neuralese — lattice gauge invariance and RG mass conservation

Exact algebraic identities from `lattice_yang_mills.rs` / `renormalization_group.rs`:
* `SO(2) ⊂ SO(3)` rational rotation matrices are orthogonal;
* trace cyclicity on 3x3 rational matrices;
* gauge invariance of the Wilson plaquette trace under arbitrary invertible
  local gauge transformations at the four vertices of a square;
* Kadanoff–Wilson decimation preserves total coarse-grained charge.
-/

namespace Neuralese.YangMills

structure M3 where
  m00 : Rat
  m01 : Rat
  m02 : Rat
  m10 : Rat
  m11 : Rat
  m12 : Rat
  m20 : Rat
  m21 : Rat
  m22 : Rat
  deriving DecidableEq, Repr

def mul (A B : M3) : M3 :=
  ⟨A.m00*B.m00 + A.m01*B.m10 + A.m02*B.m20,
   A.m00*B.m01 + A.m01*B.m11 + A.m02*B.m21,
   A.m00*B.m02 + A.m01*B.m12 + A.m02*B.m22,
   A.m10*B.m00 + A.m11*B.m10 + A.m12*B.m20,
   A.m10*B.m01 + A.m11*B.m11 + A.m12*B.m21,
   A.m10*B.m02 + A.m11*B.m12 + A.m12*B.m22,
   A.m20*B.m00 + A.m21*B.m10 + A.m22*B.m20,
   A.m20*B.m01 + A.m21*B.m11 + A.m22*B.m21,
   A.m20*B.m02 + A.m21*B.m12 + A.m22*B.m22⟩

def trans (A : M3) : M3 :=
  ⟨A.m00, A.m10, A.m20,
   A.m01, A.m11, A.m21,
   A.m02, A.m12, A.m22⟩

def id3 : M3 := ⟨1, 0, 0,  0, 1, 0,  0, 0, 1⟩

def trace (A : M3) : Rat := A.m00 + A.m11 + A.m22

theorem m3_ext {A B : M3}
    (h00 : A.m00 = B.m00) (h01 : A.m01 = B.m01) (h02 : A.m02 = B.m02)
    (h10 : A.m10 = B.m10) (h11 : A.m11 = B.m11) (h12 : A.m12 = B.m12)
    (h20 : A.m20 = B.m20) (h21 : A.m21 = B.m21) (h22 : A.m22 = B.m22) : A = B := by
  cases A; cases B; simp_all

theorem mul_assoc (A B C : M3) : mul (mul A B) C = mul A (mul B C) := by
  apply m3_ext <;> simp [mul] <;> grind

theorem mul_id_left (A : M3) : mul id3 A = A := by
  apply m3_ext <;> simp [mul, id3] <;> grind

theorem mul_id_right (A : M3) : mul A id3 = A := by
  apply m3_ext <;> simp [mul, id3] <;> grind

theorem trace_mul_comm (A B : M3) : trace (mul A B) = trace (mul B A) := by
  simp [trace, mul]; grind

theorem trace_mul_cyclic3 (A B C : M3) :
    trace (mul (mul A B) C) = trace (mul (mul B C) A) := by
  rw [mul_assoc, trace_mul_comm]

/-- `SO(2)` rotation embedded in `SO(3)` using a rational point on the circle
`c² + s² = 1`. -/
def rot3 (c s : Rat) : M3 :=
  ⟨c, -s, 0,
   s, c, 0,
   0, 0, 1⟩

theorem rot3_orthogonal (c s : Rat) (h : c^2 + s^2 = 1) :
    mul (trans (rot3 c s)) (rot3 c s) = id3 := by
  apply m3_ext <;> simp [mul, trans, rot3, id3] <;> grind

theorem rot3_identity : rot3 1 0 = id3 := by decide +kernel

theorem rot3_compose (c1 s1 c2 s2 : Rat) :
    mul (rot3 c1 s1) (rot3 c2 s2) = rot3 (c1*c2 - s1*s2) (s1*c2 + c1*s2) := by
  apply m3_ext <;> simp [mul, rot3] <;> grind

/-- Wilson plaquette around a 4-vertex square, oriented 0→1→2→3→0. -/
def plaquette (U1 U2 U3 U4 : M3) : M3 :=
  mul (mul (mul U1 U2) U3) U4

/-- Link transformed by local gauge frames `G` (tail) and `H = G⁻¹` (head). -/
def gaugeLink (G H U : M3) : M3 := mul (mul G U) H

/-- `(A H)(G B) = A B` whenever `H G = 1`. -/
theorem cancel_pair (A H G B : M3) (h : mul H G = id3) :
    mul (mul A H) (mul G B) = mul A B := by
  calc mul (mul A H) (mul G B)
      = mul A (mul H (mul G B)) := by rw [mul_assoc]
    _ = mul A (mul (mul H G) B) := by rw [mul_assoc H G B]
    _ = mul A (mul id3 B) := by rw [h]
    _ = mul A B := by rw [mul_id_left]

/-- Cancellation of an adjacent `H G = 1` pair inside two gauge links. -/
theorem gaugeLink_mul_cancel (G H U G' H' U' : M3) (h : mul H G' = id3) :
    mul (gaugeLink G H U) (gaugeLink G' H' U') =
      gaugeLink G H' (mul U U') := by
  unfold gaugeLink
  calc mul (mul (mul G U) H) (mul (mul G' U') H')
      = mul (mul (mul G U) H) (mul G' (mul U' H')) := by rw [mul_assoc G' U' H']
    _ = mul (mul G U) (mul U' H') := cancel_pair (mul G U) H G' (mul U' H') h
    _ = mul (mul G (mul U U')) H' := by simp only [mul_assoc]

/-- Gauge invariance of the Wilson trace for arbitrary invertible local frames. -/
theorem plaquette_gauge_invariant
    (G0 G1 G2 G3 H0 H1 H2 H3 U1 U2 U3 U4 : M3)
    (h0 : mul H0 G0 = id3) (h1 : mul H1 G1 = id3)
    (h2 : mul H2 G2 = id3) (h3 : mul H3 G3 = id3) :
    trace (plaquette
      (gaugeLink G0 H1 U1) (gaugeLink G1 H2 U2)
      (gaugeLink G2 H3 U3) (gaugeLink G3 H0 U4)) =
    trace (plaquette U1 U2 U3 U4) := by
  have hc1 : mul (gaugeLink G0 H1 U1) (gaugeLink G1 H2 U2) =
      gaugeLink G0 H2 (mul U1 U2) :=
    gaugeLink_mul_cancel G0 H1 U1 G1 H2 U2 h1
  have hc2 : mul (gaugeLink G0 H2 (mul U1 U2)) (gaugeLink G2 H3 U3) =
      gaugeLink G0 H3 (mul (mul U1 U2) U3) :=
    gaugeLink_mul_cancel G0 H2 (mul U1 U2) G2 H3 U3 h2
  have hc3 : mul (gaugeLink G0 H3 (mul (mul U1 U2) U3)) (gaugeLink G3 H0 U4) =
      gaugeLink G0 H0 (mul (mul (mul U1 U2) U3) U4) :=
    gaugeLink_mul_cancel G0 H3 (mul (mul U1 U2) U3) G3 H0 U4 h3
  have htelescope :
      plaquette (gaugeLink G0 H1 U1) (gaugeLink G1 H2 U2)
        (gaugeLink G2 H3 U3) (gaugeLink G3 H0 U4) =
      mul (mul G0 (plaquette U1 U2 U3 U4)) H0 := by
    calc plaquette (gaugeLink G0 H1 U1) (gaugeLink G1 H2 U2)
          (gaugeLink G2 H3 U3) (gaugeLink G3 H0 U4)
        = mul (mul (mul (gaugeLink G0 H1 U1) (gaugeLink G1 H2 U2))
              (gaugeLink G2 H3 U3)) (gaugeLink G3 H0 U4) := rfl
      _ = mul (mul (gaugeLink G0 H2 (mul U1 U2))
              (gaugeLink G2 H3 U3)) (gaugeLink G3 H0 U4) := by rw [hc1]
      _ = mul (gaugeLink G0 H3 (mul (mul U1 U2) U3))
              (gaugeLink G3 H0 U4) := by rw [hc2]
      _ = gaugeLink G0 H0 (mul (mul (mul U1 U2) U3) U4) := hc3
      _ = mul (mul G0 (plaquette U1 U2 U3 U4)) H0 := rfl
  rw [htelescope, trace_mul_cyclic3 G0 (plaquette U1 U2 U3 U4) H0]
  rw [mul_assoc (plaquette U1 U2 U3 U4) H0 G0, h0, mul_id_right]

theorem rot3_preserves_norm (c s x y z : Rat) (h : c^2 + s^2 = 1) :
    (c*x - s*y)^2 + (s*x + c*y)^2 + z^2 = x^2 + y^2 + z^2 := by
  grind

theorem rot3_inverse (c s : Rat) (h : c^2 + s^2 = 1) :
    mul (rot3 c s) (rot3 c (-s)) = id3 := by
  apply m3_ext <;> simp [mul, rot3, id3] <;> grind

theorem rot3_transpose (c s : Rat) : trans (rot3 c s) = rot3 c (-s) := by
  apply m3_ext <;> simp [trans, rot3] <;> grind

theorem rot3_orthogonal_right (c s : Rat) (h : c^2 + s^2 = 1) :
    mul (rot3 c s) (trans (rot3 c s)) = id3 := by
  apply m3_ext <;> simp [mul, trans, rot3, id3] <;> grind

theorem rot3_preserves_inner (c s x1 y1 z1 x2 y2 z2 : Rat)
    (h : c^2 + s^2 = 1) :
    (c*x1 - s*y1)*(c*x2 - s*y2) + (s*x1 + c*y1)*(s*x2 + c*y2) + z1*z2 =
      x1*x2 + y1*y2 + z1*z2 := by
  grind


/-- Kadanoff–Wilson decimation: pair-sum from 4 fine sites to 2 coarse sites. -/
structure Fine4 where
  f0 : Rat
  f1 : Rat
  f2 : Rat
  f3 : Rat
  deriving DecidableEq, Repr

structure Coarse2 where
  c0 : Rat
  c1 : Rat
  deriving DecidableEq, Repr

def decimate (f : Fine4) : Coarse2 := ⟨f.f0 + f.f1, f.f2 + f.f3⟩
def fineSum (f : Fine4) : Rat := f.f0 + f.f1 + f.f2 + f.f3
def coarseSum (c : Coarse2) : Rat := c.c0 + c.c1

theorem rg_decimation_conserves_charge (f : Fine4) :
    coarseSum (decimate f) = fineSum f := by
  cases f; simp [coarseSum, decimate, fineSum]; grind

def madd (A B : M3) : M3 :=
  ⟨A.m00+B.m00, A.m01+B.m01, A.m02+B.m02,
   A.m10+B.m10, A.m11+B.m11, A.m12+B.m12,
   A.m20+B.m20, A.m21+B.m21, A.m22+B.m22⟩

def mscale (c : Rat) (A : M3) : M3 :=
  ⟨c*A.m00, c*A.m01, c*A.m02,
   c*A.m10, c*A.m11, c*A.m12,
   c*A.m20, c*A.m21, c*A.m22⟩

def zero3 : M3 := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩

theorem madd_comm (A B : M3) : madd A B = madd B A := by
  apply m3_ext <;> simp [madd] <;> grind

theorem madd_assoc (A B C : M3) : madd (madd A B) C = madd A (madd B C) := by
  apply m3_ext <;> simp [madd] <;> grind

theorem madd_zero (A : M3) : madd zero3 A = A := by
  apply m3_ext <;> simp [madd, zero3] <;> grind

theorem trace_madd (A B : M3) : trace (madd A B) = trace A + trace B := by
  simp [trace, madd]; grind

theorem trace_mscale (c : Rat) (A : M3) : trace (mscale c A) = c * trace A := by
  simp [trace, mscale]; grind

end Neuralese.YangMills
