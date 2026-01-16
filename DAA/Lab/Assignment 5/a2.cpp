#include <iostream>
#include <vector>
#include <stack>
using namespace std;

void dfs(int v, vector<vector<int>>& adj, vector<bool>& visited, stack<int>& st) {
    visited[v] = true;
    for (int u : adj[v]) {
        if (!visited[u])
            dfs(u, adj, visited, st);
    }
    st.push(v);
}

int main() {
    int V = 6;
    vector<vector<int>> edges = {{2,3}, {3,1}, {4,0}, {4,1}, {5,0}, {5,2}};
    vector<vector<int>> adj(V);
    for (auto& e : edges) {
        adj[e[0]].push_back(e[1]);
    }

    vector<bool> visited(V, false);
    stack<int> st;

    for (int i = 0; i < V; ++i) {
        if (!visited[i])
            dfs(i, adj, visited, st);
    }

    while (!st.empty()) {
        cout << st.top() << " ";
        st.pop();
    }
    cout << endl;
    return 0;
}