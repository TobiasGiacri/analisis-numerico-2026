"""Método de Eliminación Gaussiana para sistemas lineales Ax = b.

Expone las variantes presentes en los programas Fortran de la cátedra:
pivoteo nulo ("none"), pivoteo parcial ("partial"), pivoteo parcial escalado
("scaled"), precisión configurable (float32/float64), refinamiento iterativo,
cálculo de determinante e inversa.
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Literal

import numpy as np


PivotingMode = Literal["none", "partial", "scaled"]


@dataclass
class GaussResult:
    x: np.ndarray
    U: np.ndarray
    b_mod: np.ndarray
    det: float
    swaps: int
    residual: float


def _select_pivot_row(
    U: np.ndarray,
    col: int,
    pivoting: PivotingMode,
    scales: np.ndarray | None,
) -> int:
    """Selecciona la fila pivote en la columna `col` según el modo indicado."""
    n = U.shape[0]
    if pivoting == "none":
        return col
    if pivoting == "partial":
        rel = int(np.argmax(np.abs(U[col:, col])))
        return col + rel
    if pivoting == "scaled":
        assert scales is not None
        ratios = np.abs(U[col:, col]) / scales[col:]
        rel = int(np.argmax(ratios))
        return col + rel
    raise ValueError(f"Modo de pivoteo desconocido: {pivoting}")


def _forward_elimination(
    A: np.ndarray,
    b: np.ndarray,
    pivoting: PivotingMode = "partial",
    dtype: type[np.floating] = np.float64,
) -> tuple[np.ndarray, np.ndarray, int]:
    """Ejecuta la eliminación hacia adelante sobre [A | b]."""
    U = np.array(A, dtype=dtype, copy=True)
    b_mod = np.array(b, dtype=dtype, copy=True)
    if U.ndim != 2 or U.shape[0] != U.shape[1]:
        raise ValueError("La matriz A debe ser cuadrada.")
    n = U.shape[0]
    if b_mod.shape[0] != n:
        raise ValueError("Dimensiones incompatibles entre A y b.")

    scales: np.ndarray | None = None
    if pivoting == "scaled":
        scales = np.max(np.abs(U), axis=1)
        if np.any(scales == 0):
            raise ValueError("Matriz singular: fila nula detectada en pivoteo escalado.")

    swaps = 0
    for k in range(n - 1):
        pivot_row = _select_pivot_row(U, k, pivoting, scales)
        if pivot_row != k:
            U[[k, pivot_row]] = U[[pivot_row, k]]
            b_mod[[k, pivot_row]] = b_mod[[pivot_row, k]]
            if scales is not None:
                scales[[k, pivot_row]] = scales[[pivot_row, k]]
            swaps += 1

        piv = U[k, k]
        if piv == 0:
            raise ZeroDivisionError(f"Pivote nulo en la columna {k}.")

        for i in range(k + 1, n):
            factor = U[i, k] / piv
            U[i, k] = dtype(0.0)
            U[i, k + 1 :] = (U[i, k + 1 :] - factor * U[k, k + 1 :]).astype(dtype)
            b_mod[i] = (b_mod[i] - factor * b_mod[k]).astype(dtype)

    if U[n - 1, n - 1] == 0:
        raise ZeroDivisionError(f"Pivote nulo en la columna {n - 1}.")

    return U, b_mod, swaps


def backward_substitution(
    U: np.ndarray,
    b: np.ndarray,
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Resuelve Ux = b mediante sustitución regresiva (U triangular superior)."""
    U_t = np.asarray(U, dtype=dtype)
    b_t = np.asarray(b, dtype=dtype)
    n = U_t.shape[0]
    x_shape = (n,) if b_t.ndim == 1 else (n, b_t.shape[1])
    x = np.zeros(x_shape, dtype=dtype)

    for i in range(n - 1, -1, -1):
        if U_t[i, i] == 0:
            raise ZeroDivisionError(f"Elemento diagonal nulo en fila {i}.")
        if b_t.ndim == 1:
            suma = np.dot(U_t[i, i + 1 :], x[i + 1 :])
            x[i] = (b_t[i] - suma) / U_t[i, i]
        else:
            suma = U_t[i, i + 1 :] @ x[i + 1 :, :]
            x[i, :] = (b_t[i, :] - suma) / U_t[i, i]

    return x.astype(dtype)


