library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity sync_ram is
    generic (
        G_AWIDTH : integer;
        G_DWIDTH : integer
    );
    port (
        clk   : in std_logic;

        wr_addr : in std_logic_vector(G_AWIDTH-1 downto 0);
        wr_data : in std_logic_vector(G_DWIDTH-1 downto 0);
        wr_en   : in std_logic;

        rd_addr : in std_logic_vector(G_AWIDTH-1 downto 0);
        rd_data : out std_logic_vector(G_DWIDTH-1 downto 0);
        rd_en   : in std_logic
    );
end entity;

architecture rtl of sync_ram is
    type ram_t is array(0 to 2**G_AWIDTH-1) of std_logic_vector(G_DWIDTH-1 downto 0);
    signal ram : ram_t := (others => (others => '0'));
begin

    process(clk) is
    begin
        if rising_edge(clk) then
            if (wr_en = '1') then
                ram(to_integer(unsigned(wr_addr))) <= wr_data;
            end if;
        end if;
    end process;

    process(clk) is
    begin
        if rising_edge(clk) then
            if (rd_en = '1') then
                rd_data <= ram(to_integer(unsigned(rd_addr)));
            end if;
        end if;
    end process;

end architecture;