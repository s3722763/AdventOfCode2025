library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use std.textio.all;
use ieee.std_logic_textio.all;

use work.day1_pkg.all;

entity day1_tb is
generic (
    G_PROBLEM_FILE : string;

    G_AWIDTH : integer := 16;
    G_DWIDTH : integer := 17
);
end entity day1_tb;

architecture rtl of day1_tb is
    signal start : std_logic := '0';
    signal done : std_logic := '0';

    type input_rom_t is array(0 to 2**G_AWIDTH-1) of std_logic_vector(G_DWIDTH-1 downto 0);
    signal input_rom : input_rom_t := (others => (others => '0'));
    signal input_rom_size : natural;

    signal clk : std_logic := '1';
    signal rst : std_logic := '1';

    signal input_addr : natural;
    signal input_addr_vld : std_logic;
    signal input_data : day1_entry_t;
    signal input_data_vld : std_logic;
    signal day1_done : std_logic;

    signal part1_answer : signed(15 downto 0);
    signal part2_answer : signed(15 downto 0);

    procedure load_rom (
        rom : out input_rom_t;
        num_enteries : out natural
    ) is
        file day1_test_file : text;
        variable current_line : line;
        variable left_number : integer;
        variable right_number : integer;
        variable idx : integer;

        variable current_entry : day1_entry_t;
    begin
        file_open(day1_test_file, G_PROBLEM_FILE, read_mode);
        
        idx := 0;
        while not endfile(day1_test_file) loop
            readline(day1_test_file, current_line);

            current_entry.lr := Left when current_line(1) = 'L' else Right;
            current_entry.amount := to_signed(integer'value(current_line(2 to current_line'high)),16);

            rom(idx) := day1_entry_to_slv(current_entry);

            idx := idx + 1;
        end loop;
        
        num_enteries := idx;
    end procedure;
begin
    process is
    begin
        while True loop
            wait for 5 ns;
            clk <= not clk after 5 ns;
        end loop;        
    end process;

    day1_i : entity work.day1
    port map (
        clk => clk,
        rst => rst,

        input_addr => input_addr,
        input_addr_vld => input_addr_vld,

        input_data => input_data,
        input_data_vld => input_data_vld,
        input_rom_size => input_rom_size,

        done => day1_done,
        part1_answer => part1_answer,
        part2_answer => part2_answer
    );

    -- Problem ROM
    process(clk) is
    begin
        if rising_edge(clk) then
            input_data_vld <= input_addr_vld;

            if (input_addr_vld = '1') then
                input_data <= slv_to_day1_entry(input_rom(input_addr));
            end if;
        end if;
    end process;

    process is
        variable read_rom : input_rom_t;
        variable num_enteries : natural;
    begin
        rst <= '1';
        
        load_rom(read_rom, num_enteries);
        input_rom <= read_rom;
        input_rom_size <= num_enteries;

        for i in 1 to 5 loop
            wait until rising_edge(clk);
        end loop;

        rst <= '0';
        wait until day1_done = '1';
        assert False report "Done" severity Note;
        done <= '1';
        wait;
    end process;

    -- Need to read data in




end architecture;