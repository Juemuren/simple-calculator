# 简易计算器

一个使用 flex + bison 构建的支持**四则运算**和**变量赋值**的计算器

## 编译

编译前请确保已安装 `gcc`、`flex`、`bison`

- Windows 上我使用 MSYS/MinGW 编译
- Linux 上我使用 GCC 编译

```sh
make calc
```

## 使用

### 交互模式

编译后运行 `make run` 或 `./calc` 启动交互模式

可以输入 `.help` 查看帮助信息

### 批处理模式

编译后运行 `make test` 可以查看测试案例，具体的用法为

```sh
./calc batch.txt
```

批处理文件的最后一行应为空行或 `.exit`，否则最后一个表达式无法正确计算

- 如果在 Windows 上用 MinGW 编译的话，批处理文件的行尾序列应为 CRLF，否则会报错
- 如果在 Linux 上用 GCC 编译的话，批处理文件的行尾序列应为 LF，否则会报错
