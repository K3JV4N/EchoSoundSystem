library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity chmod is
    port(
         clk, rstn : in std_logic;
         DAC_en,sel,men, adcdat : in std_logic;
         SCCnt : in unsigned(1 downto 0);
         BitCnt : in unsigned(4 downto 0);
         DAC : in signed(15 downto 0);
         ADC : out signed(15 downto 0);
         dacdat : out std_logic
         );
end entity;

architecture chmodarch of chmod is
    signal RXReg, TXReg : signed(15 downto 0);
begin
    rx: process(clk) is
    begin
        if rstn = '0' then
            RXReg <= (others => '0'); 
        elsif rising_edge(clk) then
            if SCCnt = "01" and men = '1' and sel = '0' and BitCnt(4) = '0' then
                RXReg <= RXReg(14 downto 0) & adcdat;
            end if;
        end if;
    end process;
    ADC <= RXReg;

    tx: process(clk) is
    begin
        if rstn = '0' then
            TXReg <= (others => '0');
        elsif rising_edge(clk) then
            if SCCnt = "11" and men = '1' and sel = '0' then
                TXReg <= TXReg(14 downto 0) & '0';
            elsif sel = '1' and DAC_en = '1' then
                TXReg <= DAC;
            end if;
        end if;
    end process;
    dacdat <= TXReg(15) when sel = '0' else '0'; 
  
end architecture;
