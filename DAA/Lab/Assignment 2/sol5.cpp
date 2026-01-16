#include <iostream>
#include <queue>
#include <string>
#include <unordered_map>
using namespace std;

struct HuffmanNode {
    char data;
    int freq;
    HuffmanNode *left, *right;
    
    HuffmanNode(char data, int freq) {
        left = right = nullptr;
        this->data = data;
        this->freq = freq;
    }
};

struct Compare {
    bool operator()(HuffmanNode* l, HuffmanNode* r) {
        return l->freq > r->freq;
    }
};

class HuffmanCoding {
private:
    unordered_map<char, string> huffmanCodes;
    HuffmanNode* root;

    void generateCodes(HuffmanNode* root, string str) {
        if (!root) return;
        if (!root->left && !root->right) {
            huffmanCodes[root->data] = str;
        }
        generateCodes(root->left, str + "0");
        generateCodes(root->right, str + "1");
    }

public:
    HuffmanNode* buildTree(string text) {
        unordered_map<char, int> freq;
        for (char c : text) {
            freq[c]++;
        }

        priority_queue<HuffmanNode*, vector<HuffmanNode*>, Compare> minHeap;
        
        for (auto pair : freq) {
            minHeap.push(new HuffmanNode(pair.first, pair.second));
        }

        while (minHeap.size() > 1) {
            HuffmanNode *left = minHeap.top(); minHeap.pop();
            HuffmanNode *right = minHeap.top(); minHeap.pop();

            HuffmanNode *parent = new HuffmanNode('$', left->freq + right->freq);
            parent->left = left;
            parent->right = right;
            minHeap.push(parent);
        }

        root = minHeap.top();
        generateCodes(root, "");
        return root;
    }

    string encode(string text) {
        string encoded = "";
        for (char c : text) {
            encoded += huffmanCodes[c];
        }
        return encoded;
    }

    string decode(string encoded) {
        string decoded = "";
        HuffmanNode* current = root;
        
        for (char bit : encoded) {
            if (bit == '0') {
                current = current->left;
            } else {
                current = current->right;
            }

            if (!current->left && !current->right) {
                decoded += current->data;
                current = root;
            }
        }
        return decoded;
    }

    void printCodes() {
        for (auto pair : huffmanCodes) {
            cout << pair.first << ": " << pair.second << endl;
        }
    }
};

int main() {
    string text;
    cout << "Enter text to encode: ";
    getline(cin, text);

    HuffmanCoding huffman;
    
    cout << "Original text: " << text << endl;
    
    huffman.buildTree(text);
    
    cout << "\nHuffman Codes:\n";
    huffman.printCodes();
    
    string encoded = huffman.encode(text);
    cout << "\nEncoded text: " << encoded << endl;
    
    string decoded = huffman.decode(encoded);
    cout << "Decoded text: " << decoded << endl;

    return 0;
}