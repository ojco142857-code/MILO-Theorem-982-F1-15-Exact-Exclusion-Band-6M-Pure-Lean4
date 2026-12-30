import Teorema982F115

/-!
# Verificación estructural del Teorema #982 de MILO (`f1_15`)
Núcleo puro de Lean 4.36.0 (sin Mathlib), 0 `sorry`, 0 `sorryAx`, sin `native_decide`.
-/

namespace MILO.Teorema982

open CuadradosMagicos3x3.Nivel3.Seccion8_55.CierreAislado6M

/-- Teorema #982 del Índice Maestro de MILO (`f1_15`). -/
theorem teorema_982_f1_15 : f1Libre 150 10 = true := f1_15

/-- Lema auxiliar de corrección universal de `allRange`. -/
theorem allRange_sound : ∀ (n a : Nat) (f : Nat → Bool),
    allRange a n f = true → ∀ x, a ≤ x → x < a + n → f x = true
  | 0, _, _, _, _, h1, h2 => by omega
  | n + 1, a, f, h, x, h1, h2 => by
    simp only [allRange, Bool.and_eq_true] at h
    by_cases hax : x = a
    · subst hax; exact h.1
    · exact allRange_sound n (a + 1) f h.2 x (by omega) (by omega)

/-- Motor 1: puente universal del bloque `f1_15` a todo `j ∈ [150, 159]`. -/
theorem motor1_bloque_j_150_159 :
    ∀ j : Nat, 150 ≤ j → j < 160 →
      gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2) = true := by
  intro j h1 h2
  exact allRange_sound 10 150
    (fun k => gLibre6M ((83521 + (2 * k + 1) * (2 * k + 1)) / 2))
    f1_15 j h1 h2

private theorem sq_mod_sound (m : Nat) (hm : 0 < m) (f : Nat → Bool)
    (hmod : ∀ x, f x = f (x % m))
    (hfin : ∀ r : Fin m, f (r.1 * r.1) = true) (L : Nat) :
    f (L * L) = true := by
  rw [hmod (L * L), Nat.mul_mod, ← hmod ((L % m) * (L % m))]
  exact hfin ⟨L % m, Nat.mod_lt L hm⟩

/-- Motor 2: corrección universal de la criba de 15 módulos `pasaQR6M` sobre todo cuadrado perfecto `L^2`. -/
theorem motor2_pasaQR6M_sound (L : Nat) : pasaQR6M (L * L) = true := by
  have h16 : esSq16 (L * L) = true := sq_mod_sound 16 (by decide) esSq16 (fun _ => by simp [esSq16]) (by decide) L
  have h9  : esSq9  (L * L) = true := sq_mod_sound 9  (by decide) esSq9  (fun _ => by simp [esSq9])  (by decide) L
  have h5  : esSq5  (L * L) = true := sq_mod_sound 5  (by decide) esSq5  (fun _ => by simp [esSq5])  (by decide) L
  have h7  : esSq7  (L * L) = true := sq_mod_sound 7  (by decide) esSq7  (fun _ => by simp [esSq7])  (by decide) L
  have h11 : esSq11 (L * L) = true := sq_mod_sound 11 (by decide) esSq11 (fun _ => by simp [esSq11]) (by decide) L
  have h13 : esSq13 (L * L) = true := sq_mod_sound 13 (by decide) esSq13 (fun _ => by simp [esSq13]) (by decide) L
  have h19 : esSq19 (L * L) = true := sq_mod_sound 19 (by decide) esSq19 (fun _ => by simp [esSq19]) (by decide) L
  have h23 : esSq23 (L * L) = true := sq_mod_sound 23 (by decide) esSq23 (fun _ => by simp [esSq23]) (by decide) L
  have h29 : esSq29 (L * L) = true := sq_mod_sound 29 (by decide) esSq29 (fun _ => by simp [esSq29]) (by decide) L
  have h31 : esSq31 (L * L) = true := sq_mod_sound 31 (by decide) esSq31 (fun _ => by simp [esSq31]) (by decide) L
  have h37 : esSq37 (L * L) = true := sq_mod_sound 37 (by decide) esSq37 (fun _ => by simp [esSq37]) (by decide) L
  have h41 : esSq41 (L * L) = true := sq_mod_sound 41 (by decide) esSq41 (fun _ => by simp [esSq41]) (by decide) L
  have h43 : esSq43 (L * L) = true := sq_mod_sound 43 (by decide) esSq43 (fun _ => by simp [esSq43]) (by decide) L
  have h47 : esSq47 (L * L) = true := sq_mod_sound 47 (by decide) esSq47 (fun _ => by simp [esSq47]) (by decide) L
  have h53 : esSq53 (L * L) = true := sq_mod_sound 53 (by decide) esSq53 (fun _ => by simp [esSq53]) (by decide) L
  simp [pasaQR6M, h16, h9, h5, h7, h11, h13, h19, h23, h29, h31, h37, h41, h43, h47, h53]

