#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

// void printMaxActivities(vector<int> startTimes, vector<int> finishTimes) {
//     int n = startTimes.size();
    
//     vector<pair<int, int>> activities;
//     for(int i = 0; i < n; i++) {
//         activities.push_back({finishTimes[i], i});
//     }
    
//     // Sort activities by finish time
//     sort(activities.begin(), activities.end());
    
//     // Select first activity
//     int selectedCount = 1;
//     int currentFinishTime = activities[0].first;
    
//     cout << "Selected activities in order: " << activities[0].second;
    
//     // Select remaining activities
//     for(int i = 1; i < n; i++) {
//         int currentActivity = activities[i].second;
        
//         // If this activity starts after the previous one finishes
//         if(startTimes[currentActivity] >= currentFinishTime) {
//             cout << ", " << currentActivity;
//             selectedCount++;
//             currentFinishTime = activities[i].first;
//         }
//     }
    
//     cout << "\nTotal activities selected: " << selectedCount << endl;
// }

void printMaxActs(vector<int> &start, vector<int> &finish){
    int n = start.size();
    cout << "Following activities are selected: " << endl;
    int i = 0 ; 
    cout << i << " ";
    int counter = 1;

    for(int j = 1; j < n; j++){
        if(start[j] >= finish[i]){
            cout << j << " ";
            i = j;
            counter++;
        }
    }

    cout << endl << "Number of Activities selected: " << counter ;
}


int main() {
    vector<int> startTimes = {1, 3, 0, 5, 8, 5};
    vector<int> finishTimes = {2, 4, 6, 7, 9, 9};
    
    printMaxActs(startTimes, finishTimes);
    return 0;
}