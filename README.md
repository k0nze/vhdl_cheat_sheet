# VHDL Cheetsheet

## Module Boilerplate Code

```vhdl
library ieee;
use ieee.std_logic_1164.all;

entity NAME is
    generic (
       DATA_WIDTH : integer := 4
    );
    port (
    );
end entity;

architecture behavior of NAME is
begin

end;
```

## Testbench Boilerplate Code

```vhdl
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use std.env;

entity NAME_tb is
end entity NAME_tb;

architecture behavior of NAME_tb is

    -- constants

    -- module declaration

    -- test bench signals

    -- test bench implementation

begin
end architecture;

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
