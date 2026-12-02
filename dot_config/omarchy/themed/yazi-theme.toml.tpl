[mgr]
cwd = { fg = "{{ mix cyan background 40% }}" }
find_keyword = { fg = "{{ mix yellow background 40% }}", bold = true }
find_position = { fg = "{{ mix magenta background 40% }}", bold = true }
marker_copied = { fg = "{{ mix green background 40% }}", bg = "{{ mix green background 40% }}" }
marker_cut = { fg = "{{ mix red background 40% }}", bg = "{{ mix red background 40% }}" }
marker_marked = { fg = "{{ mix cyan background 40% }}", bg = "{{ mix cyan background 40% }}" }
marker_selected = { fg = "{{ mix yellow background 40% }}", bg = "{{ mix yellow background 40% }}" }
count_copied = { fg = "{{ background }}", bg = "{{ mix green background 40% }}" }
count_cut = { fg = "{{ background }}", bg = "{{ mix red background 40% }}" }
count_selected = { fg = "{{ background }}", bg = "{{ mix yellow background 40% }}" }
border_style = { fg = "{{ muted }}" }

[indicator]
parent = { fg = "{{ bright_foreground }}", bg = "{{ selection }}" }
current = { fg = "{{ background }}", bg = "{{ mix accent background 40% }}" }
preview = { underline = true }

[tabs]
active = { fg = "{{ background }}", bg = "{{ mix accent background 40% }}", bold = true }
inactive = { fg = "{{ foreground }}", bg = "{{ selection }}" }

[mode]
normal_main = { fg = "{{ background }}", bg = "{{ mix accent background 40% }}", bold = true }
normal_alt = { fg = "{{ mix accent background 40% }}", bg = "{{ selection }}" }
select_main = { fg = "{{ background }}", bg = "{{ mix green background 40% }}", bold = true }
select_alt = { fg = "{{ mix green background 40% }}", bg = "{{ selection }}" }
unset_main = { fg = "{{ background }}", bg = "{{ mix red background 40% }}", bold = true }
unset_alt = { fg = "{{ mix red background 40% }}", bg = "{{ selection }}" }

[status]
overall = { fg = "{{ foreground }}", bg = "{{ dark_background }}" }
sep_left = { open = "", close = "" }
sep_right = { open = "", close = "" }
progress_label = { fg = "{{ bright_foreground }}", bold = true }
progress_normal = { fg = "{{ mix accent background 40% }}", bg = "{{ selection }}" }
progress_error = { fg = "{{ mix red background 40% }}", bg = "{{ selection }}" }
perm_type = { fg = "{{ mix blue background 40% }}" }
perm_read = { fg = "{{ mix yellow background 40% }}" }
perm_write = { fg = "{{ mix red background 40% }}" }
perm_exec = { fg = "{{ mix green background 40% }}" }
perm_sep = { fg = "{{ muted }}" }

[filetype]
rules = [
  { mime = "**/image/*", fg = "{{ mix magenta background 40% }}" },
  { mime = "**/{audio,video}/*", fg = "{{ mix yellow background 40% }}" },
  { mime = "**/application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}", fg = "{{ mix red background 40% }}" },
  { mime = "**/application/{pdf,doc,rtf}", fg = "{{ mix cyan background 40% }}" },
  { url = "*", is = "orphan", bg = "{{ mix red background 40% }}" },
  { url = "*", is = "exec", fg = "{{ mix green background 40% }}" },
  { url = "*/", fg = "{{ mix accent background 40% }}" },
]
