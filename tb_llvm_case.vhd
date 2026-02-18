library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library std;
use std.env.all;

entity tb_llvm_case is
  generic (
    G_MEM_FILE   : string := "prog_case.hex";
    G_RESULT_PORT: std_logic_vector(15 downto 0) := x"00A0";
    G_EXPECT     : std_logic_vector(7 downto 0) := x"00"
  );
end entity;

architecture sim of tb_llvm_case is
  signal clk         : std_logic := '0';
  signal reset       : std_logic := '1';
  signal io_in_data  : std_logic_vector(7 downto 0) := (others => '0');
  signal io_out_port : std_logic_vector(15 downto 0);
  signal io_out_data : std_logic_vector(7 downto 0);
  signal io_out_we   : std_logic;
  signal dbg_pc      : std_logic_vector(31 downto 0);
  signal dbg_inst    : std_logic_vector(31 downto 0);
begin
  clk <= not clk after 5 ns;

  dut: entity work.cpu32_min_meminit
    generic map (
      MEM_BYTES => 65536,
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
    variable last_pc   : std_logic_vector(31 downto 0) := (others => '0');
    variable last_inst : std_logic_vector(31 downto 0) := (others => '0');
  begin
    wait for 40 ns;
    reset <= '0';

    while now < 500 us loop
      wait until rising_edge(clk);
      if io_out_we = '1' then
        if io_out_port = G_RESULT_PORT then
          if io_out_data = G_EXPECT then
            report "PASS: main return value matched expected" severity note;
            finish;
          else
            assert false
              report "FAIL: main return mismatch got=0x" & to_hstring(io_out_data) &
                     " expected=0x" & to_hstring(G_EXPECT)
              severity failure;
          end if;
        end if;
      end if;
      last_pc := dbg_pc;
      last_inst := dbg_inst;
    end loop;

    assert false
      report "FAIL: timeout waiting for result OUTB, last_pc=0x" & to_hstring(last_pc) &
             " last_inst=0x" & to_hstring(last_inst)
      severity failure;
  end process;
end architecture;
