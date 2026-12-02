# gitstats: show a quick summary of the current git repository

gitstats() {
    if ! command -v git >/dev/null 2>&1; then
        echo "gitstats: git is not installed here!" >&2
        return 1
    fi
    if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        echo "cmdify gitstats: not inside a git repository" >&2
        return 1
    fi
    
    local root branch upstream ahead=0 behind=0
    local staged modified untracked commits last remote
    
    
    root="$(git rev-parse --show-toplevel)"
    branch="$(git symbolic-ref --short -q HEAD || git rev-parse --short HEAD)"
    
    staged="$(git diff --cached --name-only | wc -l)"
    modified="$(git diff --name-only | wc -l)"
    untracked="$(git ls-files --others --exclude-standard | wc -l)"
    
    if git rev-parse --verify -q HEAD >/dev/null 2>&1; then
        commits="$(git rev-list --count HEAD)"
        last="$(git log -1 --format='%h %s (%cr)')"
    else
        commits=0
        last="no commits yet"
    fi
    
    
    upstream="$(git rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>/dev/null)"
    if [ -n "$upstream" ]; then
        read -r ahead behind < <(git rev-list --left-right --count "HEAD...$upstream" 2>/dev/null)
    fi
    remote="$(git remote get-url origin 2>/dev/null)"
    
    echo "repository: $(basename -- "$root")"
    echo "branch:     $branch"
    if [ -n "$upstream" ]; then
        echo "upstream:   $upstream (ahead $ahead | behind $behind)"
    else
        echo "upstream:   none"
    fi
    echo "changes:    $staged staged | $modified modified | $untracked untracked"
    echo "commits:    $commits"
    echo "last:       $last"
    echo "remote:     ${remote:-none}"
}