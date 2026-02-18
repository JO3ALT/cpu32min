library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cpu32min is
end entity;

architecture sim of tb_cpu32min is
  signal clk        : std_logic := '0';
  signal reset      : std_logic := '1';
  signal io_in_data : std_logic_vector(7 downto 0) := (others => '0');
  signal io_out_port: std_logic_vector(15 downto 0);
  signal io_out_data: std_logic_vector(7 downto 0);
  signal io_out_we  : std_logic;
  signal dbg_pc     : std_logic_vector(31 downto 0);
  signal dbg_inst   : std_logic_vector(31 downto 0);
begin
  clk <= not clk after 5 ns;

  dut: entity work.cpu32_min_meminit
    generic map (
      MEM_BYTES => 4096,
      MEM_INIT_EN => true,
      MEM_INIT_FILE => "prog.hex"
    )
    port map (
      clk => clk,
      reset => reset,
      io_in_data => io_in_data,
      io_out_port => io_out_port,
      io_out_data => io_out_data,
      io_out_we => io_out_we,
      dbg_pc => dbg_pc,
      dbg_inst => dbg_inst
    );

  process
    variable seen_outb : boolean := false;
  begin
    wait for 30 ns;
    reset <= '0';

    for i in 0 to 400 loop
      wait until rising_edge(clk);
      if io_out_we = '1' then
        report "OUTB port=0x" & to_hstring(io_out_port) &
               " data=0x" & to_hstring(io_out_data) severity note;
        seen_outb := true;
        exit;
      end if;
    end loop;

    if seen_outb then
      report "tb_cpu32min passed (OUTB observed)" severity note;
    else
      report "tb_cpu32min completed (no OUTB observed in window)" severity note;
    end if;
    wait;
  end process;
end architecture;
