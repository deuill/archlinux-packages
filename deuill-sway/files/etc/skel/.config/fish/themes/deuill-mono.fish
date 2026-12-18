function git_is_repo -d "Check if directory is a repository"
    test -d .git
    or begin
        set -l info (command git rev-parse --git-dir --is-bare-repository 2>/dev/null)
        and test $info[2] = false
    end
end

function git_is_worktree -d "Check if directory is inside the worktree of a repository"
    git_is_repo
    and test (command git rev-parse --is-inside-git-dir) = false
end

function git_ahead -a ahead behind diverged none
    not git_is_repo; and return

    set -l commit_count (command git rev-list --count --left-right "@{upstream}...HEAD" 2> /dev/null)

    switch "$commit_count"
        case ""
            # no upstream
        case "0"\t"0"
            test -n "$none"; and printf "$none"; or printf ""
        case "*"\t"0"
            test -n "$behind"; and printf "$behind"; or printf -
        case "0"\t"*"
            test -n "$ahead"; and printf "$ahead"; or printf "+"
        case "*"
            test -n "$diverged"; and printf "$diverged"; or printf "±"
    end
end

function git_is_stashed -d "Check if repo has stashed contents"
    git_is_repo; and begin
        command git rev-parse --verify --quiet refs/stash >/dev/null
    end
end

function git_is_touched -d "Check if repo has any changes"
    git_is_worktree; and begin
        # The first checks for staged changes, the second for unstaged ones.
        # We put them in this order because checking staged changes is *fast*.
        not command git diff-index --cached --quiet HEAD -- >/dev/null 2>&1
        or not command git diff --no-ext-diff --quiet --exit-code >/dev/null 2>&1
    end
end

function git_branch_name -d "Get current branch name"
    git_is_repo; and begin
        command git symbolic-ref --short HEAD 2>/dev/null
        or command git show-ref --head -s --abbrev | head -n1 2>/dev/null
    end
end

function fish_mode_prompt
    return
end

function fish_prompt
    set -l last_command_status $status
    set -l cwd (prompt_pwd)

    set -l symbol_ahead "↑"
    set -l symbol_behind "↓"
    set -l symbol_diverged "⥄"
    set -l symbol_dirty "∿"
    set -l symbol_stash "≡"
    set -l symbol_none "◦"

    set -l color_directory (set_color e0dcd7 --background 2c2b23)
    set -l color_repository (set_color 2c2b23 --background c4c0bb)
    set -l color_error (set_color e0dcd7 --background ab4642)
    set -l color_reset (set_color normal)

    if test $last_command_status -eq 0
        printf "%s %s %s" $color_directory $cwd $color_reset
    else
        printf "%s %s %s" $color_error $cwd $color_reset
    end

    if git_is_repo
        set -l list
        if git_is_stashed
            set list $list $symbol_stash
        end
        if git_is_touched
            set list $list $symbol_dirty
        end

        printf "%s %s %s" $color_repository (git_branch_name) $color_reset

        if test -z "$list"
            set list (git_ahead $symbol_ahead $symbol_behind $symbol_diverged $symbol_none)
        end

        if test -n "$list"
            printf "%s%s %s" $color_repository $list $color_reset
        end
    end

    printf " "
end

function fish_right_prompt
    set -l color_date (set_color 4e4b47)
    set -l color_reset (set_color normal)
    printf "%s%s%s" $color_date (date "+%H:%M:%S") $color_reset
end
