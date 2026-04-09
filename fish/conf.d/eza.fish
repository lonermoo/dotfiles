if type -q eza
    function ls
        eza --icons --git --group-directories-first $argv
    end

    function ll
        eza --long --group --git --icons --group-directories-first --time-style="+[%Y.%m.%d %H:%M]" --header $argv
    end

    function la
        eza --all --long --group --git --icons --sort=modified --group-directories-first --time-style="+[%Y.%m.%d %H:%M]" --header $argv
    end

    function lt
        eza --tree --level=2 --icons --git $argv
    end

    function l.
        eza --long --list-dirs .* --git --icons --time-style="+[%Y.%m.%d %H:%M]"
    end

else

    function ls
        command ls -v --color=auto $argv
    end

    function ll
        command ls -l --color=auto $argv
    end

    function la
        command ls -lA --color=auto $argv
    end

    function lt
        command ls -R
    end

    function l.
        command ls -ld .* --color=auto
    end

end
