#include <iostream>
#include <vector>
using namespace std;

void printBoard(vector<int>& board) {
    for (int i = 0; i < board.size(); i++) {
        cout << board[i];
        if (i < board.size() - 1) cout << " ";
    }
    cout << endl;
}

void solveNQueens(int row, int n, vector<int>& board, vector<bool>& cols, 
                 vector<bool>& leftDiagonal, vector<bool>& rightDiagonal) {
    // Base case
    if (row == n) {
        printBoard(board);
        return;
    }

    for (int col = 0; col < n; col++) {
        // checking if the position is safe
        if (!cols[col] && !leftDiagonal[row - col + n - 1] && !rightDiagonal[row + col]) {
            // placing the queen
            board[row] = col;
            cols[col] = true;
            leftDiagonal[row - col + n - 1] = true;
            rightDiagonal[row + col] = true;

            // Recursive call
            solveNQueens(row + 1, n, board, cols, leftDiagonal, rightDiagonal);

            // Backtrack: remove the queen and reset the flags
            cols[col] = false;
            leftDiagonal[row - col + n - 1] = false;
            rightDiagonal[row + col] = false;
        }
    }
}

int main() {
    int n;
    cout << "Enter the value of N: ";
    cin >> n;

    vector<int> board(n, 0);              
    vector<bool> cols(n, false);          
    vector<bool> leftDiagonal(2 * n - 1, false);  
    vector<bool> rightDiagonal(2 * n - 1, false);

    solveNQueens(0, n, board, cols, leftDiagonal, rightDiagonal);

    return 0;
}