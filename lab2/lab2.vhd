library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity comparator is
    Port ( 
        A : in  STD_LOGIC_VECTOR (3 downto 0);
        B : in  STD_LOGIC_VECTOR (3 downto 0);
        G : out STD_LOGIC; -- A > B
        L : out STD_LOGIC; -- A < B
        E : out STD_LOGIC; -- A = B
        led_com : out STD_LOGIC -- Chân chung cho LED
    );
end comparator;

architecture Behavioral of comparator is
begin
    led_com <= '1';

    -- Process chính để so sánh
    process(A, B)
    begin
        -- 1. Đặt giá trị mặc định để tránh tạo nhớ (Latch)
        G <= '0';
        L <= '0';
        E <= '0';

        -- 2. Logic so sánh
        if (A > B) then
            G <= '1'; 
        elsif (A < B) then
            L <= '1';
        else
            -- Trường hợp còn lại: A = B
            E <= '1';
        end if;
    end process;

end Behavioral;