#include<iostream>
#include<vector>
using namespace std;

int LCS(string &s1, string &s2, int m, int n, vector<vector<int>> &memo) {
    if (m == 0 || n == 0)
        return 0;
    
    if (memo[m][n] != -1)
        return memo[m][n];

    // Match
    if (s1[m - 1] == s2[n - 1])
        return memo[m][n] = 1 + LCS(s1, s2, m - 1, n - 1, memo);
    
    // Don't match
    return memo[m][n] = max(LCS(s1, s2, m, n - 1, memo), LCS(s1, s2, m - 1, n, memo));    
}

int main(){

    string s1 = "AGGTAB";
    string s2 = "GXTXAYB";

    int m = s1.length();
    int n = s2.length();
    vector<vector<int>> memo(m + 1, vector<int>(n + 1, -1));

    cout << "Longgest common subsequence possible from " << s1 << " and  " << s2 << " is " << LCS(s1, s2, m, n, memo);

}