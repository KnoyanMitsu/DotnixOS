function push --description 'Stage all changes, commit, then push'
     if test (count $argv) -ne 1; echo "Penggunaan: push \"pesan commit\"" >&2; return 2; end; git add .; or return; git commit -m "$argv[1]"; or return; git push; or return; 
end
