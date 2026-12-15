"""Normas vectoriales/matriciales, número de condición y sensibilidad.

Implementa la terminología y métricas de la cátedra:
- Normas vectoriales: M (infinito), L (1), E (euclidiana / 2).
- Normas matriciales: M (máxima suma absoluta por filas / inf),
  L (máxima suma absoluta por columnas / 1), F (Frobenius), E / 2 (espectral).
- Número de condición: cond(A) = ||A|| * ||A^{-1}||.
- Residuo y cotas de perturbación para delta_b y (delta_A, delta_b).
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Literal

import numpy as np


VectorNormType = Literal["M", "L", "E", "inf", "1", "2"]
MatrixNormType = Literal["M", "L", "F", "E", "inf", "1", "fro", "2"]


@dataclass
class SensitivityResult:
    norm_name: str
    norm_A: float
    norm_A_inv: float
    cond: float
    residual: np.ndarray | None
    residual_norm: float | None
    rhs_perturbation_bound: float | None
    full_perturbation_bound: float | None


def vector_norm(
    v: np.ndarray,
    norm: VectorNormType = "M",
    dtype: type[np.floating] = np.float64,
) -> float:
    """Calcula la norma vectorial M (inf), L (1) o E (2 / euclidiana)."""
    v_t = np.asarray(v, dtype=dtype).ravel()
    if norm in ("M", "inf"):
        return float(np.max(np.abs(v_t)))
    if norm in ("L", "1"):
        return float(np.sum(np.abs(v_t)))
    if norm in ("E", "2"):
        return float(np.sqrt(np.sum(v_t * v_t)))
    raise ValueError(f"Norma vectorial desconocida: {norm}")


def matrix_norm(
    A: np.ndarray,
    norm: MatrixNormType = "M",
    dtype: type[np.floating] = np.float64,
) -> float:
    """Calcula la norma matricial M (filas), L (columnas), F (Frobenius) o E/2 (espectral)."""
    A_t = np.asarray(A, dtype=dtype)
    if A_t.ndim != 2:
        raise ValueError("A debe ser una matriz 2D.")
    if norm in ("M", "inf"):
        return float(np.max(np.sum(np.abs(A_t), axis=1)))
    if norm in ("L", "1"):
        return float(np.max(np.sum(np.abs(A_t), axis=0)))
    if norm in ("F", "fro"):
        return float(np.sqrt(np.sum(A_t * A_t)))
    if norm in ("E", "2"):
        return float(np.linalg.norm(A_t, ord=2))
    raise ValueError(f"Norma matricial desconocida: {norm}")


def condition_number(
    A: np.ndarray,
    norm: MatrixNormType = "M",
    dtype: type[np.floating] = np.float64,
) -> float:
    """Calcula cond(A) = ||A|| * ||A^{-1}|| en la norma indicada."""
    A_t = np.asarray(A, dtype=dtype)
    A_inv = np.linalg.inv(A_t).astype(dtype)
    return matrix_norm(A_t, norm=norm, dtype=dtype) * matrix_norm(A_inv, norm=norm, dtype=dtype)


def residual_vector(
    A: np.ndarray,
    x_approx: np.ndarray,
    b: np.ndarray,
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Calcula el vector residuo r = b - A * x_approx."""
    A_t = np.asarray(A, dtype=dtype)
    x_t = np.asarray(x_approx, dtype=dtype)
    b_t = np.asarray(b, dtype=dtype)
    return (b_t - A_t @ x_t).astype(dtype)


def perturbation_bound_rhs(
    cond_A: float,
    b: np.ndarray,
    delta_b: np.ndarray,
    norm: VectorNormType = "M",
    dtype: type[np.floating] = np.float64,
) -> float:
    """Cota: ||dx||/||x|| <= cond(A) * (||db|| / ||b||)."""
    norm_b = vector_norm(b, norm=norm, dtype=dtype)
    if norm_b == 0:
        raise ValueError("La norma de b no puede ser cero.")
    norm_db = vector_norm(delta_b, norm=norm, dtype=dtype)
    return cond_A * (norm_db / norm_b)


