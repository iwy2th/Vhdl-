library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_lab2 is
-- Testbench không có cổng vào ra
end tb_lab2;

architecture behavior of tb_lab2 is

    -- 1. Khai báo Component (Mạch cần test - phải khớp tên với Entity lab2)
    COMPONENT comparator
    PORT(
         A : IN  std_logic_vector(3 downto 0);
         B : IN  std_logic_vector(3 downto 0);
         G : OUT  std_logic;
         L : OUT  std_logic;
         E : OUT  std_logic
        );
    END COMPONENT;
    
    -- 2. Khai báo tín hiệu giả lập để nối dây
    signal A_tb : std_logic_vector(3 downto 0) := (others => '0');
    signal B_tb : std_logic_vector(3 downto 0) := (others => '0');

    signal G_tb : std_logic;
    signal L_tb : std_logic;
    signal E_tb : std_logic;
 
begin
 
    -- 3. Nối dây (Port Mapping)
    uut: comparator PORT MAP (
          A => A_tb,
          B => B_tb,
          G => G_tb,
          L => L_tb,
          E => E_tb
        );

    -- 4. Kịch bản test (Stimulus Process)
    stim_proc: process
    begin		
        -- Chờ 100ns khởi động
        wait for 100 ns;	

        -- Test 1: A = B (5 = 5) -> Mong đợi đèn E sáng
        A_tb <= "0101"; 
        B_tb <= "0101";
        wait for 50 ns;

        -- Test 2: A > B (10 > 3) -> Mong đợi đèn G sáng
        A_tb <= "1010"; 
        B_tb <= "0011";
        wait for 50 ns;

        -- Test 3: A < B (2 < 15) -> Mong đợi đèn L sáng
        A_tb <= "0010"; 
        B_tb <= "1111";
        wait for 50 ns;
        
        -- Test 4: Kiểm tra biên (0 vs 0) -> Mong đợi đèn E sáng
        A_tb <= "0000"; 
        B_tb <= "0000";
        wait for 50 ns;

        wait; -- Dừng mô phỏng
    end process;

end behavior;