<!-- Source: Metodos directos vs indirectos.docx -->

Métodos directos y Métodos indirectos:

En contraste con los métodos directos, los métodos iterativos en análisis numérico presentan una característica distintiva al no concluir después de una secuencia finita de pasos; en su lugar, permiten interrumpir el proceso una vez que se ha alcanzado la exactitud deseada en la solución. Este enfoque se selecciona cuando no se dispone de un método para obtener la solución de manera exacta, o cuando la obtención precisa requeriría un esfuerzo computacional considerable.

Los métodos iterativos son particularmente útiles cuando se busca una solución aproximada, y se pueden interrumpir en un número relativamente reducido de iteraciones. La cantidad de operaciones necesarias para resolver un sistema de n ecuaciones lineales, especialmente cuando n es considerablemente grande, varía entre los métodos directos e iterativos.

En el caso de los métodos directos, como la Triangulación de Gauss, la Diagonalización de Gauss, el Método de Thomas y la Factorización de Crout, la cantidad de operaciones requeridas se aproxima a (O(n^3/3). Por otro lado, los métodos iterativos, como Gauss-Seidel y el Método de Jacobi, reducen significativamente la cantidad de operaciones a O(n^2). Si, además, se aplican métodos iterativos adaptados a matrices muy ralas, la cantidad de operaciones se reduce aún más, aproximándose a O(n).

Los métodos iterativos, al depender del refinamiento de los valores iniciales propuestos, se caracterizan por ser auto-correctivos. Esta propiedad los hace menos susceptibles a los errores acumulativos por redondeo en comparación con los métodos directos. En resumen, los métodos iterativos ofrecen una alternativa eficiente y precisa, especialmente en la resolución de sistemas de ecuaciones lineales de gran envergadura, donde la optimización del esfuerzo computacional es esencial.
