library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ctrl is
    port(
        clk, rstn : in std_logic;
        mclk,bclk,adclrc,daclrc,men,lrsel,ADC_en : out std_logic;
        BitCnt : out unsigned(4 downto 0);
        SCCnt : out unsigned(1 downto 0)
        );
end entity;

architecture ctrlarch of ctrl is
    signal cntr : unsigned(9 downto 0);
    signal prev_cntr9 : std_logic;
begin
    cnt: process(clk, rstn) is
    begin
        if rstn = '0' then
            cntr <= (others => '0');
        elsif rising_edge(clk) then
            cntr <= cntr + 1;
            prev_cntr9 <= cntr(9); 
        end if;
    end process; 

    mclk <= not cntr(1);
    bclk <= cntr(3); 
    men <= cntr(0) and cntr(1);
    SCCnt <= cntr(3 downto 2);
    BitCnt <= cntr(8 downto 4);
    adclrc <= not cntr(9);
    daclrc <= not cntr(9);
    lrsel <= cntr(9);
    ADC_en <= cntr(9) xor prev_cntr9;

end architecture;