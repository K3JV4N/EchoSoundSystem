-- Copyright (C) 2023  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- PROGRAM		"Quartus Prime"
-- VERSION		"Version 23.1std.0 Build 991 11/28/2023 SC Standard Edition"
-- CREATED		"Tue Oct  7 09:02:52 2025"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 
use ieee.numeric_std.all;
LIBRARY work;

ENTITY SndDriver IS 
	PORT
	(
		clk :  IN  STD_LOGIC;
		rstn :  IN  STD_LOGIC;
		adcdat :  IN  STD_LOGIC;
		DAC_en :  IN  STD_LOGIC;
		DAC :  IN  SIGNED(15 DOWNTO 0);
		dacdat :  OUT  STD_LOGIC;
		mclk :  OUT  STD_LOGIC;
		bclk :  OUT  STD_LOGIC;
		adclrc :  OUT  STD_LOGIC;
		daclrc :  OUT  STD_LOGIC;
		lrsel :  OUT  STD_LOGIC;
		ADC_en :  OUT  STD_LOGIC;
		ADC :  OUT  SIGNED(15 DOWNTO 0)
	);
END SndDriver;

ARCHITECTURE bdf_type OF SndDriver IS 

COMPONENT merge
	PORT(lrsel : IN STD_LOGIC;
		 DAC : IN SIGNED(15 DOWNTO 0);
		 LADC : IN SIGNED(15 DOWNTO 0);
		 RADC : IN SIGNED(15 DOWNTO 0);
		 ADC : OUT SIGNED(15 DOWNTO 0);
		 LDAC : OUT SIGNED(15 DOWNTO 0);
		 RDAC : OUT SIGNED(15 DOWNTO 0)
	);
END COMPONENT;

COMPONENT ctrl
	PORT(clk : IN STD_LOGIC;
		 rstn : IN STD_LOGIC;
		 mclk : OUT STD_LOGIC;
		 bclk : OUT STD_LOGIC;
		 adclrc : OUT STD_LOGIC;
		 daclrc : OUT STD_LOGIC;
		 men : OUT STD_LOGIC;
		 lrsel : OUT STD_LOGIC;
		 ADC_en : OUT STD_LOGIC;
		 BitCnt : OUT UNSIGNED(4 DOWNTO 0);
		 SCCnt : OUT UNSIGNED(1 DOWNTO 0)
	);
END COMPONENT;

COMPONENT chmod
	PORT(clk : IN STD_LOGIC;
		 rstn : IN STD_LOGIC;
		 DAC_en : IN STD_LOGIC;
		 sel : IN STD_LOGIC;
		 men : IN STD_LOGIC;
		 adcdat : IN STD_LOGIC;
		 BitCnt : IN UNSIGNED(4 DOWNTO 0);
		 DAC : IN SIGNED(15 DOWNTO 0);
		 SCCnt : IN UNSIGNED(1 DOWNTO 0);
		 dacdat : OUT STD_LOGIC;
		 ADC : OUT SIGNED(15 DOWNTO 0)
	);
END COMPONENT;

COMPONENT my_or
	PORT(a : IN STD_LOGIC;
		 b : IN STD_LOGIC;
		 z : OUT STD_LOGIC
	);
END COMPONENT;

SIGNAL	SYNTHESIZED_WIRE_16 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_2 :  SIGNED(15 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_3 :  SIGNED(15 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_17 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_18 :  UNSIGNED(4 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_7 :  SIGNED(15 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_19 :  UNSIGNED(1 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_9 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_12 :  SIGNED(15 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_14 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_15 :  STD_LOGIC;


BEGIN 
lrsel <= SYNTHESIZED_WIRE_16;



SYNTHESIZED_WIRE_9 <= NOT(SYNTHESIZED_WIRE_16);



b2v_inst1 : merge
PORT MAP(lrsel => SYNTHESIZED_WIRE_16,
		 DAC => DAC,
		 LADC => SYNTHESIZED_WIRE_2,
		 RADC => SYNTHESIZED_WIRE_3,
		 ADC => ADC,
		 LDAC => SYNTHESIZED_WIRE_7,
		 RDAC => SYNTHESIZED_WIRE_12);


b2v_inst_ctrl : ctrl
PORT MAP(clk => clk,
		 rstn => rstn,
		 mclk => mclk,
		 bclk => bclk,
		 adclrc => adclrc,
		 daclrc => daclrc,
		 men => SYNTHESIZED_WIRE_17,
		 lrsel => SYNTHESIZED_WIRE_16,
		 ADC_en => ADC_en,
		 BitCnt => SYNTHESIZED_WIRE_18,
		 SCCnt => SYNTHESIZED_WIRE_19);


b2v_inst_left : chmod
PORT MAP(clk => clk,
		 rstn => rstn,
		 DAC_en => DAC_en,
		 sel => SYNTHESIZED_WIRE_16,
		 men => SYNTHESIZED_WIRE_17,
		 adcdat => adcdat,
		 BitCnt => SYNTHESIZED_WIRE_18,
		 DAC => SYNTHESIZED_WIRE_7,
		 SCCnt => SYNTHESIZED_WIRE_19,
		 dacdat => SYNTHESIZED_WIRE_14,
		 ADC => SYNTHESIZED_WIRE_2);


b2v_inst_right : chmod
PORT MAP(clk => clk,
		 rstn => rstn,
		 DAC_en => DAC_en,
		 sel => SYNTHESIZED_WIRE_9,
		 men => SYNTHESIZED_WIRE_17,
		 adcdat => adcdat,
		 BitCnt => SYNTHESIZED_WIRE_18,
		 DAC => SYNTHESIZED_WIRE_12,
		 SCCnt => SYNTHESIZED_WIRE_19,
		 dacdat => SYNTHESIZED_WIRE_15,
		 ADC => SYNTHESIZED_WIRE_3);


b2v_or : my_or
PORT MAP(a => SYNTHESIZED_WIRE_14,
		 b => SYNTHESIZED_WIRE_15,
		 z => dacdat);


END bdf_type;