library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library std;
use std.env.all;

entity tb_all_ops is
  generic (
    G_MEM_FILE  : string := "prog_allops.hex";
    G_PASS_PORT : std_logic_vector(15 downto 0) := x"00AA";
    G_PASS_DATA : std_logic_vector(7 downto 0) := x"55";
    G_FAIL_PORT : std_logic_vector(15 downto 0) := x"00FE";
    G_FAIL_DATA : std_logic_vector(7 downto 0) := x"EE"
  );
end entity;

architecture sim of tb_all_ops is
  signal clk         : std_logic := '0';
  signal reset       : std_logic := '1';
  signal io_in_data  : std_logic_vector(7 downto 0) := x"A5";
  signal io_out_port : std_logic_vector(15 downto 0);
  signal io_out_data : std_logic_vector(7 downto 0);
  signal io_out_we   : std_logic;
  signal dbg_pc      : std_logic_vector(31 downto 0);
  signal dbg_inst    : std_logic_vector(31 downto 0);
begin
  clk <= not clk after 5 ns;

  dut: entity work.cpu32_min_meminit
    generic map (
      MEM_BYTES => 16384,
      MEM_INIT_EN => true,
      MEM_INIT_FILE => G_MEM_FILE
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
  begin
    wait for 40 ns;
    reset <= '0';

    while now < 500 us loop
      wait until rising_edge(clk);
      if unsigned(dbg_pc) > 16380 then
        assert false
          report "FAIL: PC out of expected range, pc=0x" & to_hstring(dbg_pc) &
                 " inst=0x" & to_hstring(dbg_inst)
          severity failure;
      end if;
      if io_out_we = '1' then
        if (io_out_port = G_PASS_PORT) and (io_out_data = G_PASS_DATA) then
          report "PASS: all opcode checks completed" severity note;
          finish;
        elsif (io_out_port = G_FAIL_PORT) and (io_out_data = G_FAIL_DATA) then
          assert false report "FAIL: opcode self-check reported failure" severity failure;
        elsif io_out_port = x"00F0" then
          report "INFO: OUTB port=0x" & to_hstring(io_out_port) &
                 " data=0x" & to_hstring(io_out_data)
            severity note;
        else
          assert false
            report "FAIL: unexpected OUTB port=0x" & to_hstring(io_out_port) &
                   " data=0x" & to_hstring(io_out_data)
            severity failure;
        end if;
      end if;
    end loop;

    assert false report "FAIL: timeout waiting for PASS/FAIL OUTB" severity failure;
  end process;
end architecture;
