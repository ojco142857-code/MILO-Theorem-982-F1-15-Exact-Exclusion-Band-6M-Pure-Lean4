# Teorema #982 de MILO (`f1_15`)

## Español

**Exclusión exacta del bloque 15 de la Fórmula 1 ($j \in [150, 159]$) en la franja aislada $N_* \le 6\,034\,536$ del sector $17 \mid m_G$**

- **Autor:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Identificador Lean 4:** `CuadradosMagicos3x3.Nivel3.Seccion8_55.CierreAislado6M.f1_15`
- **Fuente en MILO:** `FORMAL_N3/CierreAislado6M_8_55.lean` (línea 219)
- **Verificación formal:** Lean 4.36.0 puro (sin Mathlib), `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, sin `native_decide`, `0` axiomas en `f1_15` (y solo `[propext, Quot.sound]` en los motores universales), auditado independientemente con SymPy.

### Enunciado matemático

En el problema del cuadrado mágico $3 \times 3$ de nueve cuadrados perfectos estrictamente positivos, distintos y primitivos con las ocho sumas mágicas iguales, el cierre del punto aislado $k_1 = t = m_0 = 1$ en la franja $1 \le N_* \le 6\,034\,536$ del sector $17 \mid m_G$ con $N_*$ no residuo cuadrático módulo $17$ clasifica todos los valores $|g|$ admisibles mediante la Fórmula 1 ($g(j) = (83\,521 + (2j+1)^2)/2$, $0 \le j < 204$) y la Fórmula 2 ($g(j) = 83\,521 + 4j^2$, $1 \le j \le 102$).

El **Teorema #982** certifica $\mathrm{f1Libre}(150, 10) = \mathrm{true}$, cerrando exhaustivamente los diez valores $j \in [150, 159]$ ($g(j) \in [87\,061, 92\,641]$, todos impares y coprimos con $17$) sobre los $2\,071$ candidatos $K = r_0 + 289q$ ($r_0 \equiv \pm 61\,g(j) \pmod{289}$, $9K^2 \le g(j)^2$): $2\,070$ son descartados por la criba cuadrática de 15 módulos `pasaQR6M`, y el único sobreviviente ($j = 152$, $g = 88\,273$, $K = 19\,936$, $L_1^2 = 4\,215\,125\,665$) produce $N_* = 15\,960\,449 > 6\,034\,536$ (y falla además `pasaFiltrosN854`).

### Delimitación honesta del alcance

Este paquete cierra incondicionalmente el bloque 15 ($150 \le j \le 159$) de la Fórmula 1 dentro de la franja aislada $N_* \le 6\,034\,536$ de la Sección 8.55. No cierra por sí solo los demás bloques de la Sección 8.55, el cierre global de $N_3$ ni el problema $9/9$ para $\omega(E) \ge 4$.

---

## English

**Exact Exclusion of Block 15 of Formula 1 ($j \in [150, 159]$) in the Isolated Band $N_* \le 6\,034\,536$ of Sector $17 \mid m_G$**

- **Author:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Lean 4 identifier:** `CuadradosMagicos3x3.Nivel3.Seccion8_55.CierreAislado6M.f1_15`
- **MILO source:** `FORMAL_N3/CierreAislado6M_8_55.lean` (line 219)
- **Formal verification:** Pure Lean 4.36.0 (no Mathlib), `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, no `native_decide`, `0` axioms on `f1_15` (and only `[propext, Quot.sound]` on universal engines), independently audited in SymPy.

### Mathematical Statement

In the $3 \times 3$ magic square of nine strictly positive distinct primitive squares problem, closing the isolated point $k_1 = t = m_0 = 1$ in the band $1 \le N_* \le 6\,034\,536$ of sector $17 \mid m_G$ with $\left(\frac{N_*}{17}\right) = -1$ reduces all admissible $|g|$ to Formula 1 ($g(j) = (83\,521 + (2j+1)^2)/2$, $0 \le j < 204$) and Formula 2 ($g(j) = 83\,521 + 4j^2$, $1 \le j \le 102$).

**Theorem #982** certifies $\mathrm{f1Libre}(150, 10) = \mathrm{true}$, exhaustively excluding all ten indices $j \in [150, 159]$ ($g(j) \in [87\,061, 92\,641]$, all odd and coprime to $17$) across all $2\,071$ candidates $K = r_0 + 289q$ ($r_0 \equiv \pm 61\,g(j) \pmod{289}$, $9K^2 \le g(j)^2$): $2\,070$ fail the 15-modulus quadratic residue sieve `pasaQR6M`, and the unique survivor ($j = 152$, $g = 88\,273$, $K = 19\,936$, $L_1^2 = 4\,215\,125\,665$) yields $N_* = 15\,960\,449 > 6\,034\,536$ (and also fails `pasaFiltrosN854`).

### Honest Scope Delimitation

This package unconditionally closes Block 15 ($150 \le j \le 159$) of Formula 1 in the isolated band $N_* \le 6\,034\,536$ of Section 8.55. It does not by itself close the remaining blocks of Section 8.55, global $N_3$, or the general $9/9$ problem for $\omega(E) \ge 4$.

---

## Contenido del paquete (12 archivos canónicos)

1. `Articulo_Cientifico_Teorema_982.pdf` y `Articulo_Cientifico_Teorema_982.tex`
2. `Demostracion_Completa_Teorema_982.pdf` y `Demostracion_Completa_Teorema_982.tex`
3. `Teorema982F115.lean` y `Teorema982F115Verificado.lean`
4. `README.md`, `VERIFICACION_FINAL_LEAN.txt`, `verificacion_lean_registro.txt`
5. `lakefile.lean`, `lake-manifest.json`, `lean-toolchain`
