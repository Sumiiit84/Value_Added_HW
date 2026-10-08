s = "aabbccdd"

count = [0] * 26

for ch in s:
    index = ord(ch) - ord('a')
    count[index] += 1

for i in range(26):
    if count[i] > 0:
        print(chr(i + ord('a')), "=", count[i])
        

    
