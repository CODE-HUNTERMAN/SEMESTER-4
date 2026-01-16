#include <iostream>
#include <vector>
#include <climits>
using namespace std;

bool binaryIterative(vector<int> &arr, int n) {
    int min = 0;
    int max = arr.size() - 1;
    while (min <= max) {
        int mid = min + (max - min) / 2;
        if (arr[mid] == n)
            return true;
        else if (arr[mid] < n)
            min = mid + 1;
        else
            max = mid - 1;
    }
    return false;
}

void merge(vector<int> &arr, int left, int mid, int right) {
    int n1 = mid - left + 1;
    int n2 = right - mid;

    vector<int> L(n1), R(n2);

    for (int i = 0; i < n1; i++)
        L[i] = arr[left + i];
    for (int j = 0; j < n2; j++)
        R[j] = arr[mid + 1 + j];

    int i = 0, j = 0, k = left;
    while (i < n1 && j < n2) {
        if (L[i] <= R[j]) {
            arr[k] = L[i];
            i++;
        } else {
            arr[k] = R[j];
            j++;
        }
        k++;
    }

    while (i < n1) {
        arr[k] = L[i];
        i++;
        k++;
    }

    while (j < n2) {
        arr[k] = R[j];
        j++;
        k++;
    }
}

void mergeSortRecursive(vector<int> &arr, int left, int right) {
    if (left >= right)
        return;

    int mid = left + (right - left) / 2;
    mergeSortRecursive(arr, left, mid);
    mergeSortRecursive(arr, mid + 1, right);
    merge(arr, left, mid, right);
}

int partition(vector<int> &arr, int low, int high) {
    int pivot = arr[high];
    int i = (low - 1);

    for (int j = low; j <= high - 1; j++) {
        if (arr[j] < pivot) {
            i++;
            swap(arr[i], arr[j]);
        }
    }
    swap(arr[i + 1], arr[high]);
    return (i + 1);
}

void quickSortRecursive(vector<int> &arr, int low, int high) {
    if (low < high) {
        int pi = partition(arr, low, high);
        quickSortRecursive(arr, low, pi - 1);
        quickSortRecursive(arr, pi + 1, high);
    }
}

vector<int> findMaxCrossingSubarray(vector<int> &arr, int low, int mid, int high){
    int leftSum = INT_MIN;
    int sum = 0;
    int maxLeft = mid;

    for(int i = mid; i >= low; --i){
        sum += arr[i];
        if(sum > leftSum){
            leftSum = sum;
            maxLeft = i;
        }
    }

    int rightSum = INT_MIN;
    sum = 0;
    int maxRight = mid + 1;

    for(int j = mid+1; j <= high; ++j){
        sum +=  arr[j];
        if(sum > rightSum){
            rightSum = sum;
            maxRight = j;
        }
    }

    return {maxLeft, maxRight, leftSum + rightSum};
}

vector<int> findMaxSubarray(vector<int> &arr,int low, int high ){
    if(low == high)
        return {low, high, arr[low]};
    else {
        int mid = (low + high) / 2 ;

        vector<int> leftResult = findMaxSubarray(arr, low, mid);
        vector<int> rightResult = findMaxSubarray(arr, mid + 1, high);
        vector<int> crossResult = findMaxCrossingSubarray(arr, low, mid, high);

        if(leftResult[2] > rightResult[2] && leftResult[2] >= crossResult[2]){
            return leftResult;
        }
        else if(rightResult[2] > leftResult[2] && rightResult[2] >= crossResult[2])
            return rightResult;
        else
            return crossResult;
    }
}

int main(){
    cout << "Ishtpreet's Assignment 1 Solution: " << endl ;

    // Ans 1
    vector<int> a1 = {2, 5, 8, 12, 16, 23, 38, 56, 72, 91};
    int n = 23;
    cout << "Ans 1:\nBinary Search on given array:  ";
    if(binaryIterative(a1, n))
        cout << n << " found in array." << endl;
    else
        cout << n << " not found in array." << endl;

    // Ans 2
    cout << endl << "Ans 2: " << endl;
    vector<int> a2 = { 12, 11, 13, 5, 6, 7 } ;
    cout << "Unsorted Array: " ;
    for(int i : a2){
        cout << i << " " ;
    }
    mergeSortRecursive(a2, 0, a2.size()-1);
    cout << endl << "Sorted Array: " ;
    for(int i : a2){
        cout << i << " " ;
    }

    // Ans 3
    cout << endl << endl << "Ans 3: " << endl;
    vector<int> a3 = { 4, 2, 6, 9, 2 };
    cout << "Unsorted Array: ";
    for(int i : a3) {
        cout << i << " ";
    }
    cout << endl;
    quickSortRecursive(a3, 0, a3.size() - 1);
    cout << "Sorted Array: ";
    for(int i : a3) {
        cout << i << " ";
    }
    cout << endl << endl;

    // Ans 4
    cout << "Ans 4: " << endl;
    vector<int> a4 = {-2, -5, 6, -2, -3, 1, 5, -6};
    int low = 0;
    int high = a4.size() - 1;
    vector<int> result = findMaxSubarray(a4, low, high);
    cout << "Maximum subarray is from index " << result[0] << " to " << result[1] << " with sum " << result[2] << endl;
    cout << endl;
    return 0;
}