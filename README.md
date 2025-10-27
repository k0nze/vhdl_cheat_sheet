# VHDL Cheetsheet

## Module boilerplate code

```vhdl

```

## Testbench boilerplate code

```vhdl

```

## NVC

### Elaboration and Simulation

```bash
nvc -a VHD_FILES ... VHD_TB_FILE
nvc -e TB_ENTITY_NAME
nvc -r TB_ENTITY_NAME --wave=VCD_FILE
```

## vhdl_ls

### vhdl_ls.toml

[https://github.com/VHDL-LS/rust_hdl?tab=readme-ov-file#configuration](https://github.com/VHDL-LS/rust_hdl?tab=readme-ov-file#configuration)

```
standard = "2008"

[libraries]
lib1.files = [
    'file.vhd'
]

```

## neovim

### VSCode Snippet Language

[https://code.visualstudio.com/docs/editing/userdefinedsnippets](https://code.visualstudio.com/docs/editing/userdefinedsnippets)
