-- Lua 文件 I/O 演示

-- 写入文件
local file = io.open("output.txt", "w")
if file then
    file:write("Hello from Lua!\n")
    file:write("Line 2\n")
    file:write("Line 3\n")
    file:close()
    print("File written successfully!")
else
    print("Failed to open file for writing")
    os.exit(1)
end

-- 读取整个文件
print("\n--- Read whole file ---")
file = io.open("output.txt", "r")
if file then
    local content = file:read("*all")
    print(content)
    file:close()
end

-- 逐行读取
print("--- Read line by line ---")
file = io.open("output.txt", "r")
if file then
    for line in file:lines() do
        print("Line: " .. line)
    end
    file:close()
end

-- 使用 io.lines 迭代器
print("\n--- Using io.lines ---")
for line in io.lines("output.txt") do
    print("> " .. line)
end

-- 追加模式
file = io.open("output.txt", "a")
if file then
    file:write("Appended line\n")
    file:close()
    print("\nFile appended!")
end

-- 读取追加后的内容
print("\n--- After append ---")
file = io.open("output.txt", "r")
if file then
    for line in file:lines() do
        print(line)
    end
    file:close()
end

-- 清理
os.remove("output.txt")
print("\nTemp file cleaned up!")
