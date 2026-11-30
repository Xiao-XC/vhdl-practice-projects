library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.NUMERIC_STD.all;

entity InstMem is
    Port ( addr : in  STD_LOGIC_VECTOR (31 downto 0);
           inst_out : out  STD_LOGIC_VECTOR (31 downto 0));
end InstMem;

architecture Behavioral of InstMem is

type Instruction_Memory is array (0 to 255) of std_logic_vector (7 downto 0);
    signal RAM: Instruction_Memory:=(
            x"00",x"00",x"40",x"20",-- 0X00         add  $t0, $zero, $zero 
            x"00",x"00",x"48",x"20",-- 0X04         add  $t1, $zero, $zero
            x"20",x"0a",x"00",x"02",-- 0X08         addi $t2, $zero, 2
            x"20",x"0b",x"00",x"14",-- 0X0C         addi $t3, $zero, 20 
            x"8d",x"04",x"00",x"00",-- 0X10  L1:    lw   $a0, 0($t0)  
            x"8d",x"05",x"00",x"04",-- 0X14         lw   $a1, 4($t0) 
            x"0c",x"00",x"00",x"0d",-- 0X18         jal  MULT
            x"ad",x"62",x"00",x"00",-- 0X1C         sw   $v0, 0($t3) 
            x"21",x"08",x"00",x"08",-- 0X20         addi $t0, $t0, 8
            x"21",x"6b",x"00",x"04",-- 0X24         addi $t3, $t3, 4
            x"21",x"29",x"00",x"01",-- 0X28         addi $t1, $t1, 1 
            x"15",x"2a",x"ff",x"f8",-- 0X2C         bne  $t1, $t2, L1 
            x"08",x"00",x"00",x"13",-- 0X30         j    DONE 
            x"00",x"00",x"80",x"20",-- 0X34  MULT:  add  $s0, $zero, $zero 
            x"00",x"42",x"10",x"22",-- 0X38         sub  $v0, $v0, $v0
            x"00",x"44",x"10",x"20",-- 0X3C  L2:	add  $v0, $v0, $a0        
            x"22",x"10",x"00",x"01",-- 0X40         addi $s0, $s0, 1
            x"16",x"05",x"ff",x"fd",-- 0X44         bne  $s0, $a1, L2 
            x"03",x"e0",x"00",x"08",-- 0X48         jr   $ra
            x"00",x"00",x"00",x"00",-- 0x4C         DONE:   nop     
            x"00",x"00",x"00",x"00",-- 0x50: (empty location)
            x"00",x"00",x"00",x"00",-- 0x54: (empty location)
            x"00",x"00",x"00",x"00",-- 0x58: (empty location)
            x"00",x"00",x"00",x"00",-- 0x5C: (empty location)
            x"00",x"00",x"00",x"00",-- 0x60: (empty location)
            x"00",x"00",x"00",x"00",-- 0x64: (empty location)
            x"00",x"00",x"00",x"00",-- 0x68: (empty location)
            x"00",x"00",x"00",x"00",-- 0x6C: (empty location)
            x"00",x"00",x"00",x"00",-- 0x70: (empty location)
            x"00",x"00",x"00",x"00",-- 0x74: (empty location)
            x"00",x"00",x"00",x"00",-- 0x78: (empty location)
            x"00",x"00",x"00",x"00",-- 0x7C: (empty location)
            x"00",x"00",x"00",x"00",-- 0x80: (empty location)
            x"00",x"00",x"00",x"00",-- 0x84: (empty location)
            x"00",x"00",x"00",x"00",-- 0x88: (empty location)
            x"00",x"00",x"00",x"00",-- 0x8C: (empty location)
            x"00",x"00",x"00",x"00",-- 0x90: (empty location)
            x"00",x"00",x"00",x"00",-- 0x94: (empty location)
            x"00",x"00",x"00",x"00",-- 0x98: (empty location)
            x"00",x"00",x"00",x"00",-- 0x9C: (empty location)
            x"00",x"00",x"00",x"00",-- 0xA0: (empty location)
            x"00",x"00",x"00",x"00",-- 0xA4: (empty location)
            x"00",x"00",x"00",x"00",-- 0xA8: (empty location)
            x"00",x"00",x"00",x"00",-- 0xAC: (empty location)
            x"00",x"00",x"00",x"00",-- 0xB0: (empty location)
            x"00",x"00",x"00",x"00",-- 0xB4: (empty location)
            x"00",x"00",x"00",x"00",-- 0xB8: (empty location)
            x"00",x"00",x"00",x"00",-- 0xBC: (empty location)
            x"00",x"00",x"00",x"00",-- 0xC0: (empty location)
            x"00",x"00",x"00",x"00",-- 0xC4: (empty location)
            x"00",x"00",x"00",x"00",-- 0xC8: (empty location)
            x"00",x"00",x"00",x"00",-- 0xCC: (empty location)
            x"00",x"00",x"00",x"00",-- 0xD0: (empty location)
            x"00",x"00",x"00",x"00",-- 0xD4: (empty location)
            x"00",x"00",x"00",x"00",-- 0xD8: (empty location)
            x"00",x"00",x"00",x"00",-- 0xDC: (empty location)
            x"00",x"00",x"00",x"00",-- 0xE0: (empty location)
            x"00",x"00",x"00",x"00",-- 0xE4: (empty location)
            x"00",x"00",x"00",x"00",-- 0xE8: (empty location)
            x"00",x"00",x"00",x"00",-- 0xEC: (empty location)
            x"00",x"00",x"00",x"00",-- 0xF0: (empty location)
            x"00",x"00",x"00",x"00",-- 0xF4: (empty location)
            x"00",x"00",x"00",x"00",-- 0xF8: (empty location)
            x"00",x"00",x"00",x"00" -- 0xFF: (empty location)
            );

begin
    
    inst_out(31 downto 24)  <= RAM(to_integer(unsigned(addr)));
    inst_out(23 downto 16)  <= RAM(to_integer(unsigned(addr)+1));
    inst_out(15 downto 8)   <= RAM(to_integer(unsigned(addr)+2));
    inst_out(7 downto 0)    <= RAM(to_integer(unsigned(addr)+3));

end Behavioral;
