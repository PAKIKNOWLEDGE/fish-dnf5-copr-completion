# fish-dnf5-copr-completion

为 `dnf5 copr` 命令提供 fish shell 补全。

## 安装

先进入项目目录：

```fish
cd ~/文档/GithubRepo/fish-dnf5-copr-completion
```

### 复制到 fish 补全目录（推荐）

```fish
mkdir -p ~/.config/fish/completions
cp completions/dnf5.fish ~/.config/fish/completions/dnf5.fish
cp completions/dnf5.fish ~/.config/fish/completions/dnf.fish
```

> 两个名字都要拷——`dnf5.fish` 让 `dnf5 <TAB>` 生效，`dnf.fish` 让 `dnf <TAB>` 生效。

### 重新加载

新开一个终端，或运行：

```fish
exec fish
```

### 临时测试

不想复制的话，当前会话 source 一下：

```fish
source completions/dnf5.fish
```

## 原理

bash 补全调用的是 `dnf5 --complete=<cword>` 这个内建机制——fish 补全也一样。

补全函数 `__fish_dnf5_complete` 把当前命令行的参数传给 `dnf5 --complete=N`，再把输出转成 fish 认识的 `cmd\t描述` 格式。

所以补全内容由 dnf5 自己提供，新子命令或新 flag 不需要改补全文件。

## 验证

```fish
dnf5 copr <TAB>       # 列出 copr 子命令
dnf5 copr e<TAB>      # 前缀过滤 → enable
dnf5 copr --<TAB>     # 列出 flag
```
