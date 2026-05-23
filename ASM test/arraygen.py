file=open("machine_code.hex","r")
lines = file.readlines()
file.close()
file = open("hex_array.txt","w")
file.write("{")
for i in range(len(lines)):
    file.write("0x"+lines[i].strip())
    if i != len(lines)-1:
        file.write(", ")

file.write("}")
file.close()
