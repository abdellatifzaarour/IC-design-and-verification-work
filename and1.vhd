library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entity declaration
entity AND_GATE is
    Port (
        A : in  STD_LOGIC;  -- First input
        B : in  STD_LOGIC;  -- Second input
        Y : out STD_LOGIC   -- Output
    );
end AND_GATE;

-- Architecture definition
architecture Behavioral of AND_GATE is
begin
    -- Concurrent signal assignment
    Y <= A AND B;
end Behavioral;

