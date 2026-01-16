#include <iostream>
#include <vector>
#include <stack>
using namespace std;

void dfs1(int v, const vector<vector<int>>& adj, vector<bool>& vis, stack<int>& st) {
    vis[v] = true;
    for (int u : adj[v])
        if (!vis[u])
            dfs1(u, adj, vis, st);
    st.push(v);
}

void dfs2(int v, const vector<vector<int>>& radj, vector<bool>& vis, vector<int>& comp) {
    vis[v] = true;
    comp.push_back(v);
    for (int u : radj[v])
        if (!vis[u])
            dfs2(u, radj, vis, comp);
}

int main() {
    int V, E;
    cin >> V >> E;
    vector<vector<int>> adj(V), radj(V);
    for (int i = 0, u, v; i < E; ++i) {
        cin >> u >> v;
        adj[u].push_back(v);
        radj[v].push_back(u);
    }

    vector<bool> vis(V, false);
    stack<int> st;
    for (int i = 0; i < V; ++i)
        if (!vis[i])
            dfs1(i, adj, vis, st);

    fill(vis.begin(), vis.end(), false);
    while (!st.empty()) {
        int v = st.top(); st.pop();
        if (!vis[v]) {
            vector<int> comp;
            dfs2(v, radj, vis, comp);
            // print one SCC
            for (int x : comp)
                cout << x << " ";
            cout << "\n";
        }
    }
    return 0;
}