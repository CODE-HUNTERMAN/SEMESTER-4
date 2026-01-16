#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct Job{
    char id;
    int dead;
    int profit;
};

bool compareProfit(Job a, Job b){
    return a.profit > b.profit;
}

void printJobScheduling(vector<Job> &arr){
    int n = arr.size();

    sort(arr.begin(), arr.end(), compareProfit);

    vector<int> result(n);             // Store final result
    vector<bool> slot(n, false);       // Store available slots, false = available
    int max_profit = 0;
    for(int i = 0; i < n; i++){
        for(int j = min(n, arr[i].dead - 1); j >= 0; j--){
            
            if(slot[j] == false){
                result[j] = i;
                slot[j] = true;     // Slot unavailable
                break;
            }
        }
    }

    cout << "Solution to the Job scheduling problem is: " << endl;
    for(int i = 0; i < n; i++){
        if (slot[i]){
            cout << arr[result[i]].id << " " ;
            max_profit += arr[result[i]].profit;
        }

    }
    cout << "\nThe max profit acheived: " << max_profit;
}

int main(){
    vector<Job> jobs = {
        {'a', 4, 20},
        {'b', 1, 10},
        {'c', 1, 40},
        {'d', 1, 30}
    };

    printJobScheduling(jobs);
    return 0;
}