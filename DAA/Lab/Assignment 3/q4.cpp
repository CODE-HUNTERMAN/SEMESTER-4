#include<iostream>
#include<vector>
#include<algorithm>
using namespace std;

int MaximalSquare(vector<vector<int>> &mat, int rows, int cols){
    vector<int> prev(cols + 1, 0);
    vector<int> curr(cols + 1, 0);

    int max_side = 0;

    for(int i = 0; i < rows; i++){
        for(int j = 0; j < cols; j++){
            if (mat[i][j] == 1){
                curr[j + 1] = min({prev[j], curr[j], prev[j + 1]}) + 1;
                max_side = max(max_side, curr[j + 1]);
            }
            else
                curr[j + 1] = 0;
        }
        prev = curr;
    }

    return max_side ;
}

int main() {
    vector<vector<int>> mat = {
        {1, 0, 1, 0, 0},
        {1, 0, 1, 1, 1},
        {1, 1, 1, 1, 1},
        {1, 0, 0, 1, 0}
    };

    int rows = mat.size();
    int cols = mat[0].size();

    int max_square = MaximalSquare(mat, rows, cols);

    cout << "The side of the largest square is: " << max_square << endl;

    return 0;
}
