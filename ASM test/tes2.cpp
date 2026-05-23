#include <bits/stdc++.h>
using namespace std;
vector<string> tokenizer(string s)
{
    vector<string> tokens;
    // cout << s << endl;
    string temp = "";
    for (int i = 0; i < s.size(); i++)
    {
        if (s[i] == ' ' or s[i] == '\t' or s[i] == '\n' or s[i] == ',')
        {
            if (temp != "")
            {
                tokens.push_back(temp);
                temp = "";
            }
        }
        else
        {
            temp += s[i];
        }
    }
    if (temp != "")
    {
        tokens.push_back(temp);
    }
    // for (auto x : tokens)
    // {
    //     cout << x << " ";
    // }
    // cout << endl;
    return tokens;
}
int main()
{
    string s;
    cin >> s;
    vector<string> tokens = tokenizer(s);
    for (auto x : tokens)
    {
        cout << x << " ";
    }
    cout << endl;
    return 0;
}