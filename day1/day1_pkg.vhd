library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package day1_pkg is
    type day1_rotate_dir is (Left, Right);

    type day1_entry_t is record 
        lr : day1_rotate_dir;
        amount : signed(15 downto 0);
    end record day1_entry_t;

    function day1_entry_to_slv(entry : in day1_entry_t) return std_logic_vector;
    function slv_to_day1_entry(slv : in std_logic_vector(16 downto 0)) return day1_entry_t;
end package;

package body day1_pkg is

    function day1_entry_to_slv(entry : in day1_entry_t) return std_logic_vector is
        variable result : std_logic_vector(16 downto 0);
    begin
        result(16) := '1' when entry.lr = Left else '0';
        result(15 downto 0) := std_logic_vector(entry.amount);

        return result;
    end function;
    

    function slv_to_day1_entry(slv : in std_logic_vector(16 downto 0)) return day1_entry_t is
        variable result : day1_entry_t;
    begin
        result.lr := Left when slv(16) = '1' else Right;
        result.amount := signed(slv(15 downto 0));

        return result;
    end function;
    
end package body;