def solve_gauss(
    A: np.ndarray,
    b: np.ndarray,
    pivoting: PivotingMode = "partial",
    dtype: type[np.floating] = np.float64,
    refine: bool = False,
    refine_tol: float = 1e-12,
    refine_max_iter: int = 20,
) -> GaussResult:
    """Resuelve Ax = b por eliminación gaussiana con opción de pivoteo y refinamiento."""
    A_t = np.array(A, dtype=dtype, copy=True)
    b_t = np.array(b, dtype=dtype, copy=True)
    U, b_mod, swaps = _forward_elimination(A_t, b_t, pivoting=pivoting, dtype=dtype)
    x = backward_substitution(U, b_mod, dtype=dtype)
    det = float(((-1) ** swaps) * np.prod(np.diag(U), dtype=np.float64))

    if refine and b_t.ndim == 1:
        x = refine_solution(
            A_t,
            b_t,
            x,
            tol=refine_tol,
            max_iter=refine_max_iter,
            pivoting=pivoting,
            dtype=dtype,
        )

    res = float(np.linalg.norm(A_t @ x - b_t, ord=np.inf))
    return GaussResult(
        x=x,
        U=U,
        b_mod=b_mod,
        det=det,
        swaps=swaps,
        residual=res,
    )


def refine_solution(
    A: np.ndarray,
    b: np.ndarray,
    x: np.ndarray,
    tol: float = 1e-12,
    max_iter: int = 20,
    pivoting: PivotingMode = "partial",
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Refinamiento iterativo de Gauss: resuelve A * dx = r con r = A*x - b."""
    A_t = np.asarray(A, dtype=dtype)
    b_t = np.asarray(b, dtype=dtype)
    x_ref = np.array(x, dtype=dtype, copy=True)

    for _ in range(max_iter):
        r = (A_t @ x_ref - b_t).astype(dtype)
        if float(np.max(np.abs(r))) <= tol:
            break
        U, r_mod, _ = _forward_elimination(A_t, r, pivoting=pivoting, dtype=dtype)
        dx = backward_substitution(U, r_mod, dtype=dtype)
        x_ref = (x_ref - dx).astype(dtype)

    return x_ref


def gauss_determinant(
    A: np.ndarray,
    pivoting: PivotingMode = "partial",
    dtype: type[np.floating] = np.float64,
) -> float:
    """Calcula el determinante de A mediante eliminación gaussiana."""
    n = np.asarray(A).shape[0]
    res = solve_gauss(A, np.zeros(n, dtype=dtype), pivoting=pivoting, dtype=dtype)
    return res.det


def gauss_inverse(
    A: np.ndarray,
    pivoting: PivotingMode = "partial",
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Calcula la matriz inversa A^{-1} resolviendo A X = I por Gauss."""
    A_t = np.asarray(A, dtype=dtype)
    n = A_t.shape[0]
    eye = np.eye(n, dtype=dtype)
    res = solve_gauss(A_t, eye, pivoting=pivoting, dtype=dtype)
    return res.x


def main() -> None:
    # Sistema de C3E0Gauss/main.f90
    A = np.array(
        [
            [2.0, 0.0, 0.0, 0.0],
            [1.0, 1.5, 0.0, 0.0],
            [0.0, -3.0, 0.5, 0.0],
            [2.0, -2.0, 1.0, 1.0],
        ],
        dtype=np.float64,
    )
    b = np.array([3.0, 4.5, -6.6, 0.8], dtype=np.float64)
    x_ref = np.linalg.solve(A, b)

    for mode in ("none", "partial", "scaled"):
        res = solve_gauss(A, b, pivoting=mode, dtype=np.float64)
        assert np.allclose(res.x, x_ref, atol=1e-12), f"Fallo en modo {mode}"
        assert np.isclose(res.det, np.linalg.det(A), atol=1e-12)

    # Caso que requiere pivoteo (cero en la diagonal)
    A_piv = np.array([[0.0, 2.0, 1.0], [1.0, -2.0, -3.0], [-1.0, 1.0, 2.0]], dtype=np.float64)
    b_piv = np.array([5.0, -6.0, 3.0], dtype=np.float64)
    x_piv_ref = np.linalg.solve(A_piv, b_piv)
    for mode in ("partial", "scaled"):
        res_piv = solve_gauss(A_piv, b_piv, pivoting=mode)
        assert np.allclose(res_piv.x, x_piv_ref, atol=1e-12)

    # Inversa y refinamiento
    A_inv = gauss_inverse(A, pivoting="partial")
    assert np.allclose(A_inv, np.linalg.inv(A), atol=1e-12)

    res_32 = solve_gauss(A, b, pivoting="partial", dtype=np.float32, refine=True)
    assert np.allclose(res_32.x, x_ref, atol=1e-5)

    print("gauss.py: todas las verificaciones pasaron correctamente.")
    print(f"x = {solve_gauss(A, b).x}")


if __name__ == "__main__":
    main()
