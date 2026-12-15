"""Método de Eliminación de Gauss-Jordan para sistemas lineales e inversión.

Expone las variantes presentes en los programas Fortran de la cátedra:
pivoteo nulo ("none"), parcial ("partial") o escalado ("scaled"), múltiples
términos independientes, cálculo de matriz inversa mediante matriz ampliada
[A | I] -> [I | A^{-1}] y precisión configurable (float32/float64).
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Literal

import numpy as np


PivotingMode = Literal["none", "partial", "scaled"]


@dataclass
class GaussJordanResult:
    x: np.ndarray
    rref: np.ndarray
    inverse: np.ndarray | None
    det: float
    swaps: int
    residual: float


def _select_pivot_row(
    mat: np.ndarray,
    col: int,
    pivoting: PivotingMode,
    scales: np.ndarray | None,
) -> int:
    """Selecciona la fila pivote en la columna `col`."""
    if pivoting == "none":
        return col
    if pivoting == "partial":
        return col + int(np.argmax(np.abs(mat[col:, col])))
    if pivoting == "scaled":
        assert scales is not None
        ratios = np.abs(mat[col:, col]) / scales[col:]
        return col + int(np.argmax(ratios))
    raise ValueError(f"Modo de pivoteo desconocido: {pivoting}")


def solve_gauss_jordan(
    A: np.ndarray,
    b: np.ndarray,
    pivoting: PivotingMode = "partial",
    compute_inverse: bool = False,
    dtype: type[np.floating] = np.float64,
) -> GaussJordanResult:
    """Resuelve Ax = b (y opcionalmente A^{-1}) mediante Gauss-Jordan."""
    A_t = np.array(A, dtype=dtype, copy=True)
    b_t = np.array(b, dtype=dtype, copy=True)
    if A_t.ndim != 2 or A_t.shape[0] != A_t.shape[1]:
        raise ValueError("La matriz A debe ser cuadrada.")
    n = A_t.shape[0]
    if b_t.shape[0] != n:
        raise ValueError("Dimensiones incompatibles entre A y b.")

    is_1d = b_t.ndim == 1
    b_mat = b_t[:, np.newaxis] if is_1d else b_t
    m = b_mat.shape[1]

    blocks = [A_t, b_mat]
    if compute_inverse:
        blocks.append(np.eye(n, dtype=dtype))
    aug = np.hstack(blocks)

    scales: np.ndarray | None = None
    if pivoting == "scaled":
        scales = np.max(np.abs(A_t), axis=1)
        if np.any(scales == 0):
            raise ValueError("Matriz singular: fila nula detectada en pivoteo escalado.")

    swaps = 0
    det_acc = 1.0

    for t in range(n):
        pivot_row = _select_pivot_row(aug, t, pivoting, scales)
        if pivot_row != t:
            aug[[t, pivot_row]] = aug[[pivot_row, t]]
            if scales is not None:
                scales[[t, pivot_row]] = scales[[pivot_row, t]]
            swaps += 1

        piv = aug[t, t]
        if piv == 0:
            raise ZeroDivisionError(f"Pivote nulo en la columna {t}.")
        det_acc *= float(piv)

        aug[t, t:] = (aug[t, t:] / piv).astype(dtype)
        aug[t, t] = dtype(1.0)

        for fila in range(n):
            if fila == t:
                continue
            factor = aug[fila, t]
            if factor != 0:
                aug[fila, t:] = (aug[fila, t:] - factor * aug[t, t:]).astype(dtype)
                aug[fila, t] = dtype(0.0)

    x_mat = aug[:, n : n + m]
    x = x_mat[:, 0] if is_1d else x_mat
    inv = aug[:, n + m :] if compute_inverse else None
    det = ((-1) ** swaps) * det_acc
    res = float(np.linalg.norm(A_t @ x - b_t, ord=np.inf))

    return GaussJordanResult(
        x=x,
        rref=aug,
        inverse=inv,
        det=det,
        swaps=swaps,
        residual=res,
    )


def inverse_gauss_jordan(
    A: np.ndarray,
    pivoting: PivotingMode = "partial",
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Calcula la inversa de A mediante Gauss-Jordan sobre [A | I]."""
    A_t = np.asarray(A, dtype=dtype)
    n = A_t.shape[0]
    res = solve_gauss_jordan(
        A_t,
        np.zeros(n, dtype=dtype),
        pivoting=pivoting,
        compute_inverse=True,
        dtype=dtype,
    )
    assert res.inverse is not None
    return res.inverse


def main() -> None:
    # Sistema de 5_GaussJordan/main.f90
    A = np.array(
        [
            [2.0, 1.0, 0.0],
            [0.0, 2.0, 1.0],
            [1.0, 1.0, 2.0],
        ],
        dtype=np.float64,
    )
    b = np.array([8.0, 5.0, 7.0], dtype=np.float64)
    x_ref = np.linalg.solve(A, b)
    inv_ref = np.linalg.inv(A)

    for mode in ("none", "partial", "scaled"):
        res = solve_gauss_jordan(A, b, pivoting=mode, compute_inverse=True)
        assert np.allclose(res.x, x_ref, atol=1e-12), f"Fallo en x para {mode}"
        assert res.inverse is not None
        assert np.allclose(res.inverse, inv_ref, atol=1e-12), f"Fallo en inversa para {mode}"
        assert np.isclose(res.det, np.linalg.det(A), atol=1e-12)

    # Múltiples términos independientes
    B = np.column_stack([b, np.array([1.0, 0.0, -1.0])])
    res_multi = solve_gauss_jordan(A, B, pivoting="partial")
    assert np.allclose(res_multi.x, np.linalg.solve(A, B), atol=1e-12)

    # Inversa en float32
    inv_32 = inverse_gauss_jordan(A, pivoting="partial", dtype=np.float32)
    assert np.allclose(inv_32, inv_ref, atol=1e-5)

    print("gauss_jordan.py: todas las verificaciones pasaron correctamente.")
    print(f"x = {solve_gauss_jordan(A, b).x}")


if __name__ == "__main__":
    main()