def perturbation_bound_full(
    cond_A: float,
    A: np.ndarray,
    delta_A: np.ndarray,
    b: np.ndarray,
    delta_b: np.ndarray,
    norm: MatrixNormType = "M",
    dtype: type[np.floating] = np.float64,
) -> float:
    """Cota completa cuando se perturban A y b."""
    vnorm: VectorNormType = "M" if norm in ("M", "inf") else ("L" if norm in ("L", "1") else "E")
    norm_A = matrix_norm(A, norm=norm, dtype=dtype)
    norm_dA = matrix_norm(delta_A, norm=norm, dtype=dtype)
    norm_b = vector_norm(b, norm=vnorm, dtype=dtype)
    norm_db = vector_norm(delta_b, norm=vnorm, dtype=dtype)

    rel_A = norm_dA / norm_A
    rel_b = norm_db / norm_b
    denom = 1.0 - cond_A * rel_A
    if denom <= 0:
        raise ValueError("No se cumple cond(A) * ||dA||/||A|| < 1 para aplicar la cota.")
    return (cond_A / denom) * (rel_A + rel_b)


def analyze_sensitivity(
    A: np.ndarray,
    b: np.ndarray,
    x_approx: np.ndarray | None = None,
    delta_A: np.ndarray | None = None,
    delta_b: np.ndarray | None = None,
    norm: MatrixNormType = "M",
    dtype: type[np.floating] = np.float64,
) -> SensitivityResult:
    """Ejecuta un diagnóstico completo de normas, condición, residuo y cotas."""
    A_t = np.asarray(A, dtype=dtype)
    A_inv = np.linalg.inv(A_t).astype(dtype)
    nA = matrix_norm(A_t, norm=norm, dtype=dtype)
    nA_inv = matrix_norm(A_inv, norm=norm, dtype=dtype)
    cond = nA * nA_inv

    vnorm: VectorNormType = "M" if norm in ("M", "inf") else ("L" if norm in ("L", "1") else "E")

    r = residual_vector(A_t, x_approx, b, dtype=dtype) if x_approx is not None else None
    r_norm = vector_norm(r, norm=vnorm, dtype=dtype) if r is not None else None

    rhs_bound = (
        perturbation_bound_rhs(cond, b, delta_b, norm=vnorm, dtype=dtype)
        if delta_b is not None
        else None
    )
    full_bound = (
        perturbation_bound_full(cond, A_t, delta_A, b, delta_b, norm=norm, dtype=dtype)
        if (delta_A is not None and delta_b is not None)
        else None
    )

    return SensitivityResult(
        norm_name=norm,
        norm_A=nA,
        norm_A_inv=nA_inv,
        cond=cond,
        residual=r,
        residual_norm=r_norm,
        rhs_perturbation_bound=rhs_bound,
        full_perturbation_bound=full_bound,
    )


def main() -> None:
    A = np.array([[1.0, 1.0 / 2.0], [1.0 / 2.0, 1.0 / 3.0]], dtype=np.float64)
    b = np.array([1.5, 5.0 / 6.0], dtype=np.float64)
    v = np.array([-3.0, 4.0, 1.0], dtype=np.float64)

    # Normas vectoriales
    assert np.isclose(vector_norm(v, "M"), np.linalg.norm(v, ord=np.inf))
    assert np.isclose(vector_norm(v, "L"), np.linalg.norm(v, ord=1))
    assert np.isclose(vector_norm(v, "E"), np.linalg.norm(v, ord=2))

    # Normas matriciales y número de condición
    assert np.isclose(matrix_norm(A, "M"), np.linalg.norm(A, ord=np.inf))
    assert np.isclose(matrix_norm(A, "L"), np.linalg.norm(A, ord=1))
    assert np.isclose(matrix_norm(A, "F"), np.linalg.norm(A, ord="fro"))
    assert np.isclose(matrix_norm(A, "E"), np.linalg.norm(A, ord=2))

    assert np.isclose(condition_number(A, "M"), np.linalg.cond(A, p=np.inf))
    assert np.isclose(condition_number(A, "L"), np.linalg.cond(A, p=1))
    assert np.isclose(condition_number(A, "E"), np.linalg.cond(A, p=2))

    # Sensibilidad y cota de perturbación
    x = np.linalg.solve(A, b)
    delta_b = np.array([1e-4, -1e-4], dtype=np.float64)
    delta_A = np.array([[1e-5, 0.0], [0.0, -1e-5]], dtype=np.float64)
    x_pert = np.linalg.solve(A + delta_A, b + delta_b)

    diag = analyze_sensitivity(A, b, x_approx=x, delta_A=delta_A, delta_b=delta_b, norm="M")
    rel_err = vector_norm(x_pert - x, "M") / vector_norm(x, "M")
    assert diag.full_perturbation_bound is not None
    assert rel_err <= diag.full_perturbation_bound + 1e-15

    print("normas_sensibilidad.py: todas las verificaciones pasaron correctamente.")
    print(f"cond_M(A) = {diag.cond:.4f}, error_rel = {rel_err:.6e} <= cota = {diag.full_perturbation_bound:.6e}")


if __name__ == "__main__":
    main()
