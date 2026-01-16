#include <iostream>
#include <vector>
using namespace std;

int knapsackDP(int W, vector<int>& profit, vector<int>& weight, int N) {
    vector<int> dp(W + 1, 0);
    for (int i = 0; i < N; i++) { 
        for (int w = W; w >= weight[i]; w--) { 
            dp[w] = max(dp[w], profit[i] + dp[w - weight[i]]);
        }
    }
    return dp[W]; 
}

int main() {
    vector<int> profit = {1, 2, 3};
    vector<int> weight = {4, 5, 1};
    int W = 4, N = profit.size();
    cout << "Maximum Profit possible with the given input is: " << knapsackDP(W, profit, weight, N) << endl;
    return 0;
}