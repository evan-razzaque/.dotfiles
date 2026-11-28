" Redirect the output of a Vim or external command into a scratch buffer
function! Redir(cmd) abort
    let output = execute(a:cmd)
    tabnew
    setlocal nobuflisted buftype=nofile bufhidden=wipe noswapfile
    call setline(1, split(output, "\n"))
endfunction
command! -nargs=1 -complete=command Redir silent call Redir(<f-args>)

" Close buffer without closing window
command Bw :bp | sp | bn | bd

command -nargs=0 Ft :filetype detect | silent! CocRestart

" Enable and disable coc-pairs
function! g:ToggleCocPairs()
	let l:extension_name = "coc-pairs"

	let s:coc_pairs_enabled = ! s:coc_pairs_enabled

	if ! s:coc_pairs_enabled
		let b:coc_pairs_disabled = g:coc_enabled_characters
		call coc#config("pairs.enableCharacters", [])
	else
		unlet! b:coc_pairs_disabled
	endif

	echo printf("%s %s", l:extension_name,
				\(s:coc_pairs_enabled ? "enabled" : "disabled"))
endfunction

let s:coc_pairs_enabled = 1
command ToggleCocPairs call g:ToggleCocPairs()
command TP :ToggleCocPairs
