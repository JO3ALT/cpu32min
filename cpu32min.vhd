-- cpu32_min_meminit.vhd : cpu32_min に mem_init(HEXロード)を追加した版（GHDL向け）
-- 仕様:
--  * MEM_INIT_FILE に指定したテキストHEXを reset解除直後に 1回だけロード
--  * HEXフォーマット: 1行に 32bitワードを 8桁HEX（例: 200f0010）
--  * 配置: アドレス0から順に4バイトずつ little-endian で mem8 に格納
--  * 余白行/コメント(# 以降)は無視
--
-- GHDL: --std=08 推奨

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library std;
use std.textio.all;
use ieee.std_logic_textio.all; -- hread

entity cpu32_min_meminit is
  generic (
    MEM_BYTES      : integer := 1024*1024;
    MEM_INIT_EN    : boolean := true;
    MEM_INIT_FILE  : string  := "prog.hex"
  );
  port (
    clk   : in  std_logic;
    reset : in  std_logic;

    -- I/O（INB/OUTB用：最小）
    io_in_data  : in  std_logic_vector(7 downto 0);
    io_out_port : out std_logic_vector(15 downto 0);
    io_out_data : out std_logic_vector(7 downto 0);
    io_out_we   : out std_logic;

    dbg_pc      : out std_logic_vector(31 downto 0);
    dbg_inst    : out std_logic_vector(31 downto 0)
  );
end entity;

architecture rtl of cpu32_min_meminit is

  type reg_file_t is array (0 to 15) of std_logic_vector(31 downto 0);
  type mem8_t is array (0 to MEM_BYTES-1) of std_logic_vector(7 downto 0);
  type state_t is (S_RESET, S_FETCH, S_DECODE, S_EXEC, S_MEM, S_WB);

  -- opcodes
  constant OP_NOP  : std_logic_vector(7 downto 0) := x"00";

  constant OP_ADD  : std_logic_vector(7 downto 0) := x"10";
  constant OP_SUB  : std_logic_vector(7 downto 0) := x"11";
  constant OP_AND  : std_logic_vector(7 downto 0) := x"12";
  constant OP_OR   : std_logic_vector(7 downto 0) := x"13";
  constant OP_XOR  : std_logic_vector(7 downto 0) := x"14";
  constant OP_SHL  : std_logic_vector(7 downto 0) := x"15";
  constant OP_SHR  : std_logic_vector(7 downto 0) := x"16";
  constant OP_SAR  : std_logic_vector(7 downto 0) := x"17";
  constant OP_SLT  : std_logic_vector(7 downto 0) := x"18";
  constant OP_SLTU : std_logic_vector(7 downto 0) := x"19";
  constant OP_MOV  : std_logic_vector(7 downto 0) := x"1A";
  constant OP_CMOV : std_logic_vector(7 downto 0) := x"1B";

  constant OP_ADDI : std_logic_vector(7 downto 0) := x"20";
  constant OP_ANDI : std_logic_vector(7 downto 0) := x"21";
  constant OP_ORI  : std_logic_vector(7 downto 0) := x"22";
  constant OP_XORI : std_logic_vector(7 downto 0) := x"23";
  constant OP_SHLI : std_logic_vector(7 downto 0) := x"24";
  constant OP_SHRI : std_logic_vector(7 downto 0) := x"25";
  constant OP_SARI : std_logic_vector(7 downto 0) := x"26";
  constant OP_SLTI : std_logic_vector(7 downto 0) := x"27";
  constant OP_SLTIU: std_logic_vector(7 downto 0) := x"28";

  constant OP_LUI  : std_logic_vector(7 downto 0) := x"30";
  constant OP_MOVI : std_logic_vector(7 downto 0) := x"31";
  constant OP_ORI20: std_logic_vector(7 downto 0) := x"32";

  constant OP_LW   : std_logic_vector(7 downto 0) := x"40";
  constant OP_LH   : std_logic_vector(7 downto 0) := x"41";
  constant OP_LHU  : std_logic_vector(7 downto 0) := x"42";
  constant OP_LB   : std_logic_vector(7 downto 0) := x"43";
  constant OP_LBU  : std_logic_vector(7 downto 0) := x"44";

  constant OP_SW   : std_logic_vector(7 downto 0) := x"48";
  constant OP_SH   : std_logic_vector(7 downto 0) := x"49";
  constant OP_SB   : std_logic_vector(7 downto 0) := x"4A";

  constant OP_CMP  : std_logic_vector(7 downto 0) := x"50";
  constant OP_CMPI : std_logic_vector(7 downto 0) := x"51";

  constant OP_BCC  : std_logic_vector(7 downto 0) := x"60";
  constant OP_BRCC : std_logic_vector(7 downto 0) := x"61";

  constant OP_J    : std_logic_vector(7 downto 0) := x"70";
  constant OP_CALL : std_logic_vector(7 downto 0) := x"71";
  constant OP_RET  : std_logic_vector(7 downto 0) := x"72";
  constant OP_JR   : std_logic_vector(7 downto 0) := x"73";
  constant OP_CALLR: std_logic_vector(7 downto 0) := x"74";
  constant OP_PUSH : std_logic_vector(7 downto 0) := x"75";
  constant OP_POP  : std_logic_vector(7 downto 0) := x"76";

  constant OP_INB  : std_logic_vector(7 downto 0) := x"80";
  constant OP_OUTB : std_logic_vector(7 downto 0) := x"81";

  -- cond (4bit)
  constant C_EQ : std_logic_vector(3 downto 0) := x"0";
  constant C_NE : std_logic_vector(3 downto 0) := x"1";
  constant C_LT : std_logic_vector(3 downto 0) := x"2";
  constant C_GE : std_logic_vector(3 downto 0) := x"3";
  constant C_LTU: std_logic_vector(3 downto 0) := x"4";
  constant C_GEU: std_logic_vector(3 downto 0) := x"5";
  constant C_GT : std_logic_vector(3 downto 0) := x"6";
  constant C_LE : std_logic_vector(3 downto 0) := x"7";
  constant C_GTU: std_logic_vector(3 downto 0) := x"8";
  constant C_LEU: std_logic_vector(3 downto 0) := x"9";
  constant C_AL : std_logic_vector(3 downto 0) := x"E";

  signal st      : state_t := S_RESET;
  signal regs    : reg_file_t := (others => (others => '0'));
  signal pc      : std_logic_vector(31 downto 0) := (others => '0');
  signal inst    : std_logic_vector(31 downto 0) := (others => '0');

  signal flag_n  : std_logic := '0';
  signal flag_z  : std_logic := '0';
  signal flag_c  : std_logic := '0';
  signal flag_v  : std_logic := '0';

  signal mem8 : mem8_t := (others => (others => '0'));

  signal opc   : std_logic_vector(7 downto 0);
  signal opd   : std_logic_vector(23 downto 0);

  signal rd    : integer range 0 to 15 := 0;
  signal rs1   : integer range 0 to 15 := 0;
  signal rs2   : integer range 0 to 15 := 0;
  signal base  : integer range 0 to 15 := 0;
  signal rt    : integer range 0 to 15 := 0;

  signal imm16 : std_logic_vector(15 downto 0);
  signal imm20 : std_logic_vector(19 downto 0);
  signal off16 : std_logic_vector(15 downto 0);

  signal cond  : std_logic_vector(3 downto 0);
  signal off20 : std_logic_vector(19 downto 0);
  signal off24 : std_logic_vector(23 downto 0);
  signal off12 : std_logic_vector(11 downto 0);

  signal wb_en  : std_logic := '0';
  signal wb_rd  : integer range 0 to 15 := 0;
  signal wb_val : std_logic_vector(31 downto 0) := (others => '0');

  signal next_pc_en : std_logic := '0';
  signal next_pc    : std_logic_vector(31 downto 0) := (others => '0');

  signal ea_u     : unsigned(31 downto 0) := (others => '0');
  signal mem_read : std_logic := '0';
  signal mem_write: std_logic := '0';
  signal mem_wsz  : integer range 1 to 4 := 4; -- 1/2/4 bytes
  signal mem_wdata: std_logic_vector(31 downto 0) := (others => '0');
  signal mem_rdata: std_logic_vector(31 downto 0) := (others => '0');

  signal io_port16  : std_logic_vector(15 downto 0) := (others => '0');

  signal init_done  : std_logic := '0';

  function signext16(x : std_logic_vector(15 downto 0)) return std_logic_vector is
    variable s : signed(31 downto 0);
  begin
    s := resize(signed(x), 32);
    return std_logic_vector(s);
  end;

  function signext20(x : std_logic_vector(19 downto 0)) return std_logic_vector is
    variable s : signed(31 downto 0);
  begin
    s := resize(signed(x), 32);
    return std_logic_vector(s);
  end;

  function signext24(x : std_logic_vector(23 downto 0)) return std_logic_vector is
    variable s : signed(31 downto 0);
  begin
    s := resize(signed(x), 32);
    return std_logic_vector(s);
  end;

  function signext12(x : std_logic_vector(11 downto 0)) return std_logic_vector is
    variable s : signed(31 downto 0);
  begin
    s := resize(signed(x), 32);
    return std_logic_vector(s);
  end;

  impure function rd8(signal m : mem8_t; addr : natural) return std_logic_vector is
  begin
    return m(addr);
  end;

  impure function rd16(signal m : mem8_t; addr : natural) return std_logic_vector is
    variable b0,b1 : std_logic_vector(7 downto 0);
  begin
    b0 := m(addr);
    b1 := m(addr+1);
    return b1 & b0;
  end;

  impure function rd32(signal m : mem8_t; addr : natural) return std_logic_vector is
    variable b0,b1,b2,b3 : std_logic_vector(7 downto 0);
  begin
    b0 := m(addr);
    b1 := m(addr+1);
    b2 := m(addr+2);
    b3 := m(addr+3);
    return b3 & b2 & b1 & b0;
  end;

  procedure wr8(signal m : inout mem8_t; addr : natural; v : std_logic_vector(7 downto 0)) is
  begin
    m(addr) <= v;
  end;

  procedure wr16(signal m : inout mem8_t; addr : natural; v : std_logic_vector(15 downto 0)) is
  begin
    m(addr)   <= v(7 downto 0);
    m(addr+1) <= v(15 downto 8);
  end;

  procedure wr32(signal m : inout mem8_t; addr : natural; v : std_logic_vector(31 downto 0)) is
  begin
    m(addr)   <= v(7 downto 0);
    m(addr+1) <= v(15 downto 8);
    m(addr+2) <= v(23 downto 16);
    m(addr+3) <= v(31 downto 24);
  end;

  procedure set_flags_sub(a_u : unsigned(31 downto 0);
                          b_u : unsigned(31 downto 0);
                          res_u : unsigned(31 downto 0);
                          a_s : signed(31 downto 0);
                          b_s : signed(31 downto 0);
                          res_s : signed(31 downto 0);
                          signal fn : out std_logic;
                          signal fz : out std_logic;
                          signal fc : out std_logic;
                          signal fv : out std_logic) is
    variable borrow : std_logic;
    variable ovf    : std_logic;
  begin
    if a_u >= b_u then borrow := '0'; else borrow := '1'; end if;
    fc <= not borrow;

    if res_u = 0 then fz <= '1'; else fz <= '0'; end if;
    fn <= res_s(31);

    if (a_s(31) /= b_s(31)) and (res_s(31) /= a_s(31)) then
      ovf := '1';
    else
      ovf := '0';
    end if;
    fv <= ovf;
  end procedure;

  -- =========================
  -- mem_init: prog.hex を読み込む
  -- =========================
  procedure mem_load_hex(constant fname : in string) is
    file f     : text open read_mode is fname;
    variable l : line;
    variable w : std_logic_vector(31 downto 0);
    variable addr : natural := 0;
    variable c : character;
    variable ok : boolean;
  begin
    -- 既定: 何もしない（ファイルが無い場合はGHDLがエラーを出すので、必ず配置する）
    while not endfile(f) loop
      readline(f, l);

      -- 空行スキップ
      if l'length = 0 then
        next;
      end if;

      -- 先頭の空白を読み飛ばし、'#' ならコメント扱い
      ok := true;
      while l'length > 0 loop
        read(l, c);
        if (c = ' ') or (c = HT) then
          null;
        elsif c = '#' then
          ok := false; -- コメント行
        else
          -- 1文字戻せないので、ここで行全体を再解釈するのは難しい。
          -- よってこの方式では「行頭に空白なしで8桁HEX」を推奨。
          -- ただし、すでに1文字読んでいるので、簡便に: 先頭に空白を入れない運用にする。
          -- ここで失敗したら ok=false にして捨てる。
          ok := false;
        end if;
        exit when (ok = false);
      end loop;

      -- コメント行 or 先頭空白がある行は無視（簡単化）
      if ok = false then
        -- 何もせず次へ
        next;
      end if;

      -- ここには来ない（上の簡便処理の都合で）
      null;
    end loop;

    -- 上の先頭空白処理が扱いづらいので、
    -- 実運用では「空白なし8桁HEX」のみを書いたファイルを想定し、下の正規ロードを使う。
  end procedure;

  procedure mem_load_hex_strict(signal m : inout mem8_t; constant fname : in string) is
    file f     : text open read_mode is fname;
    variable l : line;
    variable w : std_logic_vector(31 downto 0);
    variable addr : natural := 0;
  begin
    while not endfile(f) loop
      readline(f, l);
      if l'length = 0 then
        next;
      end if;

      -- 行頭が '#' の場合はコメント
      if l.all(l.all'low) = '#' then
        next;
      end if;

      -- 8桁HEXを読む（std_logic_textio.hread）
      -- 例: 200f0010
      hread(l, w);

      if addr + 3 < MEM_BYTES then
        m(addr)   <= w(7 downto 0);
        m(addr+1) <= w(15 downto 8);
        m(addr+2) <= w(23 downto 16);
        m(addr+3) <= w(31 downto 24);
        addr := addr + 4;
      else
        report "mem_init: MEM_BYTES overflow, remaining program truncated" severity warning;
        exit;
      end if;
    end loop;
    report "mem_init: loaded " & integer'image(integer(addr/4)) & " words from " & fname severity note;
  end procedure;

begin

  dbg_pc   <= pc;
  dbg_inst <= inst;

  opc <= inst(31 downto 24);
  opd <= inst(23 downto 0);

  -- =========================
  --  CPU 本体：多サイクルFSM
  -- =========================
  process(clk)
    variable pc_u     : unsigned(31 downto 0);
    variable addr_nat : natural;
    variable tmp_u    : unsigned(31 downto 0);
    variable tmp_s    : signed(31 downto 0);
    variable shamt    : integer;
    variable take_br  : boolean;
    variable word_off_s : signed(31 downto 0);
    variable ea2      : unsigned(31 downto 0);
    variable cmov_rd  : integer range 0 to 15;
    variable cmov_rs  : integer range 0 to 15;
  begin
    if rising_edge(clk) then
      if reset = '1' then
        st <= S_RESET;
        init_done <= '0';
      else
        io_out_we <= '0';
        if (MEM_INIT_EN) and (init_done = '0') then
          mem_load_hex_strict(mem8, MEM_INIT_FILE);
          init_done <= '1';
          st <= S_RESET;
        else
          case st is
          when S_RESET =>
            pc <= (others => '0');
            regs <= (others => (others => '0'));
            regs(15) <= x"00001000";
            flag_n <= '0'; flag_z <= '0'; flag_c <= '0'; flag_v <= '0';
            io_out_port <= (others => '0');
            io_out_data <= (others => '0');
            st <= S_FETCH;

          when S_FETCH =>
            pc_u := unsigned(pc) and x"FFFF_FFFC";
            addr_nat := to_integer(unsigned(to_01(std_logic_vector(pc_u), '0')));
            inst <= rd32(mem8, addr_nat);
            st <= S_DECODE;

          when S_DECODE =>
            rd   <= to_integer(unsigned(to_01(opd(23 downto 20), '0')));
            rs1  <= to_integer(unsigned(to_01(opd(19 downto 16), '0')));
            rs2  <= to_integer(unsigned(to_01(opd(15 downto 12), '0')));
            rt   <= to_integer(unsigned(to_01(opd(23 downto 20), '0')));
            base <= to_integer(unsigned(to_01(opd(19 downto 16), '0')));

            imm16 <= opd(15 downto 0);
            imm20 <= opd(19 downto 0);
            off16 <= opd(15 downto 0);

            cond  <= opd(23 downto 20);
            off20 <= opd(19 downto 0);
            off24 <= opd(23 downto 0);
            off12 <= opd(11 downto 0);

            wb_en <= '0';
            mem_read <= '0';
            mem_write <= '0';
            next_pc_en <= '0';
            mem_wsz <= 4;

            st <= S_EXEC;

          when S_EXEC =>
            next_pc <= std_logic_vector((unsigned(pc) + 4) and x"FFFF_FFFC");
            next_pc_en <= '1';

            wb_en <= '0';
            mem_read <= '0';
            mem_write <= '0';
            st <= S_WB;

            if opc = OP_NOP then
              null;

            elsif opc = OP_ADD then
              tmp_s := signed(regs(rs1)) + signed(regs(rs2));
              wb_en <= '1'; wb_rd <= rd; wb_val <= std_logic_vector(tmp_s);

            elsif opc = OP_SUB then
              tmp_s := signed(regs(rs1)) - signed(regs(rs2));
              wb_en <= '1'; wb_rd <= rd; wb_val <= std_logic_vector(tmp_s);

            elsif opc = OP_AND then
              wb_en <= '1'; wb_rd <= rd; wb_val <= regs(rs1) and regs(rs2);

            elsif opc = OP_OR then
              wb_en <= '1'; wb_rd <= rd; wb_val <= regs(rs1) or regs(rs2);

            elsif opc = OP_XOR then
              wb_en <= '1'; wb_rd <= rd; wb_val <= regs(rs1) xor regs(rs2);

            elsif opc = OP_SHL then
              shamt := to_integer(unsigned(to_01(regs(rs2)(4 downto 0), '0')));
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= std_logic_vector(shift_left(unsigned(regs(rs1)), shamt));

            elsif opc = OP_SHR then
              shamt := to_integer(unsigned(to_01(regs(rs2)(4 downto 0), '0')));
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= std_logic_vector(shift_right(unsigned(regs(rs1)), shamt));

            elsif opc = OP_SAR then
              shamt := to_integer(unsigned(to_01(regs(rs2)(4 downto 0), '0')));
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= std_logic_vector(shift_right(signed(regs(rs1)), shamt));

            elsif opc = OP_SLT then
              wb_en <= '1'; wb_rd <= rd;
              if signed(regs(rs1)) < signed(regs(rs2)) then wb_val <= x"00000001"; else wb_val <= x"00000000"; end if;

            elsif opc = OP_SLTU then
              wb_en <= '1'; wb_rd <= rd;
              if unsigned(regs(rs1)) < unsigned(regs(rs2)) then wb_val <= x"00000001"; else wb_val <= x"00000000"; end if;

            elsif opc = OP_MOV then
              wb_en <= '1'; wb_rd <= rd; wb_val <= regs(rs1);

            -- RI
            elsif opc = OP_ADDI then
              tmp_s := signed(regs(rs1)) + signed(signext16(imm16));
              wb_en <= '1'; wb_rd <= rd; wb_val <= std_logic_vector(tmp_s);

            elsif opc = OP_ANDI then
              wb_en <= '1'; wb_rd <= rd; wb_val <= regs(rs1) and std_logic_vector(resize(unsigned(imm16), 32));

            elsif opc = OP_ORI then
              wb_en <= '1'; wb_rd <= rd; wb_val <= regs(rs1) or std_logic_vector(resize(unsigned(imm16), 32));

            elsif opc = OP_XORI then
              wb_en <= '1'; wb_rd <= rd; wb_val <= regs(rs1) xor std_logic_vector(resize(unsigned(imm16), 32));

            elsif opc = OP_SHLI then
              shamt := to_integer(unsigned(to_01(imm16(4 downto 0), '0')));
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= std_logic_vector(shift_left(unsigned(regs(rs1)), shamt));

            elsif opc = OP_SHRI then
              shamt := to_integer(unsigned(to_01(imm16(4 downto 0), '0')));
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= std_logic_vector(shift_right(unsigned(regs(rs1)), shamt));

            elsif opc = OP_SARI then
              shamt := to_integer(unsigned(to_01(imm16(4 downto 0), '0')));
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= std_logic_vector(shift_right(signed(regs(rs1)), shamt));

            elsif opc = OP_SLTI then
              wb_en <= '1'; wb_rd <= rd;
              if signed(regs(rs1)) < signed(signext16(imm16)) then wb_val <= x"00000001"; else wb_val <= x"00000000"; end if;

            elsif opc = OP_SLTIU then
              wb_en <= '1'; wb_rd <= rd;
              if unsigned(regs(rs1)) < unsigned(signext16(imm16)) then wb_val <= x"00000001"; else wb_val <= x"00000000"; end if;

            -- U
            elsif opc = OP_LUI then
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= std_logic_vector(shift_left(unsigned(resize(unsigned(imm20), 32)), 12));

            elsif opc = OP_MOVI then
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= signext20(imm20);

            elsif opc = OP_ORI20 then
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= regs(rd) or signext20(imm20);

            -- CMP
            elsif opc = OP_CMP then
              tmp_u := unsigned(regs(rs1)) - unsigned(regs(rs2));
              tmp_s := signed(regs(rs1)) - signed(regs(rs2));
              set_flags_sub(unsigned(regs(rs1)), unsigned(regs(rs2)), tmp_u,
                            signed(regs(rs1)), signed(regs(rs2)), tmp_s,
                            flag_n, flag_z, flag_c, flag_v);

            elsif opc = OP_CMPI then
              tmp_u := unsigned(regs(rs1)) - unsigned(signext16(imm16));
              tmp_s := signed(regs(rs1)) - signed(signext16(imm16));
              set_flags_sub(unsigned(regs(rs1)), unsigned(signext16(imm16)), tmp_u,
                            signed(regs(rs1)), signed(signext16(imm16)), tmp_s,
                            flag_n, flag_z, flag_c, flag_v);

            -- BR
            elsif opc = OP_BCC then
              word_off_s := signed(signext20(off20));
              take_br := false;
              case cond is
                when C_EQ  => take_br := (flag_z = '1');
                when C_NE  => take_br := (flag_z = '0');
                when C_LT  => take_br := (flag_n /= flag_v);
                when C_GE  => take_br := (flag_n = flag_v);
                when C_LTU => take_br := (flag_c = '0');
                when C_GEU => take_br := (flag_c = '1');
                when C_GT  => take_br := (flag_z = '0') and (flag_n = flag_v);
                when C_LE  => take_br := (flag_z = '1') or (flag_n /= flag_v);
                when C_GTU => take_br := (flag_z = '0') and (flag_c = '1');
                when C_LEU => take_br := (flag_z = '1') or (flag_c = '0');
                when C_AL  => take_br := true;
                when others => take_br := false;
              end case;
              if take_br then
                next_pc <= std_logic_vector((unsigned(pc) + 4 + unsigned(shift_left(unsigned(word_off_s), 2))) and x"FFFF_FFFC");
                next_pc_en <= '1';
              end if;

            elsif opc = OP_CMOV then
              -- CMOV encoding: cond=opd[23:20], rd=opd[19:16], rs=opd[15:12]
              cmov_rd := to_integer(unsigned(to_01(opd(19 downto 16), '0')));
              cmov_rs := to_integer(unsigned(to_01(opd(15 downto 12), '0')));
              take_br := false;
              case cond is
                when C_EQ  => take_br := (flag_z = '1');
                when C_NE  => take_br := (flag_z = '0');
                when C_LT  => take_br := (flag_n /= flag_v);
                when C_GE  => take_br := (flag_n = flag_v);
                when C_LTU => take_br := (flag_c = '0');
                when C_GEU => take_br := (flag_c = '1');
                when C_GT  => take_br := (flag_z = '0') and (flag_n = flag_v);
                when C_LE  => take_br := (flag_z = '1') or (flag_n /= flag_v);
                when C_GTU => take_br := (flag_z = '0') and (flag_c = '1');
                when C_LEU => take_br := (flag_z = '1') or (flag_c = '0');
                when C_AL  => take_br := true;
                when others => take_br := false;
              end case;
              if take_br then
                wb_en <= '1'; wb_rd <= cmov_rd; wb_val <= regs(cmov_rs);
              end if;

            elsif opc = OP_BRCC then
              -- BRCC encoding: cond=opd[23:20], rs1=opd[19:16], rs2=opd[15:12], off12=opd[11:0]
              word_off_s := signed(signext12(off12));
              take_br := false;
              case cond is
                when C_EQ  => take_br := (regs(rs1) = regs(rs2));
                when C_NE  => take_br := (regs(rs1) /= regs(rs2));
                when C_LT  => take_br := (signed(regs(rs1)) < signed(regs(rs2)));
                when C_GE  => take_br := (signed(regs(rs1)) >= signed(regs(rs2)));
                when C_LTU => take_br := (unsigned(regs(rs1)) < unsigned(regs(rs2)));
                when C_GEU => take_br := (unsigned(regs(rs1)) >= unsigned(regs(rs2)));
                when C_GT  => take_br := (signed(regs(rs1)) > signed(regs(rs2)));
                when C_LE  => take_br := (signed(regs(rs1)) <= signed(regs(rs2)));
                when C_GTU => take_br := (unsigned(regs(rs1)) > unsigned(regs(rs2)));
                when C_LEU => take_br := (unsigned(regs(rs1)) <= unsigned(regs(rs2)));
                when C_AL  => take_br := true;
                when others => take_br := false;
              end case;
              if take_br then
                next_pc <= std_logic_vector((unsigned(pc) + 4 + unsigned(shift_left(unsigned(word_off_s), 2))) and x"FFFF_FFFC");
                next_pc_en <= '1';
              end if;

            -- J/CALL/RET/JR/CALLR
            elsif opc = OP_J then
              word_off_s := signed(signext24(off24));
              next_pc <= std_logic_vector((unsigned(pc) + 4 + unsigned(shift_left(unsigned(word_off_s), 2))) and x"FFFF_FFFC");
              next_pc_en <= '1';

            elsif opc = OP_CALL then
              mem_write <= '1'; mem_wsz <= 4;
              mem_wdata <= std_logic_vector((unsigned(pc) + 4) and x"FFFF_FFFC");
              ea_u <= (unsigned(regs(15)) - 4) and x"FFFF_FFFC";
              word_off_s := signed(signext24(off24));
              next_pc <= std_logic_vector((unsigned(pc) + 4 + unsigned(shift_left(unsigned(word_off_s), 2))) and x"FFFF_FFFC");
              next_pc_en <= '1';
              st <= S_MEM;

            elsif opc = OP_RET then
              mem_read <= '1'; mem_wsz <= 4;
              ea_u <= unsigned(regs(15)) and x"FFFF_FFFC";
              st <= S_MEM;

            elsif opc = OP_JR then
              next_pc <= regs(rs1) and x"FFFF_FFFC";
              next_pc_en <= '1';

            elsif opc = OP_CALLR then
              mem_write <= '1'; mem_wsz <= 4;
              mem_wdata <= std_logic_vector((unsigned(pc) + 4) and x"FFFF_FFFC");
              ea_u <= (unsigned(regs(15)) - 4) and x"FFFF_FFFC";
              next_pc <= regs(rs1) and x"FFFF_FFFC";
              next_pc_en <= '1';
              st <= S_MEM;

            elsif opc = OP_PUSH then
              mem_write <= '1'; mem_wsz <= 4;
              mem_wdata <= regs(rs1);
              ea_u <= (unsigned(regs(15)) - 4) and x"FFFF_FFFC";
              st <= S_MEM;

            elsif opc = OP_POP then
              mem_read <= '1'; mem_wsz <= 4;
              ea_u <= unsigned(regs(15)) and x"FFFF_FFFC";
              st <= S_MEM;

            -- LOAD/STORE
            elsif (opc = OP_LW) or (opc = OP_LH) or (opc = OP_LHU) or (opc = OP_LB) or (opc = OP_LBU) then
              mem_read <= '1';
              if opc = OP_LW then mem_wsz <= 4;
              elsif (opc = OP_LH) or (opc = OP_LHU) then mem_wsz <= 2;
              else mem_wsz <= 1;
              end if;
              ea_u <= unsigned(regs(base)) + unsigned(signext16(off16));
              st <= S_MEM;

            elsif (opc = OP_SW) or (opc = OP_SH) or (opc = OP_SB) then
              mem_write <= '1';
              if opc = OP_SW then mem_wsz <= 4;
              elsif opc = OP_SH then mem_wsz <= 2;
              else mem_wsz <= 1;
              end if;
              ea_u <= unsigned(regs(base)) + unsigned(signext16(off16));
              mem_wdata <= regs(rt);
              st <= S_MEM;

            -- I/O
            elsif opc = OP_OUTB then
              io_port16 <= imm16;
              io_out_port <= imm16;
              io_out_data <= regs(rd)(7 downto 0);
              io_out_we <= '1';

            elsif opc = OP_INB then
              wb_en <= '1'; wb_rd <= rd;
              wb_val <= (31 downto 8 => '0') & io_in_data;

            else
              null;
            end if;

          when S_MEM =>
            ea2 := ea_u;
            if mem_wsz = 4 then
              ea2 := ea2 and x"FFFF_FFFC";
            elsif mem_wsz = 2 then
              ea2 := ea2 and x"FFFF_FFFE";
            end if;
            ea_u <= ea2;
            addr_nat := to_integer(unsigned(to_01(std_logic_vector(ea2), '0')));

            if mem_read = '1' then
              if mem_wsz = 4 then
                mem_rdata <= rd32(mem8, addr_nat);
              elsif mem_wsz = 2 then
                mem_rdata <= (31 downto 16 => '0') & rd16(mem8, addr_nat);
              else
                mem_rdata <= (31 downto 8 => '0') & rd8(mem8, addr_nat);
              end if;
            elsif mem_write = '1' then
              if mem_wsz = 4 then
                wr32(mem8, addr_nat, mem_wdata);
              elsif mem_wsz = 2 then
                wr16(mem8, addr_nat, mem_wdata(15 downto 0));
              else
                wr8(mem8, addr_nat, mem_wdata(7 downto 0));
              end if;
            end if;

            st <= S_WB;

          when S_WB =>
            if next_pc_en = '1' then
              pc <= next_pc and x"FFFF_FFFC";
            else
              pc <= std_logic_vector((unsigned(pc) + 4) and x"FFFF_FFFC");
            end if;

            if (opc = OP_CALL) or (opc = OP_CALLR) or (opc = OP_PUSH) then
              regs(15) <= std_logic_vector((unsigned(regs(15)) - 4) and x"FFFF_FFFC");
            end if;

            if opc = OP_RET then
              pc <= mem_rdata and x"FFFF_FFFC";
              regs(15) <= std_logic_vector((unsigned(regs(15)) + 4) and x"FFFF_FFFC");
            elsif opc = OP_POP then
              if rd /= 0 then
                regs(rd) <= mem_rdata;
              end if;
              regs(15) <= std_logic_vector((unsigned(regs(15)) + 4) and x"FFFF_FFFC");
            end if;

            if mem_read = '1' then
              if opc = OP_LW then
                if rt /= 0 then
                  regs(rt) <= mem_rdata;
                end if;
              elsif opc = OP_LH then
                if rt /= 0 then
                  regs(rt) <= std_logic_vector(resize(signed(mem_rdata(15 downto 0)), 32));
                end if;
              elsif opc = OP_LHU then
                if rt /= 0 then
                  regs(rt) <= std_logic_vector(resize(unsigned(mem_rdata(15 downto 0)), 32));
                end if;
              elsif opc = OP_LB then
                if rt /= 0 then
                  regs(rt) <= std_logic_vector(resize(signed(mem_rdata(7 downto 0)), 32));
                end if;
              elsif opc = OP_LBU then
                if rt /= 0 then
                  regs(rt) <= std_logic_vector(resize(unsigned(mem_rdata(7 downto 0)), 32));
                end if;
              end if;
            end if;

            if wb_en = '1' then
              if wb_rd /= 0 then
                regs(wb_rd) <= wb_val;
              end if;
            end if;

            regs(0) <= (others => '0');

            st <= S_FETCH;

          end case;
        end if;
      end if;
    end if;
  end process;

end architecture;
