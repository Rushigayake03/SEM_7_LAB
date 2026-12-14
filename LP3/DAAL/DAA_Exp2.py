import heapq

def huffman(chars, freq):
    # Create min heap
    h = [(f, i, c) for i, (c, f) in enumerate(zip(chars, freq))]
    heapq.heapify(h)

    # Build Huffman Tree
    counter = len(h)

    while len(h) > 1:
        a = heapq.heappop(h)
        b = heapq.heappop(h)

        new_node = (a[0] + b[0], counter, (a[2], b[2]))
        counter += 1

        heapq.heappush(h, new_node)

    # Generate Huffman Codes
    def code(tree, c=""):
        if isinstance(tree, str):
            print(tree, ":", c if c else "0")
        else:
            code(tree[0], c + "0")
            code(tree[1], c + "1")

    code(h[0][2])

    return h[0][2]


# Input
n = int(input("Enter number of characters: "))

chars = input("Enter characters: ").split()
freq = list(map(int, input("Enter frequencies: ").split()))

# Huffman Encoding
tree = huffman(chars, freq)

print("Huffman Tree:", tree)
print("Time Complexity: O(n log n)")
print("Space Complexity: O(n)")
