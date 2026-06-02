# fish completion for dnf5
# 将补全委托给 dnf5 的内建补全命令 --complete（与 bash 补全同样的机制）
# bash 补全见 /usr/share/bash-completion/completions/dnf5

function __fish_dnf5_complete
    set -l cmd (commandline -opc)
    set -l cword (count $cmd)
    set -l cur (commandline -ct)

    if test -n "$cur"
        dnf5 --complete=$cword $cmd $cur 2>/dev/null
    else
        dnf5 --complete=$cword $cmd "" 2>/dev/null
    end | string replace -r '^(\S+)\s+\S+\s+\((.+)\)$' '$1\t$2' \
      | string replace -r '^(\S+)\s+\((.+)\)$' '$1\t$2' \
      | string replace -r '^(\S+)$' '$1'
end

complete -c dnf5 -f -k -a "(__fish_dnf5_complete)"
# dnf 是 dnf5 的符号链接时也同样补全
complete -c dnf -f -k -a "(__fish_dnf5_complete)"
