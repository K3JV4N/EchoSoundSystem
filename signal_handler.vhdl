library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity merge is
    port(   LADC,RADC,DAC : in signed(15 downto 0);
            lrsel : in std_logic; 
            RDAC, LDAC, ADC : out signed(15 downto 0) );
end entity;    


architecture mergeArch of merge is 
     
begin

        ADC <= 
        LADC when lrsel = '1' else RADC;

        RDAC <= DAC;
        LDAC <= DAC;

end architecture;