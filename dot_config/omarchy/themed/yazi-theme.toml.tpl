[mgr]
cwd = { fg = "{{ cyan }}" }
find_keyword = { fg = "{{ yellow }}", bold = true }
find_position = { fg = "{{ magenta }}", bold = true }
marker_copied = { fg = "{{ green }}", bg = "{{ green }}" }
marker_cut = { fg = "{{ red }}", bg = "{{ red }}" }
marker_marked = { fg = "{{ cyan }}", bg = "{{ cyan }}" }
marker_selected = { fg = "{{ yellow }}", bg = "{{ yellow }}" }
count_copied = { fg = "{{ background }}", bg = "{{ green }}" }
count_cut = { fg = "{{ background }}", bg = "{{ red }}" }
count_selected = { fg = "{{ background }}", bg = "{{ yellow }}" }
border_style = { fg = "{{ muted }}" }

[indicator]
parent = { fg = "{{ bright_foreground }}", bg = "{{ selection }}" }
current = { fg = "{{ background }}", bg = "{{ accent }}" }
preview = { underline = true }

[tabs]
active = { fg = "{{ background }}", bg = "{{ accent }}", bold = true }
inactive = { fg = "{{ foreground }}", bg = "{{ selection }}" }

[mode]
normal_main = { fg = "{{ background }}", bg = "{{ accent }}", bold = true }
normal_alt = { fg = "{{ accent }}", bg = "{{ selection }}" }
select_main = { fg = "{{ background }}", bg = "{{ green }}", bold = true }
select_alt = { fg = "{{ green }}", bg = "{{ selection }}" }
unset_main = { fg = "{{ background }}", bg = "{{ red }}", bold = true }
unset_alt = { fg = "{{ red }}", bg = "{{ selection }}" }

[status]
overall = { fg = "{{ foreground }}", bg = "{{ dark_background }}" }
sep_left = { open = "", close = "" }
sep_right = { open = "", close = "" }
progress_label = { fg = "{{ bright_foreground }}", bold = true }
progress_normal = { fg = "{{ accent }}", bg = "{{ selection }}" }
progress_error = { fg = "{{ red }}", bg = "{{ selection }}" }
perm_type = { fg = "{{ blue }}" }
perm_read = { fg = "{{ yellow }}" }
perm_write = { fg = "{{ red }}" }
perm_exec = { fg = "{{ green }}" }
perm_sep = { fg = "{{ muted }}" }

[filetype]
rules = [
  { mime = "**/image/*", fg = "{{ magenta }}" },
  { mime = "**/{audio,video}/*", fg = "{{ yellow }}" },
  { mime = "**/application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}", fg = "{{ red }}" },
  { mime = "**/application/{pdf,doc,rtf}", fg = "{{ cyan }}" },
  { url = "*", is = "orphan", bg = "{{ red }}" },
  { url = "*", is = "exec", fg = "{{ green }}" },
  { url = "*/", fg = "{{ accent }}" },
]