/-- Motor 3: los 10 valores `g(j)` para `j ∈ [150, 159]` son impares, coprimos con 17 y están en `[87061, 92641] ⊆ [1, 125282]` (ninguno se omite vacuamente en `gLibre6M`). -/
theorem motor3_no_vacuidad_bloque_150_159 :
    allRange 150 10 (fun j =>
      let g := (83521 + (2 * j + 1) * (2 * j + 1)) / 2
      (g % 2 == 1) && (g % 17 != 0) && (87061 <= g) && (g <= 92641) && (g <= 125282)) = true := by
  decide

/-- Motor 4: testigo aritmético exacto del único sobreviviente de la criba `pasaQR6M` en el bloque (`j = 152`, `g = 88273`, `c = 228`, `q = 68`, `K = 19936`) e identidades mod `289`. -/
theorem motor4_testigo_sobreviviente_y_mod289 :
    8 * 61 * 61 = 103 * 289 + 1 ∧
    61 + 228 = 289 ∧
    (83521 + (2 * 152 + 1) * (2 * 152 + 1)) / 2 = 88273 ∧
    (228 * 88273) % 289 = 284 ∧
    284 + 289 * 68 = 19936 ∧
    88273 * 88273 - 9 * 19936 * 19936 = 4215125665 ∧
    pasaQR6M 4215125665 = true ∧
    (88273 * 88273 - 8 * 19936 * 19936) / 289 = 15960449 ∧
    6034536 < 15960449 ∧
    pasaFiltrosN854 15960449 = false ∧
    parLibre6M 88273 (88273 * 88273) 284 68 = true := by
  decide

/-- Teorema Maestro del Teorema #982 de MILO. -/
theorem teorema_maestro_982 :
    f1Libre 150 10 = true ∧
    (∀ j : Nat, 150 ≤ j → j < 160 →
      gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2) = true) ∧
    (∀ L : Nat, pasaQR6M (L * L) = true) ∧
    allRange 150 10 (fun j =>
      let g := (83521 + (2 * j + 1) * (2 * j + 1)) / 2
      (g % 2 == 1) && (g % 17 != 0) && (87061 <= g) && (g <= 92641) && (g <= 125282)) = true ∧
    pasaQR6M 4215125665 = true ∧
    pasaFiltrosN854 15960449 = false := by
  exact ⟨teorema_982_f1_15, motor1_bloque_j_150_159, motor2_pasaQR6M_sound,
         motor3_no_vacuidad_bloque_150_159, by decide, by decide⟩

#print axioms teorema_982_f1_15
#print axioms motor1_bloque_j_150_159
#print axioms motor2_pasaQR6M_sound
#print axioms motor3_no_vacuidad_bloque_150_159
#print axioms motor4_testigo_sobreviviente_y_mod289
#print axioms teorema_maestro_982

end MILO.Teorema982
