import numpy as np
import matplotlib.pyplot as plt

# Cargar los datos desde el archivo 'polinomio.dat'
data = np.loadtxt('polinomio.dat')

# Separar los datos en dos arrays: t y Vr
t = data[:, 0]
Vr = data[:, 1]

# Ajuste de polinomio de segundo grado
coef = np.polyfit(t, Vr, 2)
polinomio = np.poly1d(coef)

# Crear los valores de ajuste para la gráfica
t_fit = np.linspace(min(t), max(t), 100)
Vr_fit = polinomio(t_fit)

# Graficar los datos experimentales y el ajuste
plt.scatter(t, Vr, color='blue', label='Datos experimentales')
plt.plot(t_fit, Vr_fit, color='red', label=f'Polinomio Ajustado: {coef[0]:.5f} x² + {coef[1]:.5f} x + {coef[2]:.5f}')

# Etiquetas y título
plt.xlabel('t (seg)')
plt.ylabel('Vr (V)')
plt.title('Ajuste de Polinomio de Segundo Grado')

# Mostrar leyenda
plt.legend()

# Mostrar la gráfica
plt.show()
