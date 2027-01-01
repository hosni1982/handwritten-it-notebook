"""Ask for 10 MB of memory again and again."""
blocks = []
while True:
    blocks.append(bytearray(10_000_000))
    print(len(blocks) * 10, "MB", flush=True)
