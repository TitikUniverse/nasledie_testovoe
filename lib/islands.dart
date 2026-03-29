/// Соседство только по вертикали и горизонтали
class Islands {
  static int numIslands(List<List<String>> grid) {
    if (grid.isEmpty || grid[0].isEmpty) return 0;

    final work = _cloneGrid(grid);
    final rows = work.length;
    final cols = work[0].length;
    int islands = 0;

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        if (work[i][j] == '1') {
          islands++;
          _floodFill(work, i, j, rows, cols);
        }
      }
    }

    return islands;
  }

  /// Размер самого большого острова (число клеток `'1'` в одной компоненте). Пустая сетка -> 0
  static int maxIslandSize(List<List<String>> grid) {
    if (grid.isEmpty || grid[0].isEmpty) return 0;

    final work = _cloneGrid(grid);
    final rows = work.length;
    final cols = work[0].length;
    int best = 0;

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        if (work[i][j] == '1') {
          final size = _floodFill(work, i, j, rows, cols);
          if (size > best) best = size;
        }
      }
    }

    return best;
  }

  static List<List<String>> _cloneGrid(List<List<String>> grid) {
    return grid.map((row) => List<String>.from(row)).toList();
  }

  // ИИ подсказал как реализовать flood fill алгоритм DFS c O(m*n)
  /// Заливает одну связную компоненту суши: помечает клетки `'0'`, возвращает их количество
  static int _floodFill(List<List<String>> grid, int r, int c, int rows, int cols) {
    // ИИ подсказал использовать stack для обхода графа, так как это более эффективно, чем рекурсия
    final stack = <(int, int)>[(r, c)];
    int count = 0;

    while (stack.isNotEmpty) {
      final (x, y) = stack.removeLast();

      if (x < 0 || x >= rows || y < 0 || y >= cols) continue;
      if (grid[x][y] == '0') continue;

      grid[x][y] = '0';
      count++;

      // Четыре соседа по кресту (без диагоналей)
      stack.add((x + 1, y));
      stack.add((x - 1, y));
      stack.add((x, y + 1));
      stack.add((x, y - 1));
    }

    return count;
  }
}
