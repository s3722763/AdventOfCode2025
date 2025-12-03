library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.day1_pkg.all;

entity day1 is
    port (
        clk   : in std_logic;
        rst : in std_logic;
        
        input_addr : out natural;
        input_addr_vld : buffer std_logic;

        input_data : in day1_entry_t;
        input_data_vld : in std_logic;
        input_rom_size : in natural;

        done : out std_logic;
        answer : out signed(15 downto 0)
    );
end entity day1;

architecture rtl of day1 is
    signal current_val : signed(15 downto 0);
    signal updated_val : signed(15 downto 0);

    signal pre_done : std_logic;
begin

    updated_val <= (current_val - input_data.amount) mod 100 when input_data.lr = Left else
                   (current_val + input_data.amount) mod 100;

    process(clk) is
    begin
        if rising_edge(clk) then
            if rst = '1' then
                current_val <= to_signed(50, current_val'length);
                done <= '0';
                answer <= (others => '0');
            elsif input_data_vld = '1' then
                current_val <= updated_val;

                if (updated_val = 0) then
                    answer <= answer + 1;
                end if;
            end if;

            done <= pre_done;
        end if;
    end process;

    process(clk) is
    begin
        if rising_edge(clk) then
            if rst = '1' then
                input_addr <= 0;
                pre_done <= '0';
                input_addr_vld <= '0';
            else
                if (input_addr_vld = '1' and rst = '0') then
                    input_addr <= input_addr + 1;
                end if;

                if input_addr /= input_rom_size-1 then
                    input_addr_vld <= '1';
                else
                    input_addr_vld <= '0';
                    pre_done <= '1';
                end if;
            end if;
        end if;
    end process;

end architecture;