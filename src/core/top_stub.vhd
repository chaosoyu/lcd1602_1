library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Minimal synthesize-able top-level to keep the project buildable.
entity top_stub is
  port (
    clk   : in  std_logic := '0';
    rst_n : in  std_logic := '1';
    led   : out std_logic
  );
end entity;

architecture rtl of top_stub is
  signal cnt : unsigned(23 downto 0) := (others => '0');
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if rst_n = '0' then
        cnt <= (others => '0');
      else
        cnt <= cnt + 1;
      end if;
    end if;
  end process;

  led <= std_logic(cnt(cnt'high));
end architecture;
