#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;


int minPlatforms(vector<int> &arrival, vector<int> &depart){
    int n = arrival.size();

    vector<pair<int,int>> timePairs;
    for (int i = 0; i < n; i++) {
        timePairs.push_back({arrival[i], depart[i]});
    }
    sort(timePairs.begin(), timePairs.end());

    int platforms = 0;
    int max_plats = 0;
    int arr_i = 0;
    int dep_j = 0;

    while((arr_i < arrival.size()) && (dep_j < depart.size())){
        if (timePairs[arr_i].first <= timePairs[dep_j].second){
            platforms++;
            arr_i++;
        }
        else{
            if(platforms!= 0){
                platforms--; 
                dep_j++;
            }
        }
        if(platforms > max_plats)
            max_plats = platforms;
    }

    return max_plats;

}





int main() {
    vector<int> arrival = {900, 940, 950, 1100, 1500, 1800};
    vector<int> depart = {910, 1200, 1120, 1130, 1900, 2000};
    
    cout << "Maximum number of platforms required for the given Arrival and departure times is: " << minPlatforms(arrival, depart) << endl;
    return 0;
}