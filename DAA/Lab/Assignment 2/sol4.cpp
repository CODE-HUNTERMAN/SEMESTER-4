#include <iostream> 
#include <vector> 
#include <algorithm> 
using namespace std; 

struct Items {
    double value;
    double wt;
};

bool compareValuePerWeight(Items x, Items y) {
    return (x.value / x.wt) > (y.value / y.wt);
}

double maximizeFraction(vector<Items> &arr, double cap) {
    sort(arr.begin(), arr.end(), compareValuePerWeight);

    double totalVal = 0.0;
    for (auto &p : arr) {
        if (cap >= p.wt) {
            totalVal += p.value;
            cap -= p.wt;
        } else {
            totalVal += p.value * (cap / p.wt);
            break;
        }
    }
    return totalVal;
}

int main() {
    vector<Items> arr = {{60, 10}, {100, 20}, {120, 30}};
    double cap = 50;
    double outcome = maximizeFraction(arr, cap);
    cout << "Highest possible profit is: " << outcome << endl;
    return 0;
}
