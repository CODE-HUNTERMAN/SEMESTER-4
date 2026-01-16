#include <iostream>
#include <vector>
using namespace std;

bool found = 0;

void FindSubsetSum(int index, int size, int arr[], int target, vector<int>& subset) {
    if (target == 0) {
        found = 1;
        cout << "[ ";
        for (int i = 0; i < subset.size(); i++) {
            cout << subset[i] << " ";
        }
        cout << "]";
        return;
    }

    if (index == size) {
        return;
    }

    FindSubsetSum(index + 1, size, arr, target, subset);

    if (arr[index] <= target) {
        subset.push_back(arr[index]);
        FindSubsetSum(index + 1, size, arr, target - arr[index], subset);
        subset.pop_back();
    }
}

int main() {
    int arr1[] = { 1, 2, 1 };
    int target1 = 3;
    int size1 = sizeof(arr1) / sizeof(arr1[0]);
    vector<int> subset1;
    cout << "Output 1, Target 3:" << endl;
    FindSubsetSum(0, size1, arr1, target1, subset1);
    cout << endl << endl;
    found = 0;

    int arr2[] = { 3, 34, 4, 12, 5, 2 };
    int target2 = 30;
    int size2 = sizeof(arr2) / sizeof(arr2[0]);
    vector<int> subset2;
    cout << "Output 2, Target 30:" << endl;
    FindSubsetSum(0, size2, arr2, target2, subset2);
    if (!found) {
        cout << "There is no such subset";
    }

    cout << endl << endl;
    found = 0;

    int arr3[] = { 10, 20, 15, 5, 25 };
    int target3 = 40;
    int size3 = sizeof(arr3) / sizeof(arr3[0]);
    vector<int> subset3;
    cout << "Output 3, Target 40:" << endl;
    FindSubsetSum(0, size3, arr3, target3, subset3);
    if (!found) {
        cout << "\nThere is no such subset";
    }

    return 0;
}
