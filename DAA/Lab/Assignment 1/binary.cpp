#include<iostream>
#include<vector>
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

bool binaryRecusrive(vector<int> &arr, int n, int min, int max){
    if(min > max)
        return false;
    int mid = min + (max - min) / 2;
    if(arr[mid] == n)
        return true; 
    else if(arr[mid] > n)
        binaryRecusrive(arr, n , min, mid - 1);
    else if(arr[mid] < n)
        binaryRecusrive(arr, n , mid + 1, max);

}

int main(){
    vector<int> arr = {1,2,3,5,7,8,9,10,15,70};
    int n = 15;
    cout << "Iterative result: " << endl;
    if(binaryIterative(arr, n))
        cout << "Found " << n << " in entered array." << endl;
    else
        cout <<  n << " not found in entered array." << endl;
 
    cout << "Recursive result: " << endl;
    if(binaryRecusrive(arr, n, 0, arr.size() - 1))
        cout << "Found " << n << " in entered array." << endl;
    else
        cout <<  n << " not found in entered array." << endl;
}