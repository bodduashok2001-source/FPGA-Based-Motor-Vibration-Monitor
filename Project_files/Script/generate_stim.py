import numpy as np

N = 1024
data = []

for i in range(N):
    if i < 341:
        amp = 0x0800
    elif i < 682:
        amp = 0x2000
    else:
        amp = 0x5000 + (0x1FFF if (i % 50 < 10) else 0)

    val = int(amp * np.sin(2*np.pi*i/50))
    data.append(val & 0xFFFF)

# COE (for submission)
with open("stim.coe", "w") as f:
    f.write("memory_initialization_radix=16;\n")
    f.write("memory_initialization_vector=\n")
    for i, v in enumerate(data):
        f.write(f"{v:04X}" + ("," if i < N-1 else ";"))

# MEM (for simulation)
with open("stim.mem", "w") as f:
    for v in data:
        f.write(f"{v:04X}\n")