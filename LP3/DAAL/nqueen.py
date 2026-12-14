
# N-Queens Problem using Backtracking

def solveNQueens(n):
    col = set()
    posDiag = set()
    negDiag = set()

    res = []
    board = [['.' for i in range(n)] for i in range(n)]

    # Place first Queen manually
    board[0][1] = 'Q'
    col.add(1)
    posDiag.add(1)
    negDiag.add(-1)

    def backtrack(r):
        if r == n:
            res.append([''.join(row) for row in board])
            return

        for c in range(n):
            if c in col or (r+c) in posDiag or (r-c) in negDiag:
                continue

            col.add(c)
            posDiag.add(r+c)
            negDiag.add(r-c)
            board[r][c] = 'Q'

            backtrack(r+1)

            col.remove(c)
            posDiag.remove(r+c)
            negDiag.remove(r-c)
            board[r][c] = '.'

    backtrack(1)
    return res


def printSolutions(boards):
    i = 1
    for board in boards:
        print(f"Solution {i}:")
        for row in board:
            print(' '.join(row))
        print()
        i += 1


# main
if __name__ == "__main__":
    boards = solveNQueens(4)
    printSolutions(boards)

    print("Time Complexity: O(N!)")
    print("Space Complexity: O(N²)")
