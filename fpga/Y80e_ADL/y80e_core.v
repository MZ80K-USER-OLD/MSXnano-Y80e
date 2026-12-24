/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2010, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** version definition file                                          Rev  0.0  06/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/

/*******************************************************************************************/
/*                                                                                         */
/* SELECT ONLY ONE OPTION PER GROUP!  default is first option                              */
/*                                                                                         */
/*******************************************************************************************/

/*******************************************************************************************/
/*                                                                                         */
/* enable/disable refresh register emulation (if enabled then breaks testbench)            */
/*                                                                                         */
/*******************************************************************************************/
`define RREG_EMU                                         /* enable emulation            */

/*******************************************************************************************/
/*                                                                                         */
/* select CPU or MPU                                                                       */
/*                                                                                         */
/*******************************************************************************************/
// `define Y90_CPU                                         /* stand-alone cpu only         */
// `define Y90_MPU                                         /* integrated version           */
`define Y90_180                                         /* clone version                */

/*******************************************************************************************/
/*                                                                                         */
/* select the operation of the H flag for the CCF instruction                              */
/*                                                                                         */
/*******************************************************************************************/
`define Z80_CCF                                         /* z80 CCF operation            */
// `define Z180_CCF                                        /* z180 CCF operation           */

/*******************************************************************************************/
/*                                                                                         */
/* select the implementation of the MLT instruction                                        */
/*                                                                                         */
/*******************************************************************************************/
`define MUL_NORM                                        /* parallel multiplier          */
// `define MUL_FAST                                        /* serial multiplier            */

/*******************************************************************************************/
/*                                                                                         */
/* select the value reported in the System Status Block for dreq_bus (Y90 MPU Only)        */
/*                                                                                         */
/*******************************************************************************************/
`define DREQ_LOG                                        /* log dreq timeouts            */
// `define DREQ_ACC                                        /* count dreq timeouts          */

/*******************************************************************************************/
/*                                                                                         */
/* select the value reported in the System Status Block for wait_req (Y90 MPU Only)        */
/*                                                                                         */
/*******************************************************************************************/
`define WAIT_LOG                                        /* log wait timeouts            */
// `define WAIT_ACC                                        /* count wait timeouts          */










/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** define file to make the code more readable                       Rev  0.0  06/18/2012 **/
/**                                                                                       **/
/*******************************************************************************************/

  /*****************************************************************************************/
  /*                                                                                       */
  /* page register control - DO NOT MODIFY                                                 */
  /*                                                                                       */
  /*****************************************************************************************/
  `define MAIN_PG     4'b0000          //no instruction prefix byte(s)
  `define INTR_PG     4'b0001          //interrupt acknowledge
  `define CB_PAGE     4'b0010          //CB instruction prefix
  `define DMA_PG      4'b0011          //dma acknowledge
  `define DD_PAGE     4'b0100          //DD instruction prefix
  `define FD_PAGE     4'b0101          //FD instruction prefix
  `define DDCB_PG     4'b0110          //DD-CB instruction prefix
  `define FDCB_PG     4'b0111          //FD-CB instruction prefix
  `define ED_PAGE     4'b1000          //ED instruction prefix
  `define DEC_MAIN    4'b0x0x          //main page or DD page or FD page
  `define DEC_ED      4'b1xxx          //ED page

  /*****************************************************************************************/
  /*                                                                                       */
  /* program counter register control: pc_sel                                              */
  /*                                                                                       */
  /*****************************************************************************************/
  `define PCCTL_IDX   2
  `define PC_NUL      3'b000           //No operation on PC
  `define PC_LD       3'b001           //PC loaded unconditionally
  `define PC_NILD     3'b011           //PC loaded if no interrupt, sample interrupt
  `define PC_INT      3'b100           //Sample interrupt/dma only
  `define PC_DMA      3'b110           //Sample dma only
  `define PC_NILD2    3'b111           //PC loaded if no latched interrupt

  /*****************************************************************************************/
  /*                                                                                       */
  /* address bus select: add_sel                                                           */
  /*                                                                                       */
  /*****************************************************************************************/
  `define ADCTL_IDX   4
  `define ADD_RSTVAL  5'b00000         //Pipeline register reset value
  `define ADD_PC      5'b00001         //Select address register from PC
  `define ADD_HL      5'b00010         //Select address register from HL
  `define ADD_SP      5'b00100         //Select address register from SP
  `define ADD_ALU     5'b01000         //Select address register from ALU
  `define ADD_ALU8    5'b10000         //Select address register from {8'h0, ALU[7:0]}

  `define AD_PC       0                //Address from PC
  `define AD_HL       1                //Address from HL
  `define AD_SP       2                //Address from SP
  `define AD_ALU      3                //Address from ALU
  `define AD_ALU8     4                //Address from {8'h0, ALU[7:0]}

  /*****************************************************************************************/
  /*                                                                                       */
  /* transaction type select: tran_sel                                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  `define TTYPE_IDX   5
  `define TRAN_RSTVAL 6'b000000        //Transaction type reset value
  `define TRAN_IAK    6'b000001        //Intack transaction
  `define TRAN_IDL    6'b000010        //Idle transaction
  `define TRAN_IF     6'b000100        //Instruction fetch transaction
  `define TRAN_IO     6'b001000        //I/O transaction
  `define TRAN_MEM    6'b010000        //Memory (data) transaction
  `define TRAN_STK    6'b100000        //Memory (stack) transaction

  `define TT_IAK      0                //Interrupt acknowledge transaction
  `define TT_IDL      1                //Idle transaction
  `define TT_IF       2                //Instruction fetch transaction
  `define TT_IO       3                //I/O transaction
  `define TT_MEM      4                //Memory (data) transaction
  `define TT_STK      5                //Memory (stack) transaction

  /*****************************************************************************************/
  /*                                                                                       */
  /* data output control: do_ctl - DO NOT MODIFY                                           */
  /*                                                                                       */
  /*****************************************************************************************/
  `define DO_IDX      2
  `define DO_NUL      3'b000           //No load
  `define DO_IO       3'b010           //Load i/o data from lsb
  `define DO_LSB      3'b100           //Load mem data from lsb
  `define DO_MSB      3'b101           //Load mem data from msb

  /*****************************************************************************************/
  /*                                                                                       */
  /* data input control: di_ctl - DO NOT MODIFY                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  `define DI_IDX      1
  `define DI_NUL      2'b00            //No load
  `define DI_DI0      2'b01            //Load din0
  `define DI_DI1      2'b10            //Load din1
  `define DI_DI10     2'b11            //Load both din0 and din1

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt enable control: ief_ctl - DO NOT MODIFY                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  `define IEF_IDX     2
  `define IEF_NUL     3'b000           //No load
  `define IEF_0       3'b010           //Load zero
  `define IEF_1       3'b011           //Load one
  `define IEF_NMI     3'b100           //ief2 <= ief1, ief1 <= 0
  `define IEF_RTN     3'b101           //ief1 <= ief2

  /*****************************************************************************************/
  /*                                                                                       */
  /* int mode control: imd_ctl - DO NOT MODIFY                                             */
  /*                                                                                       */
  /*****************************************************************************************/
  `define IMD_IDX     1
  `define IMD_NUL     2'b00            //No load
  `define IMD_0       2'b01            //Set interrupt mode 0
  `define IMD_1       2'b10            //Set interrupt mode 1
  `define IMD_2       2'b11            //Set interrupt mode 2

  /*****************************************************************************************/
  /*                                                                                       */
  /* half-carry flag control: hflg_ctl - DO NOT MODIFY                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  `define HFLG_IDX    1
  `define HFLG_NUL    2'b00            //No load
  `define HFLG_H      2'b01            //Load half-carry result
  `define HFLG_0      2'b10            //Load zero
  `define HFLG_1      2'b11            //Load one

  /*****************************************************************************************/
  /*                                                                                       */
  /* parity/overflow flag control: pflg_ctl                                                */
  /*                                                                                       */
  /*****************************************************************************************/
  `define PFLG_IDX    2
  `define PFLG_NUL    3'b000           //No load
  `define PFLG_V      3'b001           //Load overflow result
  `define PFLG_0      3'b010           //Load zero
  `define PFLG_1      3'b011           //Load one
  `define PFLG_P      3'b100           //Load parity result
  `define PFLG_B      3'b101           //Load block count zero result
  `define PFLG_F      3'b111           //Load ief

  /*****************************************************************************************/
  /*                                                                                       */
  /* negate flag control: nflg_ctl - DO NOT MODIFY                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  `define NFLG_IDX    1
  `define NFLG_NUL    2'b00            //No load
  `define NFLG_S      2'b01            //Load sign result
  `define NFLG_0      2'b10            //Load zero
  `define NFLG_1      2'b11            //Load one

  /*****************************************************************************************/
  /*                                                                                       */
  /* temporary flag control: tflg_ctl                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  `define TFLG_IDX    1
  `define TFLG_NUL    2'b00            //No load
  `define TFLG_Z      2'b01            //Load zero result
  `define TFLG_1      2'b10            //Load one result (blk out)
  `define TFLG_B      2'b11            //Load blk cp result

  /*****************************************************************************************/
  /*                                                                                       */
  /* write register control: wr_sel - unencoded                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  `define WREG_IDX 16
  `define WREG_BB    17'b11000000000000000       //Select B to write
  `define WREG_BC    17'b11100000000000000       //Select BC to write
  `define WREG_CC    17'b10100000000000000       //Select C to write
  `define WREG_DD    17'b10010000000000000       //Select D to write
  `define WREG_DE    17'b10011000000000000       //Select DE to write
  `define WREG_EE    17'b10001000000000000       //Select E to write
  `define WREG_HH    17'b10000100000000000       //Select H to write
  `define WREG_HL    17'b10000110000000000       //Select HL to write
  `define WREG_LL    17'b10000010000000000       //Select L to write
  `define WREG_DEHL  17'b10011110000000000       //Select DEHL to write (ex case)
  `define WREG_AA    17'b10000001000000000       //Select A to write
  `define WREG_AF    17'b10000001100000000       //Select A and F to write
  `define WREG_FF    17'b10000000100000000       //Select F to write
  `define WREG_SP    17'b10000000010000000       //Select SP to write
  `define WREG_TMP   17'b10000000001000000       //Select TMP register to write
  `define WREG_IXH   17'b10000000000100000       //Select IXH to write
  `define WREG_IX    17'b10000000000110000       //Select IX to write
  `define WREG_IXL   17'b10000000000010000       //Select IXL to write
  `define WREG_IYH   17'b10000000000001000       //Select IYH to write
  `define WREG_IY    17'b10000000000001100       //Select IY to write
  `define WREG_IYL   17'b10000000000000100       //Select IYL to write
  `define WREG_II    17'b10000000000000010       //Select I register to write
  `define WREG_RR    17'b10000000000000001       //Select R register to write
  `define WREG_NUL   17'b00000000000000000       //No register write

  `define WR_REG     16                //register write
  `define WR_BB      15                //BB register index
  `define WR_CC      14                //CC register index
  `define WR_DD      13                //DD register index
  `define WR_EE      12                //EE register index
  `define WR_HH      11                //HH register index
  `define WR_LL      10                //LL register index
  `define WR_AA       9                //AA register index
  `define WR_FF       8                //FF register index
  `define WR_SP       7                //SP register index
  `define WR_TMP      6                //TMP register index
  `define WR_IXH      5                //IXH register index
  `define WR_IXL      4                //IXL register index
  `define WR_IYH      3                //IYH register index
  `define WR_IYL      2                //IYL register index
  `define WR_II       1                //II register index
  `define WR_RR       0                //RR register index

  /*****************************************************************************************/
  /*                                                                                       */
  /* ALU input A control: alua_sel                                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  `define ALUA_IDX 14
  `define ALUA_RSTVAL 15'h0000         //Reset value for pipeline controls
  `define ALUA_ZER    15'h0000         //Select 16'h0000 (default)
  `define ALUA_ONE    15'h0001         //Select 16'h0001
  `define ALUA_M1     15'h0002         //Select 16'hFFFF
  `define ALUA_M2     15'h0004         //Select 16'hFFFE
  `define ALUA_HL     15'h0008         //Select HL register
  `define ALUA_IX     15'h0010         //Select IX register
  `define ALUA_IY     15'h0020         //Select IY register
  `define ALUA_PC     15'h0040         //Select PC register
  `define ALUA_AA     15'h0080         //Select A register
  `define ALUA_BIT    15'h0100         //Select bit select constant
  `define ALUA_DAA    15'h0200         //Select decimal adjust constant
  `define ALUA_II     15'h0400         //Select I register
  `define ALUA_RR     15'h0800         //Select R register
  `define ALUA_INT    15'h1000         //Select interrupt address
  `define ALUA_TMP    15'h2000         //Select TMP register
  `define ALUA_RST    15'h4000         //Select restart address

  `define AA_ONE       0               //alua one
  `define AA_M1        1               //alua -1
  `define AA_M2        2               //alua -2
  `define AA_HL        3               //alua hl
  `define AA_IX        4               //alua ix
  `define AA_IY        5               //alua iy
  `define AA_PC        6               //alua pc
  `define AA_AA        7               //alua aa
  `define AA_BIT       8               //alua bit
  `define AA_DAA       9               //alua daa
  `define AA_II       10               //alua ii
  `define AA_RR       11               //alua rr
  `define AA_INT      12               //alua interrupt
  `define AA_TMP      13               //alua tmp
  `define AA_RST      14               //alua restart

  /*****************************************************************************************/
  /*                                                                                       */
  /* ALU input B control: alub_sel                                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  `define ALUB_IDX 12
  `define ALUB_RSTVAL 13'h1000         //Reset value for pipeline controls
  `define ALUB_AF     13'h1002         //Select A and F registers
  `define ALUB_AA     13'h1003         //Select A register
  `define ALUB_BC     13'h0004         //Select BC register
  `define ALUB_BB     13'h0005         //Select B register
  `define ALUB_CC     13'h0004         //Select C register
  `define ALUB_DE     13'h0008         //Select DE register
  `define ALUB_DD     13'h0009         //Select D register
  `define ALUB_EE     13'h0008         //Select E register
  `define ALUB_HL     13'h0010         //Select HL register
  `define ALUB_HH     13'h0011         //Select H register
  `define ALUB_LL     13'h0010         //Select L register
  `define ALUB_IX     13'h0020         //Select IX register
  `define ALUB_IXH    13'h0021         //Select IX register high byte
  `define ALUB_IXL    13'h0020         //Select IX register low byte
  `define ALUB_IY     13'h0040         //Select IY register
  `define ALUB_IYH    13'h0041         //Select IY register high byte
  `define ALUB_IYL    13'h0040         //Select IY register low byte
  `define ALUB_SP     13'h0080         //Select SP register
  `define ALUB_SPH    13'h0081         //Select SP register high byte
  `define ALUB_DIN    13'h0100         //Select data input register
  `define ALUB_DINH   13'h0101         //Select data input register high byte
  `define ALUB_IO     13'h0200         //Select i/o address
  `define ALUB_TMP    13'h0400         //Select TMP register
  `define ALUB_TMPH   13'h0401         //Select TMP register high byte
  `define ALUB_PC     13'h1800         //Select PC register
  `define ALUB_PCH    13'h1801         //Select PC register high byte

  `define AB_SHR      0                //alub shift right
  `define AB_AF       1                //alub af
  `define AB_BC       2                //alub bc
  `define AB_DE       3                //alub de
  `define AB_HL       4                //alub hl
  `define AB_IX       5                //alub ix
  `define AB_IY       6                //alub iy
  `define AB_SP       7                //alub sp
  `define AB_DIN      8                //alub din
  `define AB_IO       9                //alub io
  `define AB_TMP      10               //alub tmp
  `define AB_PC       11               //alub pc
  `define AB_ADR      12               //alub address pc

  /*****************************************************************************************/
  /*                                                                                       */
  /* ALU operation control: aluop_sel - 2 MSBs fixed for unit sel                          */
  /*                                                                                       */
  /*****************************************************************************************/
  `define ALUOP_IDX 7
  `define ALUOP_RSTVAL 8'b00000000     //Reset Value for pipeline controls
  `define ALUOP_ADD    8'b01000000     //ALU math: add
  `define ALUOP_BADD   8'b01000001     //ALU math: byte add
  `define ALUOP_BDEC   8'b01000011     //ALU math: byte add (decrement)
  `define ALUOP_ADS    8'b01000100     //ALU math: add signed byte
  `define ALUOP_DAA    8'b01000101     //ALU math: byte add (daa)
  `define ALUOP_ADC    8'b01001000     //ALU math: add with carry
  `define ALUOP_BADC   8'b01001001     //ALU math: byte add with carry
  `define ALUOP_SUB    8'b01010000     //ALU math: subtract
  `define ALUOP_BSUB   8'b01010001     //ALU math: subtract
  `define ALUOP_SBC    8'b01100000     //ALU math: subtract with carry
  `define ALUOP_BSBC   8'b01100001     //ALU math: byte subtract with carry

  `define ALUOP_PASS   8'b00000000     //ALU logic: pass b bus
  `define ALUOP_BAND   8'b00000011     //ALU logic: byte and
  `define ALUOP_BOR    8'b00000101     //ALU logic: byte or
  `define ALUOP_BXOR   8'b00001001     //ALU logic: byte or
  `define ALUOP_CCF    8'b00010000     //ALU logic: complement carry
  `define ALUOP_SCF    8'b00010010     //ALU logic: set carry
  `define ALUOP_RLD1   8'b00011000     //ALU logic: rld first step
  `define ALUOP_RLD2   8'b00011010     //ALU logic: rld second step
  `define ALUOP_RRD1   8'b00011100     //ALU logic: rrd first step
  `define ALUOP_RRD2   8'b00011110     //ALU logic: rrd second step
  `define ALUOP_APAS   8'b00100000     //ALU logic: pass a bus

  `define ALUOP_RL     8'b10000000     //ALU shft: rotate left
  `define ALUOP_RLA    8'b10000001     //ALU shft: rotate left acc
  `define ALUOP_RLC    8'b10000010     //ALU shft: rotate left circular
  `define ALUOP_RLCA   8'b10000011     //ALU shft: rotate left circular acc
  `define ALUOP_RR     8'b10000100     //ALU shft: rotate right
  `define ALUOP_RRA    8'b10000101     //ALU shft: rotate right acc
  `define ALUOP_RRC    8'b10001000     //ALU shft: rotate right circular
  `define ALUOP_RRCA   8'b10001001     //ALU shft: rotate right circular acc
  `define ALUOP_SLA    8'b10010000     //ALU shft: shift left arithmetic
  `define ALUOP_SLL    8'b10011000     //ALU shft: shift left logical (x = (x << 1) | 1)
  `define ALUOP_SRL    8'b10100000     //ALU shft: shift right logical
  `define ALUOP_SRA    8'b10101000     //ALU shft: shift right arithmetic

  `define ALUOP_MLT    8'b11000000     //ALU mult: 8 bit multiplication
  /*****************************************************************************************/
  /*                                                                                       */
  /* ALU operation control: 6 encoded                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  `define AOP_IDX 5
  `define AOP_ADD      6'b000000       //ALU math: add
  `define AOP_BADD     6'b000001       //ALU math: byte add
  `define AOP_BDEC     6'b000011       //ALU math: byte add (decrement)
  `define AOP_ADS      6'b000100       //ALU math: add signed byte
  `define AOP_DAA      6'b000101       //ALU math: byte add (daa)
  `define AOP_ADC      6'b001000       //ALU math: add with carry
  `define AOP_BADC     6'b001001       //ALU math: byte add with carry
  `define AOP_SUB      6'b010000       //ALU math: subtract
  `define AOP_BSUB     6'b010001       //ALU math: subtract
  `define AOP_SBC      6'b100000       //ALU math: subtract with carry
  `define AOP_BSBC     6'b100001       //ALU math: byte subtract with carry

  `define AOP_PASS     6'b000000       //ALU logic: pass b bus
  `define AOP_BAND     6'b000011       //ALU logic: byte and
  `define AOP_BOR      6'b000101       //ALU logic: byte or
  `define AOP_BXOR     6'b001001       //ALU logic: byte or
  `define AOP_CCF      6'b010000       //ALU logic: complement carry
  `define AOP_SCF      6'b010010       //ALU logic: set carry
  `define AOP_RLD1     6'b011000       //ALU logic: rld first step
  `define AOP_RLD2     6'b011010       //ALU logic: rld second step
  `define AOP_RRD1     6'b011100       //ALU logic: rrd first step
  `define AOP_RRD2     6'b011110       //ALU logic: rrd second step
  `define AOP_APAS     6'b100000       //ALU logic: pass a bus

  `define AOP_RL       6'b000000       //ALU shft: rotate left
  `define AOP_RLA      6'b000001       //ALU shft: rotate left acc
  `define AOP_RLC      6'b000010       //ALU shft: rotate left circular
  `define AOP_RLCA     6'b000011       //ALU shft: rotate left circular acc
  `define AOP_RR       6'b000100       //ALU shft: rotate right
  `define AOP_RRA      6'b000101       //ALU shft: rotate right acc
  `define AOP_RRC      6'b001000       //ALU shft: rotate right circular
  `define AOP_RRCA     6'b001001       //ALU shft: rotate right circular acc
  `define AOP_SLA      6'b010000       //ALU shft: shift left arithmetic
  `define AOP_SLL      6'b011000       //ALU shft: shift left logical
  `define AOP_SRL      6'b100000       //ALU shft: shift right logical
  `define AOP_SRA      6'b101000       //ALU shft: shift right arithmetic

  `define AOP_MLT      6'b000000       //ALU mult: 8 bit multiplication 
  /*****************************************************************************************/
  /*                                                                                       */
  /* machine state - pseudo-one-hot                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  `define STATE_IDX 31
  `define sRST   32'b00000000000000000000000000000000   //reset
  `define sDEC1  32'b00000000000000000000000000000011   //decode 1st opcode
  `define sIF2B  32'b00000000000000000000000000000101   //fetch 2nd opcode (2)
  `define sDEC2  32'b00000000000000000000000000001001   //decode 2nd opcode
  `define sOF1B  32'b00000000000000000000000000010001   //fetch 1st operand (2)
  `define sOF2A  32'b00000000000000000000000000100001   //fetch 2nd operand (1)
  `define sOF2B  32'b00000000000000000000000001000001   //fetch 2nd operand (2)
  `define sIF3A  32'b00000000000000000000000010000001   //fetch 3rd opcode (1)
  `define sIF3B  32'b00000000000000000000000100000001   //fetch 3rd opcode (2)
  `define sADR1  32'b00000000000000000000001000000001   //address calculate (1)
  `define sADR2  32'b00000000000000000000010000000001   //address calculate (2)
  `define sRD1A  32'b00000000000000000000100000000001   //read 1st operand (1)
  `define sRD1B  32'b00000000000000000001000000000001   //read 1st operand (2)
  `define sRD2A  32'b00000000000000000010000000000001   //read 2nd operand (1)
  `define sRD2B  32'b00000000000000000100000000000001   //read 2nd operand (2)
  `define sWR1A  32'b00000000000000001000000000000001   //write 1st operand (1)
  `define sWR1B  32'b00000000000000010000000000000001   //write 1st operand (2)
  `define sWR2A  32'b00000000000000100000000000000001   //write 2nd operand (1)
  `define sWR2B  32'b00000000000001000000000000000001   //write 2nd operand (2)
  `define sBLK1  32'b00000000000010000000000000000001   //block instruction (1)
  `define sBLK2  32'b00000000000100000000000000000001   //block instruction (2)
  `define sPCA   32'b00000000001000000000000000000001   //PC adjust
  `define sPCO   32'b00000000010000000000000000000001   //PC output
  `define sIF1A  32'b00000000100000000000000000000001   //fetch 1st opcode (1)
  `define sIF1B  32'b00000001000000000000000000000001   //fetch 1st opcode (2)
  `define sINTA  32'b00000010000000000000000000000001   //interrupt acknowledge (1)
  `define sINTB  32'b00000100000000000000000000000001   //interrupt acknowledge (2)
  `define sHLTA  32'b00001000000000000000000000000001   //halt & sleep (1)
  `define sHLTB  32'b00010000000000000000000000000001   //halt & sleep (2)
  `define sDMA1  32'b00100000000000000000000000000001   //dma transfer (1)
  `define sDMA2  32'b01000000000000000000000000000001   //dma transfer (2)
  `define sRSTE  32'b10000000000000000000000000000001   //reset exit

  `define  RST   32'bxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx0   //reset
  `define  DEC1  32'bxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx11   //decode 1st opcode
  `define  IF2B  32'bxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1x1   //fetch 2nd opcode (2)
  `define  DEC2  32'bxxxxxxxxxxxxxxxxxxxxxxxxxxxx1xx1   //decode 2nd opcode
  `define  OF1B  32'bxxxxxxxxxxxxxxxxxxxxxxxxxxx1xxx1   //fetch 1st operand (2)
  `define  OF2A  32'bxxxxxxxxxxxxxxxxxxxxxxxxxx1xxxx1   //fetch 2nd operand (1)
  `define  OF2B  32'bxxxxxxxxxxxxxxxxxxxxxxxxx1xxxxx1   //fetch 2nd operand (2)
  `define  IF3A  32'bxxxxxxxxxxxxxxxxxxxxxxxx1xxxxxx1   //fetch 3rd opcode (1)
  `define  IF3B  32'bxxxxxxxxxxxxxxxxxxxxxxx1xxxxxxx1   //fetch 3rd opcode (2)
  `define  ADR1  32'bxxxxxxxxxxxxxxxxxxxxxx1xxxxxxxx1   //address calculate (1)
  `define  ADR2  32'bxxxxxxxxxxxxxxxxxxxxx1xxxxxxxxx1   //address calculate (2)
  `define  RD1A  32'bxxxxxxxxxxxxxxxxxxxx1xxxxxxxxxx1   //read 1st operand (1)
  `define  RD1B  32'bxxxxxxxxxxxxxxxxxxx1xxxxxxxxxxx1   //read 1st operand (2)
  `define  RD2A  32'bxxxxxxxxxxxxxxxxxx1xxxxxxxxxxxx1   //read 2nd operand (1)
  `define  RD2B  32'bxxxxxxxxxxxxxxxxx1xxxxxxxxxxxxx1   //read 2nd operand (2)
  `define  WR1A  32'bxxxxxxxxxxxxxxxx1xxxxxxxxxxxxxx1   //write 1st operand (1)
  `define  WR1B  32'bxxxxxxxxxxxxxxx1xxxxxxxxxxxxxxx1   //write 1st operand (2)
  `define  WR2A  32'bxxxxxxxxxxxxxx1xxxxxxxxxxxxxxxx1   //write 2nd operand (1)
  `define  WR2B  32'bxxxxxxxxxxxxx1xxxxxxxxxxxxxxxxx1   //write 2nd operand (2)
  `define  BLK1  32'bxxxxxxxxxxxx1xxxxxxxxxxxxxxxxxx1   //block instruction (1)
  `define  BLK2  32'bxxxxxxxxxxx1xxxxxxxxxxxxxxxxxxx1   //block instruction (2)
  `define  PCA   32'bxxxxxxxxxx1xxxxxxxxxxxxxxxxxxxx1   //PC adjust
  `define  PCO   32'bxxxxxxxxx1xxxxxxxxxxxxxxxxxxxxx1   //PC output
  `define  IF1A  32'bxxxxxxxx1xxxxxxxxxxxxxxxxxxxxxx1   //fetch 1st opcode (1)
  `define  IF1B  32'bxxxxxxx1xxxxxxxxxxxxxxxxxxxxxxx1   //fetch 1st opcode (2)
  `define  INTA  32'bxxxxxx1xxxxxxxxxxxxxxxxxxxxxxxx1   //interrupt acknowledge (1)
  `define  INTB  32'bxxxxx1xxxxxxxxxxxxxxxxxxxxxxxxx1   //interrupt acknowledge (2)
  `define  HLTA  32'bxxxx1xxxxxxxxxxxxxxxxxxxxxxxxxx1   //halt & sleep (1)
  `define  HLTB  32'bxxx1xxxxxxxxxxxxxxxxxxxxxxxxxxx1   //halt & sleep (2)
  `define  DMA1  32'bxx1xxxxxxxxxxxxxxxxxxxxxxxxxxxx1   //dma transfer (1)
  `define  DMA2  32'bx1xxxxxxxxxxxxxxxxxxxxxxxxxxxxx1   //dma transfer (2)
  `define  RSTE  32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1   //reset exit









/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** control module                                                   Rev  0.0  06/18/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module control (add_sel, alua_sel, alub_sel, aluop_sel, cflg_en, di_ctl, do_ctl, ex_af_pls,
                ex_bank_pls, ex_dehl_inst, halt_nxt, hflg_ctl, ief_ctl, if_frst, inta_frst,
                imd_ctl, ld_dmaa, ld_inst, ld_inta, ld_page, ld_wait, nflg_ctl, output_inh,
                page_sel, pc_sel, pflg_ctl, rd_frst, rd_nxt, reti_nxt, rreg_en, sflg_en, state_nxt,
                tflg_ctl, tran_sel, wr_addr, wr_frst, zflg_en, carry_bit, dmar_reg, inst_reg,
                intr_reg, page_reg, par_bit, sign_bit, state_reg, tflg_reg, vector_int,
                xhlt_reg, zero_bit, int_req, opcode_pair, opcode_prefix);

  // N4a: 4 registered one-hot 2-bit opcode fields.
  input  [15:0] opcode_pair;
  input   [3:0] opcode_prefix; // N4b raw CB/DD/ED/FD one-hot
  input         carry_bit;     /* carry flag                                               */
  input         dmar_reg;      /* latched dma request                                      */
  input         intr_reg;      /* latched interrupt request                                */
  input         int_req;       /* interrupt request (for SLP)                              */
  input         par_bit;       /* parity flag                                              */
  input         sign_bit;      /* sign flag                                                */
  input         tflg_reg;      /* temporary flag                                           */
  input         vector_int;    /* int vector enable                                        */
  input         xhlt_reg;      /* halt exit                                                */
  input         zero_bit;      /* zero flag                                                */
  input   [3:0] page_reg;      /* instruction decode "page"                                */
  input   [7:0] inst_reg;      /* instruction register                                     */
  input   [`STATE_IDX:0] state_reg;     /* current processor state                         */
  output        cflg_en;       /* carry flag control                                       */
  output        ex_af_pls;     /* exchange af,af'                                          */
  output        ex_bank_pls;   /* exchange register bank                                   */
  output        ex_dehl_inst;  /* exchange de,hl                                           */
  output        halt_nxt;      /* halt cycle next                                          */
  output        if_frst;       /* ifetch first cycle                                       */
  output        inta_frst;     /* intack first cycle                                       */
  output        ld_dmaa;       /* load dma request                                         */
  output        ld_inst;       /* load instruction register                                */
  output        ld_inta;       /* load interrupt request                                   */
  output        ld_page;       /* load page register                                       */
  output        ld_wait;       /* load wait request                                        */
  output        output_inh;    /* disable cpu outputs                                      */
  output        rd_frst;       /* read first cycle                                         */
  output        rd_nxt;        /* read cycle identifier                                    */
  output        reti_nxt;      /* reti identifier                                          */
  output        rreg_en;       /* update refresh register                                  */
  output        sflg_en;       /* sign flag control                                        */
  output        wr_frst;       /* write first cycle                                        */
  output        zflg_en;       /* zero flag control                                        */
  output  [3:0] page_sel;      /* instruction decode "page" control                        */
  output [`ADCTL_IDX:0] add_sel;     /* address output mux control                         */
  output  [`ALUA_IDX:0] alua_sel;    /* alu input a mux control                            */
  output  [`ALUB_IDX:0] alub_sel;    /* alu input b mux control                            */
  output [`ALUOP_IDX:0] aluop_sel;   /* alu operation control                              */
  output    [`DI_IDX:0] di_ctl;      /* data input control                                 */
  output    [`DO_IDX:0] do_ctl;      /* data output control                                */
  output  [`HFLG_IDX:0] hflg_ctl;    /* half-carry flag control                            */
  output   [`IEF_IDX:0] ief_ctl;     /* interrupt enable control                           */
  output   [`IMD_IDX:0] imd_ctl;     /* interrupt mode control                             */
  output  [`NFLG_IDX:0] nflg_ctl;    /* negate flag control                                */
  output [`PCCTL_IDX:0] pc_sel;      /* program counter source control                     */
  output  [`PFLG_IDX:0] pflg_ctl;    /* parity/overflow flag control                       */
  output [`STATE_IDX:0] state_nxt;   /* next processor state                               */
  output  [`TFLG_IDX:0] tflg_ctl;    /* temp flag control                                  */
  output [`TTYPE_IDX:0] tran_sel;    /* transaction type select                            */
  output  [`WREG_IDX:0] wr_addr;     /* register write address bus                         */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  reg           cflg_en;                                   /* carry flag control           */
  reg           ex_af_pls;                                 /* exchange af,af'              */
  reg           ex_bank_pls;                               /* exchange register bank       */
  reg           ex_dehl_inst;                              /* exchange de,hl               */
  reg           halt_nxt;                                  /* halt transaction             */
  reg           if_frst;                                   /* first clock if ifetch        */
  reg           inta_frst;                                 /* first clock of intack        */
  reg           ld_inst;                                   /* load instruction register    */
  reg           ld_inta;                                   /* sample latched int           */
  reg           ld_dmaa;                                   /* sample latched dma           */
  reg           ld_page;                                   /* load page register           */
  reg           ld_wait;                                   /* sample wait input            */
  reg           output_inh;                                /* disable cpu outputs          */
  reg           rd_frst;                                   /* first clock of read          */
  reg           rd_nxt;                                    /* read trans next              */
  reg           reti_nxt;                                  /* reti trans next              */
`ifdef RREG_EMU
  reg           rreg_en;                                   /* update refresh register      */
`endif
  reg           sflg_en;                                   /* sign flag control            */
  reg           wr_frst;                                   /* first clock of write         */
  reg           zflg_en;                                   /* zero flag control            */
  reg     [3:0] page_sel;                                  /* inst decode page control     */
  reg   [`ADCTL_IDX:0] add_sel;                            /* address output mux control   */
  reg    [`ALUA_IDX:0] alua_sel;                           /* alu input a mux control      */
  reg    [`ALUB_IDX:0] alub_sel;                           /* alu input b mux control      */
  reg   [`ALUOP_IDX:0] aluop_sel;                          /* alu operation control        */
  reg      [`DI_IDX:0] di_ctl;                             /* data input control           */
  reg      [`DO_IDX:0] do_ctl;                             /* data output control          */
  reg    [`HFLG_IDX:0] hflg_ctl;                           /* half-carry flag control      */
  reg     [`IEF_IDX:0] ief_ctl;                            /* interrupt enable control     */
  reg     [`IMD_IDX:0] imd_ctl;                            /* interrupt mode control       */
  reg    [`NFLG_IDX:0] nflg_ctl;                           /* negate flag control          */
  reg   [`PCCTL_IDX:0] pc_sel;                             /* pc source control            */
  reg    [`PFLG_IDX:0] pflg_ctl;                           /* parity/overflow flag control */
  reg   [`STATE_IDX:0] state_nxt;                          /* machine state                */
  reg    [`TFLG_IDX:0] tflg_ctl;                           /* temp flag control            */
  reg   [`TTYPE_IDX:0] tran_sel;                           /* transaction type             */
  reg    [`WREG_IDX:0] wr_addr;                            /* register write address bus   */
  
  /*****************************************************************************************/
  /*                                                                                       */
  /* refresh register control                                                              */
  /*                                                                                       */
  /*****************************************************************************************/
`ifdef RREG_EMU
  always @ (inst_reg or page_reg or state_reg or dmar_reg) begin
    casex (state_reg) //sysnopsys parallel_case
      `IF1B,
      `IF2B,
      `IF3B:                rreg_en = 1'b1;
      `WR1B,
      `WR2B: begin
        casex ({page_reg, inst_reg}) //sysnopsys parallel_case
          12'b1xxx10111001,
          12'b1xxx10110001,
          12'b1xxx10111010,
          12'b1xxx10110010,
          12'b1xxx10111000,
          12'b1xxx10110000,
          12'b1xxx10111011,
          12'b1xxx10110011,
          12'b0001xxxxxxxx: rreg_en = 1'b1;
          default:          rreg_en = 1'b0;
        endcase
      end
      default:              rreg_en = 1'b0;
    endcase
  end
`endif

  /*****************************************************************************************/
  /*                                                                                       */
  /* exchange instruction control                                                          */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg)
      `IF1B: begin
        case ({page_reg, inst_reg})
          12'b000000001000: ex_af_pls = 1'b1;
          default:          ex_af_pls = 1'b0;
          endcase
        end
      default:              ex_af_pls = 1'b0;
      endcase
    end

  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg)
      `IF1B: begin
        case ({page_reg, inst_reg})
          12'b000011011001: ex_bank_pls = 1'b1;
          default:          ex_bank_pls = 1'b0;
          endcase
        end
      default:              ex_bank_pls = 1'b0;
      endcase
    end

  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg)
      `DEC1: begin
        case (inst_reg)
          8'b11101011:      ex_dehl_inst = 1'b1;
          default:          ex_dehl_inst = 1'b0;
          endcase
        end
      default:              ex_dehl_inst = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt control                                                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg)
      `IF1B: begin
        casex ({page_reg, inst_reg})
          12'b000011110011: ief_ctl = `IEF_0;
          12'b000011111011: ief_ctl = `IEF_1;
          12'b0001xxxxxxxx: ief_ctl = `IEF_NMI;
          12'b1xxx01000101: ief_ctl = `IEF_RTN;
          default:          ief_ctl = `IEF_NUL;
          endcase
        end
      default:              ief_ctl = `IEF_NUL;
      endcase
    end

  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg)
      `IF1B: begin
        casex ({page_reg, inst_reg})
          12'b1xxx01000110: imd_ctl = `IMD_0;
          12'b1xxx01010110: imd_ctl = `IMD_1;
          12'b1xxx01011110: imd_ctl = `IMD_2;
          default:          imd_ctl = `IMD_NUL;
          endcase
        end
      default:              imd_ctl = `IMD_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* identifiers to create timing signals                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1,
      `DEC2,
      `OF2A,
      `IF3A,
      `IF1A:                if_frst = 1'b1;
      default:              if_frst = 1'b0;
      endcase
    end

  always @ (state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `INTA,
      `RSTE:                inta_frst = 1'b1;
      default:              inta_frst = 1'b0;
      endcase
    end

  always @ (inst_reg or page_reg or state_nxt) begin
    casex (state_nxt) //synopsys parallel_case
      `RD1A,
      `RD2A:                rd_nxt = 1'b1;
      default:              rd_nxt = 1'b0;
      endcase
    end

  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `RD1A,
      `RD2A:                rd_frst = 1'b1;
      default:              rd_frst = 1'b0;
      endcase
    end

  always @ (state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `WR1A,
      `WR2A:                wr_frst = 1'b1;
      default:              wr_frst = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* wait sample                                                                           */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_prefix or opcode_pair or inst_reg or page_reg or state_reg or carry_bit or par_bit or
            sign_bit or zero_bit) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1: begin
        casex ({inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          28'bxxxxxxxxxxx1xxx1xxx1x1xxxxxx,
          28'bxxxxxxxxxxx1xxx1x1xxx1xxxxxx,
          28'bxxxxxxxxxxx1xx1xxxx1x1xxxxxx,
          28'bxxxxxxxxxxx1xx1xx1xxx1xxxxxx,
          28'bxxxxxxxxxxx11xxxxx1xxxx1xxxx,
          28'bxxxxxxxxxxx11xxxxx1xxx1xxxxx,
          28'bxxxxxxxxxx1x1xxxxxx1xxxxxxxx,
          28'bxxxxxx0xxx1x1xxxxx1xxxxxxxxx,
          28'bxxxxxxxxxx1x1xxxxx1x1xxxxxxx,
          28'bxx0xx1xxxx1xxxxxxxxxx1xxxxxx,
          28'bxxxxx1xxxx1xx1xxxxxxx1xxxxxx,
          28'bxxxxxxxxxx1x1xxx1xxxx1xxxxxx,
          28'bxxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          28'bxxxxxxxxx1xxxxx11xxxx1xxxxxx,
          28'bxxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          28'bxxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          28'bxxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          28'bxxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          28'bxxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          28'bxxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          28'bxxxxxxxx1xxxxxx1x1xxxx1xxxxx,
          28'bxxxxxxxx1xxxx1xxxxx11xxxxxxx,
          28'bxxxxxxxx1xxxxxxxxxx1xx1xxxxx,
          28'bxxxxxxxx1xxxxxxxxx1xxx1xxxxx,
          28'bxxxxx1xx1xxxxxxxxxxx1xxxxxxx,
          28'bxxxxxxxxxx1x1xxxxx1xx1xxxxxx,
          28'bxxxxxxxx1xxxx1xxx1xxxx1xxxxx:      ld_wait = 1'b0;
          28'bxxxxxxxx1xxxxxx1xxx1xxx1xxxx:      ld_wait =   zero_bit;
          28'bxxxxxxxx1xxxxxx1x1xxxxx1xxxx:      ld_wait =  !zero_bit;
          28'bxxxxxxxx1xxxxx1xxxx1xxx1xxxx:      ld_wait =  carry_bit;
          28'bxxxxxxxx1xxxxx1xx1xxxxx1xxxx:      ld_wait = !carry_bit;
          28'bxxxxxxxx1xxxx1xxxxx1xxx1xxxx:      ld_wait =    par_bit;
          28'bxxxxxxxx1xxxx1xxx1xxxxx1xxxx:      ld_wait =   !par_bit;
          28'bxxxxxxxx1xxx1xxxxxx1xxx1xxxx:      ld_wait =   sign_bit;
          28'bxxxxxxxx1xxx1xxxx1xxxxx1xxxx:      ld_wait =  !sign_bit;
          default:          ld_wait = 1'b1;
          endcase
        end
      `DEC2: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0010xxxxx1xxxxxxxxxxxxxxx1xxxxxx,
          32'b010xxxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b010xxxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b010xxxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxx11xxxx1xxxxxxxxxxxxxxxx, //ld (hl),rr; ld (hl),ii; ld rr,(hl); ld ii,(hl)
          32'b1xxxxxxxx1xxxx1xxxx1xxxxxx1xxxxx,
          32'b1xxxxxxxx1xxxx1xx1xxxxxx1xxxxxxx,
          32'b1xxxxxxxx00xxx1xxxxxxxxxxxxxxxxx,
          32'b1xxxxxxxxxxxxx1x1xxxxx1xx1xxxxxx, //slp
          32'b1xxxxx0xx01xx1xxxxxxxxxxxxxxxxxx, //indm,indmr,inim,inimr, otdm,otdmr,otim,otimr
          32'b1xxxxx1xx0xxx1xxxxxxxxxxxxxxxxxx,
          32'b1xxxxxxxx1xxx1xxxxxxxxxxxxx1xxxx, //ind2,ind2r,ini2,ini2r, outd2,otd2r,outi2,oti2r
          32'b1xxxxxxxx01x1xxxxxx1xxxxxxxxxxxx, //indrx,inirx, otdrx,otirx
          32'b010xxxxxxxxx1xxxx1xxx1xxxx1xxxxx: ld_wait = 1'b0;
          default:          ld_wait = 1'b1;
          endcase
        end
      `OF2A,
      `IF3A,
      `RD1A,
      `RD2A,
      `WR1A,
      `WR2A,
      `IF1A,
      `INTA:                ld_wait = 1'b1;
      default:              ld_wait = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* instruction register and page register control                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `IF2B,
      `IF3B,
      `IF1B:                ld_inst = 1'b1;
      default:              ld_inst = 1'b0;
      endcase
    end

  always @ (opcode_prefix or page_reg or state_reg) begin
    casex (state_reg)
      `DEC1: begin
        case (opcode_prefix)
          4'b0001:          page_sel = `CB_PAGE;
          4'b0010:          page_sel = `DD_PAGE;
          4'b0100:          page_sel = `ED_PAGE;
          4'b1000:          page_sel = `FD_PAGE;
          default:          page_sel = `MAIN_PG;
          endcase
        end
      `DEC2: begin
        casex ({page_reg, opcode_prefix})
          8'bx100xxx1:     page_sel = `DDCB_PG;
          8'bx101xxx1:     page_sel = `FDCB_PG;
          default:          page_sel = `MAIN_PG;
          endcase
        end
      `INTA:                page_sel = `INTR_PG;
      `DMA1:                page_sel = `DMA_PG;
      default:              page_sel = `MAIN_PG;
      endcase
    end

  always @ (opcode_prefix or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1:                ld_page = 1'b1;
      `DEC2: begin
        casex ({page_reg, opcode_prefix})
          8'bx10xxxx1:      ld_page = 1'b1;
          default:          ld_page = 1'b0;
          endcase
        end
      `INTA,
      `DMA1:                ld_page = 1'b1;
      default:              ld_page = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  next state control                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_prefix or opcode_pair or inst_reg or page_reg or state_reg or carry_bit or dmar_reg or intr_reg or
            par_bit or sign_bit or tflg_reg or vector_int or xhlt_reg or zero_bit or int_req) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1: begin
        casex ({inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          28'bxxxxxxxxxxx1xxx1xxx1x1xxxxxx,
          28'bxxxxxxxxxxx1xxx1x1xxx1xxxxxx,
          28'bxxxxxxxxxxx1xx1xxxx1x1xxxxxx,
          28'bxxxxxxxxxxx1xx1xx1xxx1xxxxxx,
          28'bxxxxxxxxxxx11xxxxx1xxxx1xxxx,
          28'bxxxxxxxxxxx11xxxxx1xxx1xxxxx,
          28'bxxxxxxxxxx1x1xxxxxx1xxxxxxxx,
          28'bxxxxxx0xxx1x1xxxxx1xxxxxxxxx,
          28'bxxxxxxxxxx1x1xxxxx1x1xxxxxxx,
          28'bxx0xx1xxxx1xxxxxxxxxx1xxxxxx,
          28'bxxxxx1xxxx1xx1xxxxxxx1xxxxxx,
          28'bxxxxxxxxxx1x1xxx1xxxx1xxxxxx,
          28'bxxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          28'bxxxxxxxxx1xxxxx11xxxx1xxxxxx,
          28'bxxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          28'bxxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          28'bxxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          28'bxxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          28'bxxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          28'bxxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          28'bxxxxxxxx1xxxxxx1x1xxxx1xxxxx,
          28'bxxxxxxxx1xxxx1xxxxx11xxxxxxx,
          28'bxxxxxxxx1xxxxxxxxxx1xx1xxxxx,
          28'bxxxxxxxx1xxxxxxxxx1xxx1xxxxx,
          28'bxxxxx1xx1xxxxxxxxxxx1xxxxxxx:      state_nxt = `sADR2;
          28'bxxxxxxxx1xxxxxx1xxx1xxx1xxxx:      state_nxt = ( !zero_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxx1xxxxxx1x1xxxxx1xxxx:      state_nxt = (  zero_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxx1xxxxx1xxxx1xxx1xxxx:      state_nxt = (!carry_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxx1xxxxx1xx1xxxxx1xxxx:      state_nxt = ( carry_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxx1xxxx1xxxxx1xxx1xxxx:      state_nxt = (  !par_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxx1xxxx1xxx1xxxxx1xxxx:      state_nxt = (   par_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxx1xxx1xxxxxx1xxx1xxxx:      state_nxt = ( !sign_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxx1xxx1xxxx1xxxxx1xxxx:      state_nxt = (  sign_bit) ? `sADR2 : `sIF1B;
          28'bxxxxxxxxxxxxxxxxxxxxxxxxxxx1,
          28'bxxxxxxxxxxxxxxxxxxxxxxxxxx1x,
          28'bxxxxxxxxxxxxxxxxxxxxxxxxx1xx,
          28'bxxxxxxxxxxxxxxxxxxxxxxxx1xxx:      state_nxt = `sIF2B;
          28'bxxxxxxxxxxx1xx1xxxx1xxx1xxxx,
          28'bxxxxxxxxxxx1xx1xx1xxxxx1xxxx,
          28'bxxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          28'bxxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          28'bxxxxxxxxxxx11xxxxxx1x1xxxxxx,
          28'bxxxxxxxxxxx11xxxx1xxx1xxxxxx,
          28'bxx1xx0xxxxx1xxxxxxxxxxx1xxxx,
          28'bxxxxxxxxxxx1xxxxxxx1xx1xxxxx,
          28'bxxxxx1xxxxx1xxxxxxxxx1xxxxxx,
          28'bxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          28'bxxxxxxxx1xxxxxx1xx1xx1xxxxxx,
          28'bxxxxxxxx1xxxxxx11xxxxx1xxxxx,
          28'bxxxxxxxx1xxxxxx11xxxx1xxxxxx,
          28'bxxxxxxxx1xxxxx1xxxx11xxxxxxx,
          28'bxxxxxxxx1xxxxx1xxx1xx1xxxxxx,
          28'bxxxxxxxx1xxxxx1xx1xx1xxxxxxx,
          28'bxxxxxxxx1xxxxx1x1xxxx1xxxxxx,
          28'bxxxxxxxx1xxxx1xxxx1xx1xxxxxx,
          28'bxxxxxxxx1xxxx1xx1xxxx1xxxxxx,
          28'bxxxxxxxx1xxx1xxxxx1xx1xxxxxx,
          28'bxxxxxxxx1xxx1xxx1xxxx1xxxxxx,
          28'bxxxxx0xx1xxxxxxxxxxxx1xxxxxx,
          28'bxxxxx1xx1xxxxxxxxxxxxxx1xxxx:      state_nxt = `sOF1B;
          28'bxxxxxxxxxx1x1xxxxx1xx1xxxxxx,
          28'bxxxxxxxx1xxxx1xxx1xxxx1xxxxx:      state_nxt = `sPCO;
          default:          state_nxt = `sIF1B;
          endcase
        end
      `IF2B:                state_nxt = `sDEC2;
      `DEC2: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0010xxxxx1xxxxxxxxxxxxxxx1xxxxxx, // CB (HL): memory operand (disjoint from register cases)
          32'b0100xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxxxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xx1xx1xxx1xxxxxxx,
          32'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1xxxx,
          32'b1xxxxxxxx0xxxx1xxxxxxxxxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx11xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: state_nxt = `sADR2;
          32'b0010xxxxx0xxxxxxxxxxxxxxxxxxxxxx,
          32'b0010xxxxx10xxxxxxxxxxxxxxxxxxxxx,
          32'b0010xxxxx1xxxxxxxxxxxxxx1xxxxxxx, // CB register operand: exclude 110 (HL)
          32'b0100xxxxxxxxxxx1x1xxxxx11xxxxxxx,
          32'b0100xxxxxxxxxxx1x1xxxx1xxxx1xxxx,
          32'b0100xxxxxxxxxxx1x1xxxx1xxx1xxxxx,
          32'b0100xxxxxxxxxxx1x1xxx1xx1xxxxxxx,
          32'b0100xxxxxxxxxxx1x1xx1xxxxxx1xxxx,
          32'b0100xxxxxxxxxxx1x1xx1xxxxx1xxxxx,
          32'b0100xxxxxxxxxxx1xxxxx1xxxx1xxxxx,
          32'b0100xxxxx0xxxx1xx1xxxxxxxxxxxxxx,32'b0100xxxxx10xxx1xx1xxxxxxxxxxxxxx,32'b0100xxxxx1xxxx1xx1xxxxxx1xxxxxxx,
          32'b0100xx0xx10xxx1xxxxxxxxxxxxxxxxx,32'b0100xxxxx10xxx1xx1xxxxxxxxxxxxxx,32'b0100xxxxxx0xxx1x1xxx1xxxxxxxxxxx,
          32'b0100xxxxxxxxx1xxxxx1xx1xxxx1xxxx,
          32'b0100xxxxxxxxx1xxxxx1xx1xxx1xxxxx,
          32'b0100xxxxxxxxx1xxxxx11xxxxxx1xxxx,
          32'b0100xxxxxxxxx1xxxxx11xxxxx1xxxxx,
          32'b0100xxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b0100xxxxxxxxx1xxxx1xxx1xxx1xxxxx,
          32'b0100xxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b0100xxxxxxxxx1xxxx1x1xxxxx1xxxxx,
          32'b0100xxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b0100xxxxxxxxx1xxx1xxxx1xxx1xxxxx,
          32'b0100xxxxxxxxx1xxx1xx1xxxxxx1xxxx,
          32'b0100xxxxxxxxx1xxx1xx1xxxxx1xxxxx,
          32'b0100xxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b0100xxxxxxxxx1xx1xxxxx1xxx1xxxxx,
          32'b0100xxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b0100xxxxxxxxx1xx1xxx1xxxxx1xxxxx,
          32'b0100xxxxxxxx1xxx1xxxx1xxxx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxxxx11xxxxxxx,
          32'b0101xxxxxxxxxxx1x1xxxx1xxxx1xxxx,
          32'b0101xxxxxxxxxxx1x1xxxx1xxx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxx1xx1xxxxxxx,
          32'b0101xxxxxxxxxxx1x1xx1xxxxxx1xxxx,
          32'b0101xxxxxxxxxxx1x1xx1xxxxx1xxxxx,
          32'b0101xxxxxxxxxxx1xxxxx1xxxx1xxxxx,
          32'b0101xxxxx0xxxx1xx1xxxxxxxxxxxxxx,32'b0101xxxxx10xxx1xx1xxxxxxxxxxxxxx,32'b0101xxxxx1xxxx1xx1xxxxxx1xxxxxxx,
          32'b0101xx0xx10xxx1xxxxxxxxxxxxxxxxx,32'b0101xxxxx10xxx1xx1xxxxxxxxxxxxxx,32'b0101xxxxxx0xxx1x1xxx1xxxxxxxxxxx,
          32'b0101xxxxxxxxx1xxxxx1xx1xxxx1xxxx,
          32'b0101xxxxxxxxx1xxxxx1xx1xxx1xxxxx,
          32'b0101xxxxxxxxx1xxxxx11xxxxxx1xxxx,
          32'b0101xxxxxxxxx1xxxxx11xxxxx1xxxxx,
          32'b0101xxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b0101xxxxxxxxx1xxxx1xxx1xxx1xxxxx,
          32'b0101xxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b0101xxxxxxxxx1xxxx1x1xxxxx1xxxxx,
          32'b0101xxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b0101xxxxxxxxx1xxx1xxxx1xxx1xxxxx,
          32'b0101xxxxxxxxx1xxx1xx1xxxxxx1xxxx,
          32'b0101xxxxxxxxx1xxx1xx1xxxxx1xxxxx,
          32'b0101xxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b0101xxxxxxxxx1xx1xxxxx1xxx1xxxxx,
          32'b0101xxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b0101xxxxxxxxx1xx1xxx1xxxxx1xxxxx,
          32'b0101xxxxxxxx1xxx1xxxx1xxxx1xxxxx,
          32'b1xxxxxxxx1xxxxx1xxxxxxxxxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxx1xxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxx1xxx1xxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxx1x1xxxx1xxxxxx,
          32'b1xxxxxxxxxxxxx1xxx1x1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxxxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxxxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxxx1xx1xx1xxxxx1xxxxx, // LD MB,A (or NOP in Z80 mode)
          32'b1xxxxxxxxxxxxx1xx1xx1xxxx1xxxxxx, // LD A,MB (or NOP in Z80 mode)
          32'b1000xxxxxxxxxx1x1xxx1xxxxx1xxxxx, // STMIX
          32'b1000xxxxxxxxxx1x1xxx1xxxx1xxxxxx, // RSMIX
          32'b1xxxxxxxxxxxxx1xxxxxx1xxx1xxxxxx: state_nxt = `sIF1B;
          32'b0100xxxxxxxx1xxxx1xxx1xxxx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxxx1x1xxxxx1xx1xxxxxx: state_nxt = `sPCO;
          default:          state_nxt = `sOF1B;
        endcase
      end
      `OF1B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xx0xx1xxxxx1xxxxxxxxx1xxxxxx,32'b0000xxxxx1xxxxx1x1xxxxxxx1xxxxxx,32'b0000xxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b0000xxxxxxxx1xxxxxx1xx1xx1xxxxxx,
          32'b0000xxxxxxxx1xxxxxx11xxxx1xxxxxx,
          32'b0000xxxxxxxx1xxxxx1xxx1xx1xxxxxx,
          32'b0000xxxxxxxx1xxxxx1x1xxxx1xxxxxx,
          32'b0000xxxxxxxx1xxxx1xxxx1xx1xxxxxx,
          32'b0000xxxxxxxx1xxxx1xx1xxxx1xxxxxx,
          32'b0000xxxxxxxx1xxx1xxxxx1xx1xxxxxx,
          32'b0000xxxxxxxx1xxx1xxx1xxxx1xxxxxx,
          32'b0100xxxxxxxxxxx1x1xxxx1xx1xxxxxx,
          32'b0100xxxxxxxxxxx1x1xx1xxxx1xxxxxx,
          32'b0101xxxxxxxxxxx1x1xxxx1xx1xxxxxx,
          32'b0101xxxxxxxxxxx1x1xx1xxxx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxx1xxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xxxx1xxxx: state_nxt = `sIF1A;
          32'b0000xxxxxxxxxxx1x1xxxxx1xxx1xxxx: state_nxt = ( !zero_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxxxxx1x1xxx1xxxxx1xxxx: state_nxt = (  zero_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxxxxx11xxxxxx1xxx1xxxx: state_nxt = (!carry_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxxxxx11xxxx1xxxxx1xxxx: state_nxt = ( carry_bit) ? `sPCA : `sIF1A;
          32'b011xxxxxxxxxxxxxxxxxxxxxxxxxxxxx: state_nxt = `sIF3A; //DD/FD + CB
          32'b0000xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0000xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx11xxxxxx1x1xxxxxx,
          32'b0000xxxxxxxxxxx11xxxx1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx1xxxxxxx1xx1xxxxx,
          32'b0000xxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b0000xxxxxxxx1xxxxxx11xxxxx1xxxxx,
          32'b0000xxxxx0xx1xxxxxxxxxxxx1xxxxxx,
          32'b0000xxxxx1xx1xxxxxxxxxxxxxx1xxxx,
          32'b0100xxxxxxxxxxx1x1xxxxx1xx1xxxxx,
          32'b0100xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0100xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0100xxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b0101xxxxxxxxxxx1x1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0101xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxx1xxxxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxxxxx1xx1xxxxxxx: state_nxt = `sOF2A;
          32'b0000xxxxxxxxxxx1xx1xxxx1xxx1xxxx,
          32'b0000xxxxxxxxxxx1xx1xx1xxxxx1xxxx: state_nxt = `sPCA;
          32'b0000xxxxxxxxxxx11xxxxx1xx1xxxxxx: state_nxt = `sWR2A;
          default:          state_nxt = `sADR1;
        endcase
      end
      `OF2A:                state_nxt = `sOF2B;
      `OF2B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxxxxx1xxxxxxx1xx1xxxxx,
          32'b0100xxxxxxxxxxx1x1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxxxx1xx1xxxxx: state_nxt = `sIF1A;
          32'b0000xxxxxxxx1xxxxxx1xxx1x1xxxxxx: state_nxt = ( !zero_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxxxxx1x1xxx1xxxxxx: state_nxt = (  zero_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxxxx1xxxx1x1xxxxxx: state_nxt = (!carry_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxxxx1xx1xxx1xxxxxx: state_nxt = ( carry_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxxx1xxxxx1x1xxxxxx: state_nxt = (  !par_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxxx1xxx1xxx1xxxxxx: state_nxt = (   par_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxx1xxxxxx1x1xxxxxx: state_nxt = ( !sign_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxx1xxxx1xxx1xxxxxx: state_nxt = (  sign_bit) ? `sPCA : `sIF1A;
          32'b0000xxxxxxxx1xxxxxx1xx1xxxx1xxxx: state_nxt = ( !zero_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxxxxx11xxxxxx1xxxx: state_nxt = (  zero_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxxxx1xxx1xxxx1xxxx: state_nxt = (!carry_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxxxx1x1xxxxxx1xxxx: state_nxt = ( carry_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxxx1xxxx1xxxx1xxxx: state_nxt = (  !par_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxxx1xx1xxxxxx1xxxx: state_nxt = (   par_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxx1xxxxx1xxxx1xxxx: state_nxt = ( !sign_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxx1xxx1xxxxxx1xxxx: state_nxt = (  sign_bit) ? `sWR1A : `sIF1A;
          32'b0000xxxxxxxx1xxxxxx1xxx11xxxxxxx: state_nxt = `sPCA;
          32'b0000xxxxxxxx1xxxxxx11xxxxx1xxxxx: state_nxt = `sWR1A;
          32'b0100xxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1xx1xxxxxx: state_nxt = `sWR2A;
          default:          state_nxt = `sADR1;
        endcase
      end
      `IF3A:                state_nxt = `sIF3B;
      `IF3B:                state_nxt = `sRD2A;
      `ADR1:                state_nxt = `sADR2;
      `ADR2: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0000xxxxxxxx1xxxxxx1x1xxxx1xxxxx,
          32'b0000xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0000xxxxx0xx1xxxxxxxxxxxxxx1xxxx,
          32'b0000xxxxxxxx1xxxxxxxxxx1xx1xxxxx,
          32'b0001xxxxxxxxxxxxxxxxxxxxxxxxxxxx,
          32'b0100xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0100xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0100xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0100xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0101xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0101xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxxxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx11xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: state_nxt = `sRD1A;
          32'b0000xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0000xxxxx1xx1xxxxxxxxxxx1xxxxxxx,
          32'b0000xxxxxxxx1xxxxxxxxx1xxx1xxxxx,
          32'b0100xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0100xxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b0100xxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b0100xxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0101xxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b0101xxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxx1xxxxxxxx11xxxxxxx: state_nxt = `sWR1A;
          32'b0000xxxxxxxxxxx1xxx1xxx1x1xxxxxx,
          32'b0000xxxxxxxxxxx1xx1xxxx1x1xxxxxx,
          32'b0000xxxxxxxxxxx11xxxxxx1x1xxxxxx,
          32'b0000xxxx0xxxxx1x1xxxxxxxxxxxxxxx,
          32'b0000xxxxxxxx1xxxxx1xxxx11xxxxxxx,
          32'b0100xxxx0xxxxx1x1xxxxxxxxxxxxxxx,
          32'b0101xxxx0xxxxx1x1xxxxxxxxxxxxxxx,
          32'b1xxxxxxxx0xxxxx1xxxxxxxxxx1xxxxx,
          32'b1xxxxxxxx0xxxx1xxxxxxxxxxx1xxxxx: state_nxt = `sWR2A;
          default:          state_nxt = `sRD2A;
        endcase
      end
      `RD1A:                state_nxt = `sRD1B;
      `RD1B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx: state_nxt = `sBLK1;
          32'b1xxxxxxxxxxxx1xxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx11xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: state_nxt = `sWR1A;
          default:          state_nxt = `sRD2A;
        endcase
      end
      `RD2A:                state_nxt = `sRD2B;
      `RD2B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx: state_nxt = `sBLK1;
          32'b0000xxxxxxxxxxx1xxx1x1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx1xx1xx1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx11xxxx1xxx1xxxxxx,
          32'b0000xxxxxxxxxx1xxxxxxxxxxxxxxxxx,
          32'b0000xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0000xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0000xxxx0xxxx1xxxxx1xxxxxxxxxxxx,
          32'b0000xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0000xxxx1xxxx1xxxxx1xxxxxxxxxxxx,
          32'b0000xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0000xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0000xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0000xxxx0xxxx1xxx1xxxxxxxxxxxxxx,
          32'b0000xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0000xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0000xxxx0xxxx1xx1xxxxxxxxxxxxxxx,
          32'b0000xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b0000xxxx1xxxx1xx1xxxxxxxxxxxxxxx,
          32'b0000xxxxxxxx1xxxxx1xx1xx1xxxxxxx,
          32'b0000xxxxxxxx1xxxxxxxxxx1xx1xxxxx,
          32'b0010xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0010xxxxxxxxxx1xxxxxxxxxxxxxxxxx,
          32'b0100xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0100xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0100xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0100xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0100xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0101xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0101xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0110xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0111xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b1xxxxxxxx0xxxxx1xxxxxxxxxxx1xxxx,
          32'b1xxxxxxxx1xxxxx1xxxxxxxxxxx1xxxx,
          32'b1xxxxxxxxxxxxx1x1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxxxxx1xx1xxxxxxx: state_nxt = `sIF1A;
          32'b0000xxxxxxxx1xxxxxx1x1xxxx1xxxxx,
          32'b0000xxxxx0xx1xxxxxxxxxxxxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxxxx1xxxxx: state_nxt = `sPCA;
          32'b0000xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0001xxxxxxxxxxxxxxxxxxxxxxxxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx11xxxxxxx: state_nxt = `sWR1A;
          default:          state_nxt = `sWR2A;
        endcase
      end
      `WR1A:                state_nxt = `sWR1B;
      `WR1B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx11xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1xxxx: state_nxt = `sIF1A;
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: state_nxt = (tflg_reg || intr_reg || dmar_reg) ? `sPCA : `sRD2A;
          default:          state_nxt = `sWR2A;
        endcase
      end
      `WR2A:                state_nxt = `sWR2B;
      `WR2B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: state_nxt = (tflg_reg || intr_reg || dmar_reg) ? `sPCA : `sRD2A;
          default:          state_nxt = `sIF1A;
        endcase
      end
      `BLK1:                state_nxt = `sBLK2;
      `BLK2: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx: state_nxt = (tflg_reg || intr_reg || dmar_reg) ? `sPCA : `sRD2A;
          default:          state_nxt = `sIF1A;
        endcase
      end
      `PCA:                 state_nxt = `sPCO;
      `PCO: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxxxx1x1xxxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxx1x1xxxxx1xx1xxxxxx: state_nxt = `sHLTA;
          default:          state_nxt = `sIF1A;
          endcase
        end
      `HLTA:                state_nxt = `sHLTB;
      `HLTB:                state_nxt = (xhlt_reg || (int_req && page_reg[3])) ? `sIF1A : `sHLTA;
      `IF1A:                state_nxt = `sIF1B;
      `IF1B:                state_nxt = `sDEC1;
      `INTA:                state_nxt = `sINTB;
      `INTB:                state_nxt = (vector_int) ? `sADR1 : `sWR1A;
      `DMA1:                state_nxt = `sDMA2;
      `DMA2:                state_nxt = (dmar_reg) ? `sDMA1 : `sIF1A;
      `RSTE:                state_nxt = `sIF1A;
      default:              state_nxt = `sRSTE;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  transaction type control                                                             */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_prefix or opcode_pair or inst_reg or page_reg or state_reg or carry_bit or dmar_reg or intr_reg or
            par_bit or sign_bit or tflg_reg or vector_int or xhlt_reg or zero_bit or int_req) begin
    casex (state_reg) //synopsys parallel_case
      `IF2B:                tran_sel = `TRAN_IF;
      `OF1B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxxxxx1xx1xxxx1xxx1xxxx,
          32'b0000xxxxxxxxxxx1xx1xx1xxxxx1xxxx,
          32'b0000xxxxxxxx1xxxxx1xxxx11xxxxxxx,
          32'b0000xxxxxxxx1xxxxx1xx1xx1xxxxxxx,
          32'b0100xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0100xxxxxxxxxxx11xxxxx1xxxx1xxxx,
          32'b0100xxxxxxxxxxx11xxxxx1xxx1xxxxx,
          32'b0100xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0100xxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b0100xxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b0100xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0100xxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b0100xxxx0xxxxx1x1xxxxxxxxxxxxxxx,
          32'b0100xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1xxxx1xxxx,
          32'b0101xxxxxxxxxxx11xxxxx1xxx1xxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0101xxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b0101xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0101xxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b0101xxxx0xxxxx1x1xxxxxxxxxxxxxxx,
          32'b0101xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxx1xxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xx1xxxxxx: tran_sel = `TRAN_IDL;
          32'b0000xxxxxxxxxxx1x1xxxxx1xxx1xxxx: tran_sel = (  zero_bit) ? `TRAN_IF : `TRAN_IDL;
          32'b0000xxxxxxxxxxx1x1xxx1xxxxx1xxxx: tran_sel = ( !zero_bit) ? `TRAN_IF : `TRAN_IDL;
          32'b0000xxxxxxxxxxx11xxxxxx1xxx1xxxx: tran_sel = ( carry_bit) ? `TRAN_IF : `TRAN_IDL;
          32'b0000xxxxxxxxxxx11xxxx1xxxxx1xxxx: tran_sel = (!carry_bit) ? `TRAN_IF : `TRAN_IDL;
          32'b0000xxxxxxxxxxx11xxxxx1xx1xxxxxx: tran_sel = `TRAN_MEM;
          default:          tran_sel = `TRAN_IF;
          endcase
        end
      `OF2B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxxxxx1xxxxxxx1xx1xxxxx,
          32'b0100xxxxxxxxxxx1x1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxxxx1xx1xxxxx: tran_sel = `TRAN_IF;
          32'b0100xxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1xx1xxxxxx: tran_sel = `TRAN_MEM;
          32'b0000xxxxxxxx1xxxxxx11xxxxx1xxxxx: tran_sel = `TRAN_STK;
          32'b0000xxxxxxxx1xxxxxx1xxx1x1xxxxxx: tran_sel = ( !zero_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxxxxx1x1xxx1xxxxxx: tran_sel = (  zero_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxxxx1xxxx1x1xxxxxx: tran_sel = (!carry_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxxxx1xx1xxx1xxxxxx: tran_sel = ( carry_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxxx1xxxxx1x1xxxxxx: tran_sel = (  !par_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxxx1xxx1xxx1xxxxxx: tran_sel = (   par_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxx1xxxxxx1x1xxxxxx: tran_sel = ( !sign_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxx1xxxx1xxx1xxxxxx: tran_sel = (  sign_bit) ? `TRAN_IDL : `TRAN_IF;
          32'b0000xxxxxxxx1xxxxxx1xx1xxxx1xxxx: tran_sel = ( !zero_bit) ? `TRAN_STK : `TRAN_IF;
          32'b0000xxxxxxxx1xxxxxx11xxxxxx1xxxx: tran_sel = (  zero_bit) ? `TRAN_STK : `TRAN_IF;
          32'b0000xxxxxxxx1xxxxx1xxx1xxxx1xxxx: tran_sel = (!carry_bit) ? `TRAN_STK : `TRAN_IF;
          32'b0000xxxxxxxx1xxxxx1x1xxxxxx1xxxx: tran_sel = ( carry_bit) ? `TRAN_STK : `TRAN_IF;
          32'b0000xxxxxxxx1xxxx1xxxx1xxxx1xxxx: tran_sel = (  !par_bit) ? `TRAN_STK : `TRAN_IF;
          32'b0000xxxxxxxx1xxxx1xx1xxxxxx1xxxx: tran_sel = (   par_bit) ? `TRAN_STK : `TRAN_IF;
          32'b0000xxxxxxxx1xxx1xxxxx1xxxx1xxxx: tran_sel = ( !sign_bit) ? `TRAN_STK : `TRAN_IF;
          32'b0000xxxxxxxx1xxx1xxx1xxxxxx1xxxx: tran_sel = (  sign_bit) ? `TRAN_STK : `TRAN_IF;
          default:          tran_sel = `TRAN_IDL;
        endcase
      end
      `IF3B:                tran_sel = `TRAN_MEM;
      `ADR2: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxx1xxxxx1xxxx11xxxxxxx,
          32'b0000xxxxxxxx1xxxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxx0xxxxx1xxxxxxxxxxx1xxxx,
          32'b1xxxxxxxx0xxxxx1xxxxxxxxxx1xxxxx,
          32'b1xxxxxxxxxxxxx1x1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1xxxx,
          32'b1xxxxxxxx0xxxx1xxxxxxxxxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx11xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx: tran_sel = `TRAN_IO;
          32'b0000xxxxxxxx1xxxxxx1x1xxxx1xxxxx,
          32'b0000xxxxx0xx1xxxxxxxxxxxxxx1xxxx,
          32'b0000xxxxx1xx1xxxxxxxxxxx1xxxxxxx,
          32'b0000xxxxxxxx1xxxxxxxxxx1xx1xxxxx,
          32'b0000xxxxxxxx1xxxxxxxxx1xxx1xxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0100xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxxxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xx1xxxxxx: tran_sel = `TRAN_STK;
          default:          tran_sel = `TRAN_MEM;
        endcase
      end
      `RD1B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx: tran_sel = `TRAN_IDL;
          32'b1xxxxxxxxxxxx1xxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: tran_sel = `TRAN_IO;
          32'b0000xxxxxxxx1xxxxxx1x1xxxx1xxxxx,
          32'b0000xxxxx0xx1xxxxxxxxxxxxxx1xxxx,
          32'b0000xxxxxxxx1xxxxxxxxxx1xx1xxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxxxx1xxxxx: tran_sel = `TRAN_STK;
          default:          tran_sel = `TRAN_MEM;
        endcase
      end
      `RD2B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxx1xxxxxx1x1xxxx1xxxxx,
          32'b0000xxxxx0xx1xxxxxxxxxxxxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xxxx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx: tran_sel = `TRAN_IDL;
          32'b0000xxxxxxxxxxx1xxx1x1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx1xx1xx1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0000xxxxxxxxxxx11xxxx1xxx1xxxxxx,
          32'b0000xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0000xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0000xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0000xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0000xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0000xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0000xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0000xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0000xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b0000xxxxxxxx1xxxxx1xx1xx1xxxxxxx,
          32'b0000xxxxxxxx1xxxxxxxxxx1xx1xxxxx,
          32'b0010xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0100xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0100xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0100xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0100xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0100xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0100xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0100xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx1x1xxx1xxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxxxxx1xx1xxxxx,
          32'b0101xxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b0101xxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b0101xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxxxx1xx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxxxx11xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxxx1xxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxxx1x1xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xxx1xxxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xxx1xx1xxxx1xxxxxx,
          32'b0101xxxxxxxxx1xx1xxxxx1xx1xxxxxx,
          32'b0101xxxxxxxxx1xx1xxx1xxxx1xxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx1xx1xxxxx,
          32'b0110xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b0111xxxxx1xxxx1xxxxxxxxxx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxxxx1x1xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxxxx1x1xxxxxxx,
          32'b1xxxxxxxx0xxxxx1xxxxxxxxxxx1xxxx,
          32'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1xxxx,
          32'b1xxxxxxxxxxxxx1xxxxxx1xx1xxxxxxx: tran_sel = `TRAN_IF;
          32'b1xxxxxxxxxxxx1xxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxxx1x1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxx1xxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: tran_sel = `TRAN_IO;
          32'b0000xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0001xxxxxxxxxxxxxxxxxxxxxxxxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx11xxxxxxx: tran_sel = `TRAN_STK;
          default:          tran_sel = `TRAN_MEM;
        endcase
      end
      `WR1B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx: tran_sel = (tflg_reg || intr_reg || dmar_reg) ? `TRAN_IDL : `TRAN_IO;
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: tran_sel = (tflg_reg || intr_reg || dmar_reg) ? `TRAN_IDL : `TRAN_MEM;
          32'b0000xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0100xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0100xxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b0100xxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b0100xxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b0101xxxxxxxxxxx1x1xxxxx1x1xxxxxx,
          32'b0101xxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b0101xxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b0101xxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxxx11xxx1xxxx1xxxxxx,
          32'b1xxxxxxxxxxxxxx11xxx1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxxx1xxxx1xxx1xxxxxxx,
          32'b1xxxxxxxxxxxxx1xxxxxxxx11xxxxxxx: tran_sel = `TRAN_MEM;
          32'b0000xxxxxxxx1xxxxxx11xxxxx1xxxxx,
          32'b0000xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0000xxxxx1xx1xxxxxxxxxxxxxx1xxxx,
          32'b0000xxxxx1xx1xxxxxxxxxxx1xxxxxxx,
          32'b0000xxxxxxxx1xxxxxxxxx1xxx1xxxxx,
          32'b0001xxxxxxxxxxxxxxxxxxxxxxxxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0100xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b0101xxxxxxxx1xxxx1xxxxx11xxxxxxx,
          32'b0101xxxxxxxx1xxxx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xx1xxxx1xx1xxxxxx: tran_sel = `TRAN_STK;
          default:          tran_sel = `TRAN_IF;
        endcase
      end
      `WR2B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xxxx1xxxx1x1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx1x1xxxxxx,
          32'b1xxxxxxxxxxx1xxxxxx1x1xxx1xxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxx1xxxxxx: tran_sel = (tflg_reg || intr_reg || dmar_reg) ? `TRAN_IDL : `TRAN_IO;
          32'b1xxxxxxxxxxxx1xxxx1xxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xxxx1xx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxxx11xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1xxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xx1xxxxxxx,
          32'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1xxxx,
          32'b1xxxxxxxxxxx1xxxxxx1xxx11xxxxxxx,
          32'b1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx1: tran_sel = (tflg_reg || intr_reg || dmar_reg) ? `TRAN_IDL : `TRAN_MEM;
          default:          tran_sel = `TRAN_IF;
        endcase
      end
      `BLK2: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxx1xx1xxxxxx1xx1xxxxx,
          32'b1xxxxxxxxxxxx1xx1xxxx1xxxx1xxxxx: tran_sel = (tflg_reg || intr_reg || dmar_reg) ? `TRAN_IDL : `TRAN_MEM;
          default:          tran_sel = `TRAN_IF;
        endcase
      end
      `PCO: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b0000xxxxxxxxxx1x1xxxxx1xx1xxxxxx,
          32'b1xxxxxxxxxxxxx1x1xxxxx1xx1xxxxxx: tran_sel = `TRAN_IDL;
          default:          tran_sel = `TRAN_IF;
          endcase
        end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair, opcode_prefix}) //synopsys parallel_case
          32'b1xxxxxxxxxxxxx1xxxx1xx1xxx1xxxxx,
          32'b1xxxxxxxxxxxxx1xxxx11xxxxx1xxxxx,
          32'b0000xxxxxxxx1xxx1xxxxxx11xxxxxxx,
          32'b0001xxxxxxxxxxxxxxxxxxxxxxxxxxxx: tran_sel = `TRAN_IF;
          default:          tran_sel = (dmar_reg) ? `TRAN_IDL :
                                       (intr_reg) ? `TRAN_IAK : `TRAN_IF;
          endcase
        end
      `HLTB:                tran_sel = (xhlt_reg || (page_reg[3] && int_req))   ? `TRAN_IF  : `TRAN_IDL;
      `INTB:                tran_sel = (vector_int) ? `TRAN_IDL : `TRAN_MEM;
      `DMA2:                tran_sel = (dmar_reg)   ? `TRAN_IDL : `TRAN_IF;
      `RSTE:                tran_sel = `TRAN_IF;
      default:              tran_sel = `TRAN_RSTVAL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  special transaction identifiers                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg or xhlt_reg) begin
    casex (state_reg)
      `PCO,
      `HLTB: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000001110110: halt_nxt = !xhlt_reg;
          12'b1xxx01110110: halt_nxt = !int_req;
          default:          halt_nxt = 1'b0;
          endcase
        end
      default:              halt_nxt = 1'b0;
      endcase
    end

  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg)
      `RD2B: begin
        casex ({page_reg, inst_reg})
          12'b1xxx01001101: reti_nxt = 1'b1;
          default:          reti_nxt = 1'b0;
          endcase
        end
      default:              reti_nxt = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  output inhibit                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg or dmar_reg or xhlt_reg) begin
    casex (state_reg)
      `IF1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b000011110011,
          12'b0001xxxxxxxx: output_inh = 1'b0;
          default:          output_inh = dmar_reg;
          endcase
        end
      `DMA2:                output_inh = dmar_reg;
      `PCO,
      `HLTB: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000001110110: output_inh = !xhlt_reg;
          12'b1xxx01110110: output_inh = !int_req;
          default:          output_inh = 1'b0;
          endcase
        end
      default:              output_inh = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  address output control                                                               */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg or carry_bit or par_bit or sign_bit or
            vector_int or zero_bit) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1: begin
        casex (inst_reg) //synopsys parallel_case
          8'b00000010,
          8'b00001010,
          8'b00010010,
          8'b00011010,
          8'b11101001,
          8'b11xx0101,
          8'b11xxx111:      add_sel = `ADD_ALU;
          8'b00110100,
          8'b00110101,
          8'b00110110,
          8'b011100xx,
          8'b0111010x,
          8'b01110111,
          8'b010xx110,
          8'b0110x110,
          8'b01111110,
          8'b10000110,
          8'b10001110,
          8'b10010110,
          8'b10011110,
          8'b10100110,
          8'b10101110,
          8'b10110110,
          8'b10111110:      add_sel = `ADD_HL;
          8'b11000000:      add_sel = ( !zero_bit) ? `ADD_SP : `ADD_PC;
          8'b11001000:      add_sel = (  zero_bit) ? `ADD_SP : `ADD_PC;
          8'b11010000:      add_sel = (!carry_bit) ? `ADD_SP : `ADD_PC;
          8'b11011000:      add_sel = ( carry_bit) ? `ADD_SP : `ADD_PC;
          8'b11100000:      add_sel = (  !par_bit) ? `ADD_SP : `ADD_PC;
          8'b11101000:      add_sel = (   par_bit) ? `ADD_SP : `ADD_PC;
          8'b11110000:      add_sel = ( !sign_bit) ? `ADD_SP : `ADD_PC;
          8'b11111000:      add_sel = (  sign_bit) ? `ADD_SP : `ADD_PC;
          8'b11xx0001,
          8'b11100011,
          8'b11001001:      add_sel = `ADD_SP;
          default:          add_sel = `ADD_PC;
          endcase
        end
      `DEC2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b010011100101,
          12'b010011101001,
          12'b010111100101,
          12'b010111101001,
          12'b1xxx01xxx000,
          12'b1xxx01xxx001,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100001,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101000,
          12'b1xxx10101001,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110000,
          12'b1xxx10110001,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111001,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: add_sel = `ADD_ALU;
          12'b1xxx10000010,
          12'b1xxx10001010,
          12'b1xxx10010010,
          12'b1xxx10011010: add_sel = `ADD_ALU8;
          12'b001000000110,
          12'b001000001110,
          12'b001000010110,
          12'b001000011110,
          12'b001000100110,
          12'b001000101110,
          12'b001000110110,
          12'b001000111110,
          12'b001001xxx110,
          12'b001010xxx110,
          12'b001011xxx110,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx00110100,
          12'b1xxx00110110,
          12'b1xxx00110111,
          12'b1xxx00111110,
          12'b1xxx00111111,
          12'b1xxx00xx0111,
          12'b1xxx00xx1111,
          12'b1xxx01100111,
          12'b1xxx01101111: add_sel = `ADD_HL;
          12'b010011100001,
          12'b010011100011,
          12'b010111100001,
          12'b010111100011,
          12'b1xxx01000101,
          12'b1xxx01001101: add_sel = `ADD_SP;
          default:          add_sel = `ADD_PC;
        endcase
      end
      `OF2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011001101,
          12'b010000110110,
          12'b010100110110: add_sel = `ADD_ALU;
          12'b000011000100: add_sel = ( !zero_bit) ? `ADD_ALU : `ADD_PC;
          12'b000011001100: add_sel = (  zero_bit) ? `ADD_ALU : `ADD_PC;
          12'b000011010100: add_sel = (!carry_bit) ? `ADD_ALU : `ADD_PC;
          12'b000011011100: add_sel = ( carry_bit) ? `ADD_ALU : `ADD_PC;
          12'b000011100100: add_sel = (  !par_bit) ? `ADD_ALU : `ADD_PC;
          12'b000011101100: add_sel = (   par_bit) ? `ADD_ALU : `ADD_PC;
          12'b000011110100: add_sel = ( !sign_bit) ? `ADD_ALU : `ADD_PC;
          12'b000011111100: add_sel = (  sign_bit) ? `ADD_ALU : `ADD_PC;
          default:          add_sel = `ADD_PC;
        endcase
      end
      `IF3A:                add_sel = `ADD_ALU;
      `ADR1: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01110100,
          12'b1xxx00xxx000,
          12'b1xxx00xxx001: add_sel = `ADD_ALU8;
          default:          add_sel = `ADD_ALU;
        endcase
      end
      `RD1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx100xx011: add_sel = `ADD_ALU8;
          default:          add_sel = `ADD_ALU;
        endcase
      end
      `RD2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011100011,
          12'b0001xxxxxxxx,
          12'b010000110100,
          12'b010000110101,
          12'b010011100011,
          12'b010100110100,
          12'b010100110101,
          12'b010111100011,
          12'b011000000110,
          12'b011000001110,
          12'b011000010110,
          12'b011000011110,
          12'b011000100110,
          12'b011000101110,
          12'b011000110110,
          12'b011000111110,
          12'b011010xxx110,
          12'b011011xxx110,
          12'b011100000110,
          12'b011100001110,
          12'b011100010110,
          12'b011100011110,
          12'b011100100110,
          12'b011100101110,
          12'b011100110110,
          12'b011100111110,
          12'b011110xxx110,
          12'b011111xxx110,
          12'b1xxx10000010,
          12'b1xxx10001010,
          12'b1xxx10010010,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100001,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101000,
          12'b1xxx10101001,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110000,
          12'b1xxx10110001,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111001,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: add_sel = `ADD_ALU;
          12'b1xxx100xx011: add_sel = `ADD_ALU8;
          12'b000000110100,
          12'b000000110101,
          12'b000000xxx100,
          12'b000000xxx101,
          12'b001000000110,
          12'b001000000xxx,
          12'b001000001110,
          12'b001000001xxx,
          12'b001000010110,
          12'b001000010xxx,
          12'b001000011110,
          12'b001000011xxx,
          12'b001000100110,
          12'b001000100xxx,
          12'b001000101110,
          12'b001000101xxx,
          12'b001000110110,
          12'b001000110xxx,
          12'b001000111110,
          12'b001000111xxx,
          12'b001010xxx110,
          12'b001010xxxxxx,
          12'b001011xxx110,
          12'b001011xxxxxx,
          12'b1xxx01100111,
          12'b1xxx01101111: add_sel = `ADD_HL;
          default:          add_sel = `ADD_PC;
        endcase
      end
      `WR1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10010010,
          12'b1xxx10011010: add_sel = `ADD_ALU8;
          12'b1xxx10000010,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10100100,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10101100: add_sel = `ADD_PC;
          default:          add_sel = `ADD_ALU;
        endcase
      end
      `WR2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011001101,
          12'b000011xxx100,
          12'b000011xxx111,
          12'b0001xxxxxxxx,
          12'b1xxx10000011,
          12'b1xxx10001011,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110000,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: add_sel = `ADD_ALU;
          12'b1xxx10000010,
          12'b1xxx10001010,
          12'b1xxx10010010,
          12'b1xxx10011010: add_sel = `ADD_ALU8;
          default:          add_sel = `ADD_PC;
        endcase
      end
      `BLK1: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10110001,
          12'b1xxx10111001: add_sel = `ADD_ALU;
          default:          add_sel = `ADD_PC;
        endcase
      end
      `PCA: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000010000,
          12'b000000011000,
          12'b0000001xx000,
          12'b000011000011,
          12'b000011001001,
          12'b000011xxx000,
          12'b000011xxx010,
          12'b1xxx01000101,
          12'b1xxx01001101: add_sel = `ADD_PC;
          default:          add_sel = `ADD_ALU;
        endcase
      end
      `IF1A:                add_sel = `ADD_PC;
      `INTA:                add_sel = (vector_int) ? `ADD_PC : `ADD_ALU;
      `HLTA:                add_sel = `ADD_PC;
      `DMA1:                add_sel = `ADD_PC;
      default:              add_sel = `ADD_RSTVAL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  program counter control                                                              */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg or carry_bit or par_bit or sign_bit or
            tflg_reg or zero_bit) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1: begin
        casex (inst_reg) //synopsys parallel_case
          8'b00000000,
          8'b00000111,
          8'b00001000,
          8'b00001111,
          8'b00010111,
          8'b00011111,
          8'b00100111,
          8'b00101111,
          8'b00110111,
          8'b00111111,
          8'b000xx10x,
          8'b0010x10x,
          8'b0011110x,
          8'b00xx0011,
          8'b00xx1001,
          8'b00xx1011,
          8'b010xx0xx,
          8'b0110x0xx,
          8'b011110xx,
          8'b010xx10x,
          8'b0110x10x,
          8'b0111110x,
          8'b010xx111,
          8'b0110x111,
          8'b01111111,
          8'b10xxx0xx,
          8'b10xxx10x,
          8'b10xxx111,
          8'b11011001,
          8'b11101011,
          8'b11111001,
          8'b11111011:      pc_sel = `PC_NILD;
          8'b01110110,
          8'b11xxx111,
          8'b00000010,
          8'b00001010,
          8'b00010010,
          8'b00011010,
          8'b00110100,
          8'b00110101,
          8'b011100xx,
          8'b0111010x,
          8'b01110111,
          8'b010xx110,
          8'b0110x110,
          8'b01111110,
          8'b10000110,
          8'b10001110,
          8'b10010110,
          8'b10011110,
          8'b10100110,
          8'b10101110,
          8'b10110110,
          8'b10111110,
          8'b11xx0001,
          8'b11xx0101,
          8'b11100011:      pc_sel = `PC_NUL;
          default:          pc_sel = `PC_LD;
          endcase
        end
      `DEC2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b001000000110,
          12'b001000001110,
          12'b001000010110,
          12'b001000011110,
          12'b001000100110,
          12'b001000101110,
          12'b001000110110,
          12'b001000111110,
          12'b001001xxx110,
          12'b001010xxx110,
          12'b001011xxx110,
          12'b010011100001,
          12'b010011100011,
          12'b010011100101,
          12'b010111100001,
          12'b010111100011,
          12'b010111100101,
          12'b1xxx00110100,
          12'b1xxx00110110,
          12'b1xxx00110111,
          12'b1xxx00111110,
          12'b1xxx00111111,
          12'b1xxx00xx0111,
          12'b1xxx00xx1111,
          12'b1xxx01100111,
          12'b1xxx01101111,
          12'b1xxx01110110,
          12'b1xxx01xxx000,
          12'b1xxx01xxx001,
          12'b1xxx10000010,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100001,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10100100,
          12'b1xxx10101000,
          12'b1xxx10101001,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10101100,
          12'b1xxx10110000,
          12'b1xxx10110001,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111001,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: pc_sel = `PC_NUL;
          12'b010000100001,
          12'b010000100010,
          12'b010000100110,
          12'b010000101010,
          12'b010000101110,
          12'b010000110001,
          12'b010000110100,
          12'b010000110101,
          12'b010000110110,
          12'b010000110111,
          12'b010000111110,
          12'b010000111111,
          12'b010000xx0111,
          12'b010000xx1111,
          12'b010001110xxx,
          12'b010001xxx110,
          12'b010010000110,
          12'b010010001110,
          12'b010010010110,
          12'b010010011110,
          12'b010010100110,
          12'b010010101110,
          12'b010010110110,
          12'b010010111110,
          12'b010011101001,
          12'b010100100001,
          12'b010100100010,
          12'b010100100110,
          12'b010100101010,
          12'b010100101110,
          12'b010100110001,
          12'b010100110100,
          12'b010100110101,
          12'b010100110110,
          12'b010100110111,
          12'b010100111110,
          12'b010100111111,
          12'b010100xx0111,
          12'b010100xx1111,
          12'b010101110xxx,
          12'b010101xxx110,
          12'b010110000110,
          12'b010110001110,
          12'b010110010110,
          12'b010110011110,
          12'b010110100110,
          12'b010110101110,
          12'b010110110110,
          12'b010110111110,
          12'b010111101001,
          12'b010011001011, //DD+CB prefix
          12'b010111001011, //FD+CB prefix
          12'b1xxx00110010,
          12'b1xxx00110011,
          12'b1xxx00xx0010,
          12'b1xxx00xx0011,
          12'b1xxx00xxx000,
          12'b1xxx00xxx001,
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b1xxx01010100,
          12'b1xxx01010101,
          12'b1xxx01100100,
          12'b1xxx01100101,
          12'b1xxx01100110,
          12'b1xxx01110100,
          12'b1xxx01xx1011,
          12'b1xxx01xx0011: pc_sel = `PC_LD;
          default:          pc_sel = `PC_NILD;
        endcase
      end
      `OF2A,
      `IF3A: pc_sel = `PC_LD;
      `RD1B,
      `RD2B: pc_sel = `PC_INT;
      `WR2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011001101,
          12'b000011xxx100,
          12'b000011xxx111,
          12'b0001xxxxxxxx: pc_sel = `PC_LD;
          default:          pc_sel = `PC_NUL;
        endcase
      end
      `PCA: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000010000: pc_sel = (tflg_reg) ? `PC_NUL : `PC_LD;
          12'b000000011000,
          12'b0000001xx000,
          12'b000011000011,
          12'b000011001001,
          12'b000011xxx000,
          12'b000011xxx010,
          12'b1xxx01000101,
          12'b1xxx01001101: pc_sel = `PC_LD;
          default:          pc_sel = `PC_NUL;
        endcase
      end
      `PCO: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011101001,
          12'b010011101001,
          12'b010111101001,
          12'b1xxx10010010,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10110000,
          12'b1xxx10110001,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111001,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: pc_sel = `PC_LD;
          default:          pc_sel = `PC_NUL;
        endcase
      end
      `IF1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b0001xxxxxxxx,
          12'b1xxx01000101,
          12'b1xxx01001101: pc_sel = `PC_LD;
          12'b1xxx10010010,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10110000,
          12'b1xxx10110001,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111001,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: pc_sel = `PC_NILD2;
          default:          pc_sel = `PC_NILD;
          endcase
        end
      `HLTA:                pc_sel = `PC_INT;
      `DMA1:                pc_sel = `PC_DMA;
      default:              pc_sel = `PC_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  interrupt ack and dma ack                                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `IF1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b000011110011,
          12'b0001xxxxxxxx: ld_inta = 1'b0;
          default:          ld_inta = 1'b1;
          endcase
        end
      default:              ld_inta = 1'b0;
      endcase
    end

  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `IF1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b000011110011,
          12'b0001xxxxxxxx: ld_dmaa = 1'b0;
          default:          ld_dmaa = 1'b1;
          endcase
        end
      `HLTB,
      `DMA2:                ld_dmaa = 1'b1;
      default:              ld_dmaa = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  data input register control                                                          */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `OF1B:                di_ctl = `DI_DI10;
      `OF2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b010000110110,
          12'b010100110110: di_ctl = `DI_DI0;
          default:          di_ctl = `DI_DI1;
          endcase
        end
      `RD1B:                di_ctl = `DI_DI0;
      `RD2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000101010,
          12'b000011001001,
          12'b000011100011,
          12'b000011xxx000,
          12'b000011xx0001,
          12'b0001xxxxxxxx,
          12'b010000101010,
          12'b010000110001,
          12'b010000110111,
          12'b010000xx0111,
          12'b010011100001,
          12'b010011100011,
          12'b010100101010,
          12'b010100110001,
          12'b010100110111,
          12'b010100xx0111,
          12'b010111100001,
          12'b010111100011,
          12'b1xxx00110110,
          12'b1xxx00110111,
          12'b1xxx00xx0111,
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b1xxx01xx1011: di_ctl = `DI_DI1;
          default:          di_ctl = `DI_DI0;
          endcase
        end
      `INTB:                di_ctl = `DI_DI0;
      default:              di_ctl = `DI_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  data output register control                                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `WR1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011001101,
          12'b000011xxx100,
          12'b000011xx0101,
          12'b000011xxx111,
          12'b0001xxxxxxxx,
          12'b010011100101,
          12'b010111100101,
          12'b1xxx01100101,
          12'b1xxx01100110: do_ctl = `DO_MSB;
          12'b1xxx10000011,
          12'b1xxx10001011,
          12'b1xxx10010011,
          12'b1xxx10011011,
          12'b1xxx10100011,
          12'b1xxx10100100,
          12'b1xxx10101011,
          12'b1xxx10101100,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000011,
          12'b1xxx11001011: do_ctl = `DO_IO;
          default:          do_ctl = `DO_LSB;
          endcase
        end
      `WR2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000100010,
          12'b000011100011,
          12'b010000100010,
          12'b010000111110,
          12'b010000111111,
          12'b010000xx1111,
          12'b010011100011,
          12'b010100100010,
          12'b010100111110,
          12'b010100111111,
          12'b010100xx1111,
          12'b010111100011,
          12'b1xxx00111110,
          12'b1xxx00111111,
          12'b1xxx00xx1111,
          12'b1xxx01xx0011: do_ctl = `DO_MSB;
          12'b000011010011,
          12'b1xxx00xxx001,
          12'b1xxx01xxx001,
          12'b1xxx10000011,
          12'b1xxx10001011,
          12'b1xxx10010011,
          12'b1xxx10011011,
          12'b1xxx10100011,
          12'b1xxx10101011,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx11000011,
          12'b1xxx11001011,
          12'b1xxx10111011: do_ctl = `DO_IO;
          default:          do_ctl = `DO_LSB;
          endcase
        end
      default:              do_ctl = `DO_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  alu operation control                                                                */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg or carry_bit or par_bit or sign_bit or
            zero_bit) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1: begin
        casex (inst_reg) //synopsys parallel_case
          8'b00xx0011,
          8'b00xx1001,
          8'b00xx1011,
          8'b11100011,
          8'b11xx0101,
          8'b11xxx111:      aluop_sel = `ALUOP_ADD;
          8'b10001xxx:      aluop_sel = `ALUOP_BADC;
          8'b00010000,
          8'b00xxx100,
          8'b10000xxx:      aluop_sel = `ALUOP_BADD;
          8'b10100xxx:      aluop_sel = `ALUOP_BAND;
          8'b00xxx101:      aluop_sel = `ALUOP_BDEC;
          8'b10110xxx:      aluop_sel = `ALUOP_BOR;
          8'b10011xxx:      aluop_sel = `ALUOP_BSBC;
          8'b10010xxx,
          8'b10111xxx:      aluop_sel = `ALUOP_BSUB;
          8'b00101111,
          8'b10101xxx:      aluop_sel = `ALUOP_BXOR;
          8'b00111111:      aluop_sel = `ALUOP_CCF;
          8'b00100111:      aluop_sel = `ALUOP_DAA;
          8'b00010111:      aluop_sel = `ALUOP_RLA;
          8'b00000111:      aluop_sel = `ALUOP_RLCA;
          8'b00011111:      aluop_sel = `ALUOP_RRA;
          8'b00001111:      aluop_sel = `ALUOP_RRCA;
          8'b00110111:      aluop_sel = `ALUOP_SCF;
          default:          aluop_sel = `ALUOP_PASS;
          endcase
        end
      `IF2B:                aluop_sel = `ALUOP_ADD;
      `DEC2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01xx1010:  aluop_sel = `ALUOP_ADC;
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b010000100011,
          12'b010000101011,
          12'b010000xx1001,
          12'b010011100101,
          12'b010100100011,
          12'b010100101011,
          12'b010100xx1001,
          12'b010111100101: aluop_sel = `ALUOP_ADD;
          12'b1xxx01010111,
          12'b1xxx01011111: aluop_sel = `ALUOP_APAS;
          12'b010010001100,
          12'b010010001101,
          12'b010110001100,
          12'b010110001101: aluop_sel = `ALUOP_BADC;
          12'b010010000100,
          12'b010010000101,
          12'b010110000100,
          12'b010110000101,
          12'b010000100100,
          12'b010000101100,
          12'b010100100100,
          12'b010100101100: aluop_sel = `ALUOP_BADD;
          12'b010010100100,
          12'b010010100101,
          12'b010110100100,
          12'b010110100101,
          12'b001001xxxxxx,
          12'b001010xxxxxx,
          12'b1xxx00xxx100: aluop_sel = `ALUOP_BAND;
          12'b010000100101,
          12'b010000101101,
          12'b010100100101,
          12'b010100101101: aluop_sel = `ALUOP_BDEC;
          12'b010010110100,
          12'b010010110101,
          12'b010110110100,
          12'b010110110101,
          12'b001011xxxxxx: aluop_sel = `ALUOP_BOR;
          12'b010010011100,
          12'b010010011101,
          12'b010110011100,
          12'b010110011101: aluop_sel = `ALUOP_BSBC;
          12'b010010111100,
          12'b010010111101,
          12'b010110111100,
          12'b010110111101,
          12'b010010010100,
          12'b010010010101,
          12'b010110010100,
          12'b010110010101,
          12'b1xxx01000100: aluop_sel = `ALUOP_BSUB;
          12'b010010101100,
          12'b010010101101,
          12'b010110101100,
          12'b010110101101: aluop_sel = `ALUOP_BXOR;
          12'b1xxx01xx1100: aluop_sel = `ALUOP_MLT;
          12'b001000010xxx: aluop_sel = `ALUOP_RL;
          12'b001000000xxx: aluop_sel = `ALUOP_RLC;
          12'b001000011xxx: aluop_sel = `ALUOP_RR;
          12'b001000001xxx: aluop_sel = `ALUOP_RRC;
          12'b1xxx01xx0010: aluop_sel = `ALUOP_SBC;
          12'b001000100xxx: aluop_sel = `ALUOP_SLA;
          12'b001000110xxx: aluop_sel = `ALUOP_SLL;
          12'b001000101xxx: aluop_sel = `ALUOP_SRA;
          12'b001000111xxx: aluop_sel = `ALUOP_SRL;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `OF1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000100000: aluop_sel = ( !zero_bit) ? `ALUOP_ADS : `ALUOP_ADD;
          12'b000000101000: aluop_sel = (  zero_bit) ? `ALUOP_ADS : `ALUOP_ADD;
          12'b000000110000: aluop_sel = (!carry_bit) ? `ALUOP_ADS : `ALUOP_ADD;
          12'b000000111000: aluop_sel = ( carry_bit) ? `ALUOP_ADS : `ALUOP_ADD;
          12'b000000010000,
          12'b000000011000: aluop_sel = `ALUOP_ADS;
          12'b1xxx01110100,
          12'b000000110110: aluop_sel = `ALUOP_PASS;
          default:          aluop_sel = `ALUOP_ADD;
        endcase
      end
      `OF2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b010000110110,
          12'b010100110110: aluop_sel = `ALUOP_ADS;
          default:          aluop_sel = `ALUOP_ADD;
        endcase
      end
      `OF2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000xx0001,
          12'b010000100001,
          12'b010100100001: aluop_sel = `ALUOP_ADD;
          12'b000011000010,
          12'b000011000100: aluop_sel = ( !zero_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          12'b000011001010,
          12'b000011001100: aluop_sel = (  zero_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          12'b000011010010,
          12'b000011010100: aluop_sel = (!carry_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          12'b000011011010,
          12'b000011011100: aluop_sel = ( carry_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          12'b000011100010,
          12'b000011100100: aluop_sel = (  !par_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          12'b000011101010,
          12'b000011101100: aluop_sel = (   par_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          12'b000011110010,
          12'b000011110100: aluop_sel = ( !sign_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          12'b000011111010,
          12'b000011111100: aluop_sel = (  sign_bit) ? `ALUOP_PASS : `ALUOP_ADD;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `IF3A:                aluop_sel = `ALUOP_ADS;
      `ADR1: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01100101,
          12'b1xxx01100110: aluop_sel = `ALUOP_ADD;
          12'b000000100010,
          12'b000000101010,
          12'b000000110010,
          12'b000000111010,
          12'b000011010011,
          12'b000011011011,
          12'b0001xxxxxxxx,
          12'b010000100010,
          12'b010000101010,
          12'b010100100010,
          12'b010100101010,
          12'b1xxx00xxx000,
          12'b1xxx00xxx001,
          12'b1xxx01110100,
          12'b1xxx01xx1011,
          12'b1xxx01xx0011: aluop_sel = `ALUOP_PASS;
          default:          aluop_sel = `ALUOP_ADS;
        endcase
      end
      `ADR2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100001,
          12'b1xxx10101000,
          12'b1xxx10101001,
          12'b1xxx10110000,
          12'b1xxx10110001,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111001,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: aluop_sel = `ALUOP_ADD;
          12'b1xxx01100101,
          12'b1xxx01100110: aluop_sel = `ALUOP_ADS;
          12'b1xxx10000010,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010011,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10100010,
          12'b1xxx10101010,
          12'b1xxx10110010,
          12'b1xxx10111010: aluop_sel = `ALUOP_BADD;
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx10100011,
          12'b1xxx10101011,
          12'b1xxx10110011,
          12'b1xxx10111011: aluop_sel = `ALUOP_BAND;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `RD1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000101010,
          12'b000011001001,
          12'b000011100011,
          12'b000011xxx000,
          12'b000011xx0001,
          12'b0001xxxxxxxx,
          12'b010000101010,
          12'b010000110001,
          12'b010000110111,
          12'b010000xx0111,
          12'b010011100001,
          12'b010011100011,
          12'b010100101010,
          12'b010100110001,
          12'b010100110111,
          12'b010100xx0111,
          12'b010111100001,
          12'b010111100011,
          12'b1xxx00110110,
          12'b1xxx00110111,
          12'b1xxx00xx0111,
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b1xxx01xx1011: aluop_sel = `ALUOP_ADD;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `RD1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: aluop_sel = `ALUOP_BAND;
          12'b1xxx10100001,
          12'b1xxx10101001,
          12'b1xxx10110001,
          12'b1xxx10111001: aluop_sel = `ALUOP_BSUB;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `RD2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011001001,
          12'b000011xxx000,
          12'b000011xx0001,
          12'b0001xxxxxxxx,
          12'b010011100001,
          12'b010111100001,
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10100100,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101100,
          12'b1xxx10110000,
          12'b1xxx10110010,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111010,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11001010: aluop_sel = `ALUOP_ADD;
          12'b1xxx10000011,
          12'b1xxx10001011,
          12'b1xxx10010011,
          12'b1xxx10011011: aluop_sel = `ALUOP_BADD;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `RD2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000110100,
          12'b000000xxx100,
          12'b010000110100,
          12'b010100110100: aluop_sel = `ALUOP_BADD;
          12'b001010xxx110,
          12'b001010xxxxxx,
          12'b011010xxx110,
          12'b011110xxx110,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: aluop_sel = `ALUOP_BAND;
          12'b000000110101,
          12'b000000xxx101,
          12'b010000110101,
          12'b010100110101: aluop_sel = `ALUOP_BDEC;
          12'b001011xxx110,
          12'b001011xxxxxx,
          12'b011011xxx110,
          12'b011111xxx110: aluop_sel = `ALUOP_BOR;
          12'b1xxx10100001,
          12'b1xxx10101001,
          12'b1xxx10110001,
          12'b1xxx10111001: aluop_sel = `ALUOP_BSUB;
          12'b000011001001,
          12'b000011100011,
          12'b000011xxx000,
          12'b0001xxxxxxxx,
          12'b010011100011,
          12'b010111100011,
          12'b1xxx01000101,
          12'b1xxx01001101,
          12'b1xxx10000010,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100100,
          12'b1xxx10101000,
          12'b1xxx10101100,
          12'b1xxx10110000,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: aluop_sel = `ALUOP_PASS;
          12'b0x1x00000xxx: aluop_sel = `ALUOP_RLC;
          12'b0x1x00001xxx: aluop_sel = `ALUOP_RRC;
          12'b0x1x00010xxx: aluop_sel = `ALUOP_RL;
          12'b0x1x00011xxx: aluop_sel = `ALUOP_RR;
          12'b0x1x00100xxx: aluop_sel = `ALUOP_SLA;
          12'b0x1x00101xxx: aluop_sel = `ALUOP_SRA;
          12'b0x1x00110xxx: aluop_sel = `ALUOP_SLL;
          12'b0x1x00111xxx: aluop_sel = `ALUOP_SRL;
          12'b1xxx01101111: aluop_sel = `ALUOP_RLD1;
          12'b1xxx01100111: aluop_sel = `ALUOP_RRD1;
          default:          aluop_sel = `ALUOP_ADD;
        endcase
      end
      `WR1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10100010,
          12'b1xxx10101010,
          12'b1xxx10110010,
          12'b1xxx10111010,
          12'b1xxx11000010,
          12'b1xxx11001010: aluop_sel = `ALUOP_PASS;
          12'b1xxx10100100,
          12'b1xxx10101100: aluop_sel = `ALUOP_BADD;
          default:          aluop_sel = `ALUOP_ADD;
        endcase
      end
      `WR1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10011011,
          12'b1xxx10010011,
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110000,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx10111000: aluop_sel = `ALUOP_ADD;
          12'b1xxx10001011,
          12'b1xxx10000011,
          12'b1xxx10010010,
          12'b1xxx10011010,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: aluop_sel = `ALUOP_BADD;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `WR2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx100xx011,
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx11000011,
          12'b1xxx11001011,
          12'b1xxx10100000,
          12'b1xxx10100011,
          12'b1xxx10101000,
          12'b1xxx10101011,
          12'b1xxx10110000,
          12'b1xxx10110011,
          12'b1xxx10111000,
          12'b1xxx10111011: aluop_sel = `ALUOP_ADD;
          12'b000011xxx111,
          12'b0001xxxxxxxx: aluop_sel = `ALUOP_APAS;
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10011010,
          12'b1xxx10100100,
          12'b1xxx10101100: aluop_sel = `ALUOP_BADD;
          default:          aluop_sel = `ALUOP_PASS;
        endcase
      end
      `WR2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx100xx011,
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10011010,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: aluop_sel = `ALUOP_BADD;
          default:          aluop_sel = `ALUOP_ADD;
        endcase
      end
      `PCA,
      `PCO:                 aluop_sel = `ALUOP_ADD;
      `IF1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10110000,
          12'b1xxx10110010,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111010,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: aluop_sel = `ALUOP_ADD;
          12'b1xxx00011010,
          12'b1xxx01010100,
          12'b1xxx01010101,
          12'b1xxx00110010,
          12'b1xxx00110011,
          12'b1xxx00xx0010,
          12'b1xxx00xx0011: aluop_sel = `ALUOP_ADS;
          12'b000010001xxx,
          12'b000011001110,
          12'b010x10001110: aluop_sel = `ALUOP_BADC;
          12'b000010000xxx,
          12'b000011000110,
          12'b010x10000110,
          12'b1xxx100xx011,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx10100011,
          12'b1xxx10101011,
          12'b1xxx10110011,
          12'b1xxx10111011: aluop_sel = `ALUOP_BADD;
          12'b000010100xxx,
          12'b0x1x01xxxxxx,
          12'b010x10100110,
          12'b000011100110,
          12'b1xxx00110100,
          12'b1xxx00xxx000,
          12'b1xxx011x0100,
          12'b1xxx01xxx000: aluop_sel = `ALUOP_BAND;
          12'b000010110xxx,
          12'b010x10110110,
          12'b000011110110: aluop_sel = `ALUOP_BOR;
          12'b000010011xxx,
          12'b010x10011110,
          12'b000011011110: aluop_sel = `ALUOP_BSBC;
          12'b000010010xxx,
          12'b000010111xxx,
          12'b000011010110,
          12'b010x10010110,
          12'b010x10111110,
          12'b000011111110: aluop_sel = `ALUOP_BSUB;
          12'b000010101xxx,
          12'b010x10101110,
          12'b000011101110: aluop_sel = `ALUOP_BXOR;
          12'b1xxx01101111: aluop_sel = `ALUOP_RLD2;
          12'b1xxx01100111: aluop_sel = `ALUOP_RRD2;
          default:          aluop_sel = `ALUOP_PASS;
          endcase
        end
      `INTB:                aluop_sel = `ALUOP_PASS;
      default:              aluop_sel = `ALUOP_ADD;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  alu a input control                                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg or carry_bit or par_bit or sign_bit or
            tflg_reg or zero_bit) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1: begin
        casex (inst_reg) //synopsys parallel_case
          8'b10000xxx,
          8'b10001xxx,
          8'b10010xxx,
          8'b10011xxx,
          8'b10100xxx,
          8'b10101xxx,
          8'b10110xxx,
          8'b10111xxx:      alua_sel = `ALUA_AA;
          8'b00100111:      alua_sel = `ALUA_DAA;
          8'b00xx1001:      alua_sel = `ALUA_HL;
          8'b00010000,
          8'b00101111,
          8'b00xxx101,
          8'b00xx1011,
          8'b11xx0101,
          8'b11xxx111:      alua_sel = `ALUA_M1;
          default:          alua_sel = `ALUA_ONE;
          endcase
        end
      `DEC2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b001001xxxxxx,
          12'b001010xxxxxx,
          12'b001011xxxxxx: alua_sel = `ALUA_BIT;
          12'b1xxx01xx0010,
          12'b1xxx01xx1010: alua_sel = `ALUA_HL;
          12'b1xxx01010111: alua_sel = `ALUA_II;
          12'b010000xx1001: alua_sel = `ALUA_IX;
          12'b010100xx1001: alua_sel = `ALUA_IY;
          12'b010000100101,
          12'b010000101011,
          12'b010000101101,
          12'b010011100101,
          12'b010100100101,
          12'b010100101011,
          12'b010100101101,
          12'b1xxx10101100,
          12'b010111100101: alua_sel = `ALUA_M1;
          12'b1xxx10100100,
          12'b010000100100,
          12'b010000101100,
          12'b010000100011,
          12'b010100100100,
          12'b010100101100,
          12'b010100100011: alua_sel = `ALUA_ONE;
          12'b1xxx01011111: alua_sel = `ALUA_RR;
          12'b1xxx01000100: alua_sel = `ALUA_ZER;
          default:          alua_sel = `ALUA_AA;
        endcase
      end
      `OF1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000100000: alua_sel = ( !zero_bit) ? `ALUA_PC : `ALUA_ONE;
          12'b000000101000: alua_sel = (  zero_bit) ? `ALUA_PC : `ALUA_ONE;
          12'b000000110000: alua_sel = (!carry_bit) ? `ALUA_PC : `ALUA_ONE;
          12'b000000111000: alua_sel = ( carry_bit) ? `ALUA_PC : `ALUA_ONE;
          12'b000000010000,
          12'b000000011000: alua_sel = `ALUA_PC;
          default:          alua_sel = `ALUA_ONE;
        endcase
      end
      `OF2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b010000110110: alua_sel = `ALUA_IX;
          12'b010100110110: alua_sel = `ALUA_IY;
          default:          alua_sel = `ALUA_M1;
        endcase
      end
      `IF3A:                alua_sel = (page_reg[0]) ? `ALUA_IY : `ALUA_IX;
      `ADR1: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011010011: alua_sel = `ALUA_M1;
          12'b1xxx01100101,
          12'b1xxx01100110: alua_sel = `ALUA_M1;
          default:          alua_sel = (page_reg[0]) ? `ALUA_IY : `ALUA_IX;
        endcase
      end
      `ADR2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01100101: alua_sel = `ALUA_IX;
          12'b1xxx01100110: alua_sel = `ALUA_IY;
          default:          alua_sel = `ALUA_M1;
        endcase
      end
      `RD1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10100001,
          12'b1xxx10101001,
          12'b1xxx10110001,
          12'b1xxx10111001: alua_sel = `ALUA_AA;
          default:          alua_sel = `ALUA_M1;
        endcase
      end
      `RD2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b0001xxxxxxxx,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101100,
          12'b1xxx10111000,
          12'b1xxx10111010,
          12'b1xxx10111100,
          12'b1xxx11001010,
          12'b1xxx11001011: alua_sel = `ALUA_M1;
          default:          alua_sel = `ALUA_ONE;
        endcase
      end
      `RD2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01100111,
          12'b1xxx01101111,
          12'b1xxx10100001,
          12'b1xxx10101001,
          12'b1xxx10110001,
          12'b1xxx10111001: alua_sel = `ALUA_AA;
          12'b0x1x1xxxxxxx: alua_sel = `ALUA_BIT;
          12'b000000xxx101,
          12'b010000110101,
          12'b010100110101,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: alua_sel = `ALUA_M1;
          default:          alua_sel = `ALUA_ONE;
        endcase
      end
      `WR1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011001101,
          12'b000011xxx100,
          12'b000011xx0101,
          12'b000011xxx111,
          12'b0001xxxxxxxx,
          12'b010011100101,
          12'b010111100101,
          12'b1xxx01100101,
          12'b1xxx01100110,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10101000,
          12'b1xxx10101011,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx10111000,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11001010,
          12'b1xxx11001011: alua_sel = `ALUA_M1;
          default:          alua_sel = `ALUA_ONE;
        endcase
      end
      `WR1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10000010,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10100100,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10101100: alua_sel = `ALUA_ONE;
          default:          alua_sel = `ALUA_M1;
        endcase
      end
      `WR2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b0001xxxxxxxx: alua_sel = `ALUA_INT;
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10101000,
          12'b1xxx10101011,
          12'b1xxx10101100,
          12'b1xxx10111000,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11001010,
          12'b1xxx11001011: alua_sel = `ALUA_M1;
          12'b000011xxx111: alua_sel = `ALUA_RST;
          default:          alua_sel = `ALUA_ONE;
        endcase
      end
      `WR2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10000010,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10100100,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10101100,
          12'b1xxx10110000,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10110100,
          12'b1xxx10111000,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011: alua_sel = `ALUA_M1;
          default:          alua_sel = `ALUA_ONE;
        endcase
      end
      `BLK1: begin
        alua_sel = (inst_reg[3]) ? `ALUA_M1 : `ALUA_ONE;
      end
      `BLK2: begin
        alua_sel = (inst_reg[4]) ? `ALUA_M1 : `ALUA_ONE;
      end
      `PCA:                 alua_sel = (tflg_reg) ? `ALUA_ZER : `ALUA_M2;
      `IF1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b0x1x01xxxxxx: alua_sel = `ALUA_BIT;
          12'b1xxx00110010,
          12'b1xxx00xx0010,
          12'b1xxx01010101: alua_sel = `ALUA_IX;
          12'b1xxx00110011,
          12'b1xxx00xx0011,
          12'b1xxx01010100: alua_sel = `ALUA_IY;
          12'b1xxx00xxx000,
          12'b1xxx01xxx000,
          12'b1xxx10001010,
          12'b1xxx10001011,
          12'b1xxx10001100,
          12'b1xxx10011010,
          12'b1xxx10011011,
          12'b1xxx10011100,
          12'b1xxx10100011,
          12'b1xxx10101000,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10101100,
          12'b1xxx10110011,
          12'b1xxx10111000,
          12'b1xxx10111010,
          12'b1xxx10111011,
          12'b1xxx10111100,
          12'b1xxx11001010,
          12'b1xxx11001011: alua_sel = `ALUA_M1;
          12'b1xxx10000010,
          12'b1xxx10000011,
          12'b1xxx10000100,
          12'b1xxx10010010,
          12'b1xxx10010011,
          12'b1xxx10010100,
          12'b1xxx10100000,
          12'b1xxx10100010,
          12'b1xxx10100100,
          12'b1xxx10110000,
          12'b1xxx10110010,
          12'b1xxx10110100,
          12'b1xxx11000010,
          12'b1xxx11000011: alua_sel = `ALUA_ONE;
          12'b1xxx01110100: alua_sel = `ALUA_TMP;
          default:          alua_sel = `ALUA_AA;
          endcase
        end
      `INTA:                alua_sel = `ALUA_M1;
      default:              alua_sel = `ALUA_ONE;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  alu b input control                                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (inst_reg or page_reg or state_reg or carry_bit or par_bit or sign_bit or
            zero_bit) begin
    casex (state_reg) //synopsys parallel_case
      `DEC1: begin
        casex (inst_reg) //synopsys parallel_case
          8'b00000111,
          8'b00001111,
          8'b00010111,
          8'b00011111,
          8'b00100111,
          8'b00101111:      alub_sel = `ALUB_AA;
          8'b00010000:      alub_sel = `ALUB_BB;
          8'b00000010,
          8'b00001010:      alub_sel = `ALUB_BC;
          8'b00010010,
          8'b00011010,
          8'b11101011:      alub_sel = `ALUB_DE;
          8'b11101001,
          8'b11111001:      alub_sel = `ALUB_HL;
          8'b01xxx000,
          8'b10xxx000:      alub_sel = `ALUB_BB;
          8'b01xxx001,
          8'b10xxx001:      alub_sel = `ALUB_CC;
          8'b01xxx010,
          8'b10xxx010:      alub_sel = `ALUB_DD;
          8'b01xxx011,
          8'b10xxx011:      alub_sel = `ALUB_EE;
          8'b01xxx100,
          8'b10xxx100:      alub_sel = `ALUB_HH;
          8'b01xxx101,
          8'b10xxx101:      alub_sel = `ALUB_LL;
          8'b01xxx111,
          8'b10xxx111:      alub_sel = `ALUB_AA;
          8'b0000010x:      alub_sel = `ALUB_BB;
          8'b0000110x:      alub_sel = `ALUB_CC;
          8'b0001010x:      alub_sel = `ALUB_DD;
          8'b0001110x:      alub_sel = `ALUB_EE;
          8'b0010010x:      alub_sel = `ALUB_HH;
          8'b0010110x:      alub_sel = `ALUB_LL;
          8'b0011110x:      alub_sel = `ALUB_AA;
          8'b00000011,
          8'b00001001,
          8'b00001011:      alub_sel = `ALUB_BC;
          8'b00010011,
          8'b00011001,
          8'b00011011:      alub_sel = `ALUB_DE;
          8'b00100011,
          8'b00101001,
          8'b00101011:      alub_sel = `ALUB_HL;
          8'b00110011,
          8'b00111001,
          8'b00111011:      alub_sel = `ALUB_SP;
          8'b11xx0101,
          8'b11xxx111:      alub_sel = `ALUB_SP;
          default:          alub_sel = `ALUB_PC;
          endcase
        end
      `IF2B:                alub_sel = `ALUB_PC;
      `DEC2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01000100,
          12'b1xxx01000111,
          12'b1xxx01001111: alub_sel = `ALUB_AA;
          12'b1xxx01xxx000,
          12'b1xxx01xxx001,
          12'b1xxx10000100,
          12'b1xxx10001100,
          12'b1xxx10100010,
          12'b1xxx10101010,
          12'b1xxx10110010,
          12'b1xxx10111010: alub_sel = `ALUB_BC;
          12'b010000100011,
          12'b010000101011,
          12'b010011101001,
          12'b010011111001: alub_sel = `ALUB_IX;
          12'b010000100100,
          12'b010000100101,
          12'b0100010xx100,12'b01000110x100,12'b010001111100,
          12'b010010000100,
          12'b010010001100,
          12'b010010010100,
          12'b010010011100,
          12'b010010100100,
          12'b010010101100,
          12'b010010110100,
          12'b010010111100: alub_sel = `ALUB_IXH;
          12'b010100100100,
          12'b010100100101,
          12'b0101010xx100,12'b01010110x100,12'b010101111100,
          12'b010110000100,
          12'b010110001100,
          12'b010110010100,
          12'b010110011100,
          12'b010110100100,
          12'b010110101100,
          12'b010110110100,
          12'b010110111100: alub_sel = `ALUB_IYH;
          12'b010000101100,
          12'b010000101101,
          12'b0100010xx101,12'b01000110x101,12'b010001111101,
          12'b010010000101,
          12'b010010001101,
          12'b010010010101,
          12'b010010011101,
          12'b010010100101,
          12'b010010101101,
          12'b010010110101,
          12'b010010111101: alub_sel = `ALUB_IXL;
          12'b010100101100,
          12'b010100101101,
          12'b0101010xx101,12'b01010110x101,12'b010101111101,
          12'b010110000101,
          12'b010110001101,
          12'b010110010101,
          12'b010110011101,
          12'b010110100101,
          12'b010110101101,
          12'b010110110101,
          12'b010110111101: alub_sel = `ALUB_IYL;
          12'b010100100011,
          12'b010100101011,
          12'b010111101001,
          12'b010111111001: alub_sel = `ALUB_IY;
          12'b1xxx01000101,
          12'b1xxx01001101: alub_sel = `ALUB_PC;
          12'b010x0110x000,
          12'b1xxx00000100,
          12'b0010xxxxx000: alub_sel = `ALUB_BB;
          12'b010x0110x001,
          12'b1xxx00001100,
          12'b1xxx10000010,
          12'b1xxx10001010,
          12'b1xxx10010010,
          12'b1xxx10011010,
          12'b0010xxxxx001: alub_sel = `ALUB_CC;
          12'b010x0110x010,
          12'b1xxx00010100,
          12'b0010xxxxx010: alub_sel = `ALUB_DD;
          12'b010x0110x011,
          12'b1xxx00011100,
          12'b0010xxxxx011: alub_sel = `ALUB_EE;
          12'b1xxx00100100,
          12'b0010xxxxx100: alub_sel = `ALUB_HH;
          12'b1xxx00101100,
          12'b0010xxxxx101: alub_sel = `ALUB_LL;
          12'b010x0110x111,
          12'b1xxx00111100,
          12'b0010xxxxx111: alub_sel = `ALUB_AA;
          12'b1xxx01001100,
          12'b1xxx0100x010: alub_sel = `ALUB_BC;
          12'b1xxx01011100,
          12'b1xxx0101x010: alub_sel = `ALUB_DE;
          12'b1xxx01111100,
          12'b1xxx0111x010: alub_sel = `ALUB_SP;
          12'b010011100101,
          12'b010111100101: alub_sel = `ALUB_SP;
          12'b010x00001001: alub_sel = `ALUB_BC;
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11001010,
          12'b010x00011001: alub_sel = `ALUB_DE;
          12'b010000101001: alub_sel = `ALUB_IX;
          12'b010100101001: alub_sel = `ALUB_IY;
          12'b010x00111001: alub_sel = `ALUB_SP;
          default:          alub_sel = `ALUB_HL;
        endcase
      end
      `OF1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01110100,
          12'b000000010000,
          12'b000000011000,
          12'b000000110110: alub_sel = `ALUB_DIN;
          12'b000000100000: alub_sel = ( !zero_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000000101000: alub_sel = (  zero_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000000110000: alub_sel = (!carry_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000000111000: alub_sel = ( carry_bit) ? `ALUB_DIN : `ALUB_PC;
          default:          alub_sel = `ALUB_PC;
        endcase
      end
      `OF2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b010000110110,
          12'b010100110110: alub_sel = `ALUB_DIN;
          default:          alub_sel = `ALUB_SP;
        endcase
      end
      `OF2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011000011,
          12'b010000110110,
          12'b010100110110: alub_sel = `ALUB_DIN;
          12'b000011000010: alub_sel = ( !zero_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011001010: alub_sel = (  zero_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011010010: alub_sel = (!carry_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011011010: alub_sel = ( carry_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011100010: alub_sel = (  !par_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011101010: alub_sel = (   par_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011110010: alub_sel = ( !sign_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011111010: alub_sel = (  sign_bit) ? `ALUB_DIN : `ALUB_PC;
          12'b000011001101: alub_sel = `ALUB_PCH;
          12'b000011000100: alub_sel = ( !zero_bit) ? `ALUB_PCH : `ALUB_PC;
          12'b000011001100: alub_sel = (  zero_bit) ? `ALUB_PCH : `ALUB_PC;
          12'b000011010100: alub_sel = (!carry_bit) ? `ALUB_PCH : `ALUB_PC;
          12'b000011011100: alub_sel = ( carry_bit) ? `ALUB_PCH : `ALUB_PC;
          12'b000011100100: alub_sel = (  !par_bit) ? `ALUB_PCH : `ALUB_PC;
          12'b000011101100: alub_sel = (   par_bit) ? `ALUB_PCH : `ALUB_PC;
          12'b000011110100: alub_sel = ( !sign_bit) ? `ALUB_PCH : `ALUB_PC;
          12'b000011111100: alub_sel = (  sign_bit) ? `ALUB_PCH : `ALUB_PC;
          default:          alub_sel = `ALUB_PC;
        endcase
      end
      `IF3A:                alub_sel = `ALUB_DIN;
      `ADR1: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx01110100: alub_sel = `ALUB_CC;
          12'b000011010011,
          12'b000011011011: alub_sel = `ALUB_IO;
          12'b1xxx01100101,
          12'b1xxx01100110: alub_sel = `ALUB_SP;
          12'b0001xxxxxxxx: alub_sel = `ALUB_TMP;
          default:          alub_sel = `ALUB_DIN;
        endcase
      end
      `ADR2: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000000000010,
          12'b000000010010,
          12'b000000110010,
          12'b000011010011: alub_sel = `ALUB_AA;
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10011010,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx100xx011,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: alub_sel = `ALUB_BB;
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011,
          12'b1xxx10100000,
          12'b1xxx10100001,
          12'b1xxx10101000,
          12'b1xxx10101001,
          12'b1xxx10110000,
          12'b1xxx10110001,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx10111000,
          12'b1xxx10111001: alub_sel = `ALUB_BC;
          12'b1xxx01100101,
          12'b1xxx01100110: alub_sel = `ALUB_DIN;
          12'b010000100010: alub_sel = `ALUB_IX;
          12'b010011100101: alub_sel = `ALUB_IXH;
          12'b010000111111,
          12'b010100111110,
          12'b1xxx00111111: alub_sel = `ALUB_IXL;
          12'b010100100010: alub_sel = `ALUB_IY;
          12'b010111100101: alub_sel = `ALUB_IYH;
          12'b010000111110,
          12'b010100111111,
          12'b1xxx00111110: alub_sel = `ALUB_IYL;
          12'b000011xxx111: alub_sel = `ALUB_PCH;
          12'b000001xxx000,
          12'b010x01110000,
          12'b1xxx00000001,
          12'b1xxx01000001: alub_sel = `ALUB_BB;
          12'b010000001111,
          12'b010100001111,
          12'b1xxx00001111,
          12'b000001xxx001,
          12'b010x01110001,
          12'b1xxx01110100,
          12'b1xxx00001001,
          12'b1xxx01001001: alub_sel = `ALUB_CC;
          12'b000001xxx010,
          12'b010x01110010,
          12'b1xxx00010001,
          12'b1xxx01010001: alub_sel = `ALUB_DD;
          12'b010000011111,
          12'b010100011111,
          12'b1xxx00011111,
          12'b000001xxx011,
          12'b010x01110011,
          12'b1xxx00011001,
          12'b1xxx01011001: alub_sel = `ALUB_EE;
          12'b000001xxx100,
          12'b010x01110100,
          12'b1xxx00100001,
          12'b1xxx01100001: alub_sel = `ALUB_HH;
          12'b010000101111,
          12'b010100101111,
          12'b1xxx00101111,
          12'b000001xxx101,
          12'b010x01110101,
          12'b1xxx00101001,
          12'b1xxx01101001: alub_sel = `ALUB_LL;
          12'b000001xxx111,
          12'b010x01110111,
          12'b1xxx00111001,
          12'b1xxx01111001: alub_sel = `ALUB_AA;
          12'b1xxx01000011: alub_sel = `ALUB_BC;
          12'b1xxx01010011: alub_sel = `ALUB_DE;
          12'b1xxx01110011: alub_sel = `ALUB_SP;
          12'b000011000101: alub_sel = `ALUB_BB;
          12'b000011010101: alub_sel = `ALUB_DD;
          12'b000011100101: alub_sel = `ALUB_HH;
          12'b000011110101: alub_sel = `ALUB_AA;
          // PEA selects DIN above (signed displacement), not TMP.
          default:          alub_sel = `ALUB_HL;
        endcase
      end
      `RD1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx10100011,
          12'b1xxx10101011,
          12'b1xxx10110011,
          12'b1xxx10111011: alub_sel = `ALUB_BC;
          12'b1xxx100xx011: alub_sel = `ALUB_CC;
          12'b1xxx11000011,
          12'b1xxx11001011,
          12'b1xxx10100000,
          12'b1xxx10101000,
          12'b1xxx10110000,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx10111000: alub_sel = `ALUB_DE;
          12'b1xxx00110110,
          12'b1xxx00110111,
          12'b1xxx00xx0111,
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11001010,
          12'b1xxx10100001,
          12'b1xxx10100010,
          12'b1xxx10101001,
          12'b1xxx10101010,
          12'b1xxx10110001,
          12'b1xxx10110010,
          12'b1xxx10111001,
          12'b1xxx10111010: alub_sel = `ALUB_HL;
          12'b010000110001,
          12'b010000110111,
          12'b010000xx0111,
          12'b010100110001,
          12'b010100110111,
          12'b010100xx0111,
          12'b000000101010,
          12'b0001xxxxxxxx,
          12'b010000101010,
          12'b010100101010,
          12'b1xxx01xx1011: alub_sel = `ALUB_TMP;
          default:          alub_sel = `ALUB_SP;
        endcase
      end
      `RD1B: alub_sel = `ALUB_DIN;
      `RD2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx10100011,
          12'b1xxx10101011,
          12'b1xxx10110011,
          12'b1xxx10111011: alub_sel = `ALUB_BC;
          12'b1xxx01110100,
          12'b1xxx100xx011: alub_sel = `ALUB_CC;
          12'b1xxx11000011,
          12'b1xxx11001011,
          12'b1xxx10100000,
          12'b1xxx10101000,
          12'b1xxx10110000,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx10111000: alub_sel = `ALUB_DE;
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11001010,
          12'b001010xxxxxx,
          12'b1xxx10100001,
          12'b1xxx10100010,
          12'b1xxx10101001,
          12'b1xxx10101010,
          12'b1xxx10110001,
          12'b1xxx10110010,
          12'b1xxx10111001,
          12'b1xxx10111010: alub_sel = `ALUB_HL;
          12'b000011001001,
          12'b000011100011,
          12'b000011xxx000,
          12'b000011xx0001,
          12'b0001xxxxxxxx,
          12'b010011100001,
          12'b010011100011,
          12'b010111100001,
          12'b010111100011,
          12'b1xxx01000101,
          12'b1xxx01001101: alub_sel = `ALUB_SP;
          default:          alub_sel = `ALUB_TMP;
        endcase
      end
      `RD2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b000011100011: alub_sel = `ALUB_HL;
          12'b010011100011: alub_sel = `ALUB_IX;
          12'b010111100011: alub_sel = `ALUB_IY;
          12'b010000110001,
          12'b010000110111,
          12'b010000xx0111,
          12'b010100110001,
          12'b010100110111,
          12'b010100xx0111,
          12'b1xxx00110110,
          12'b1xxx00110111,
          12'b1xxx00xx0111,
          12'b000000001010,
          12'b000000011010,
          12'b000000101010,
          12'b000000111010,
          12'b000001xxxxxx,
          12'b000010000xxx,
          12'b000010001xxx,
          12'b000010010xxx,
          12'b000010011xxx,
          12'b000010100xxx,
          12'b000010101xxx,
          12'b000010110xxx,
          12'b000010111xxx,
          12'b000011011011,
          12'b000011xx0001,
          12'b001001xxx110,
          12'b001001xxxxxx,
          12'b010000101010,
          12'b010001xxx110,
          12'b010010000110,
          12'b010010001110,
          12'b010010010110,
          12'b010010011110,
          12'b010010100110,
          12'b010010101110,
          12'b010010110110,
          12'b010010111110,
          12'b010011100001,
          12'b010100101010,
          12'b010101xxx110,
          12'b010110000110,
          12'b010110001110,
          12'b010110010110,
          12'b010110011110,
          12'b010110100110,
          12'b010110101110,
          12'b010110110110,
          12'b010110111110,
          12'b010111100001,
          12'b011001xxx110,
          12'b011101xxx110,
          12'b1xxx00xxx000,
          12'b1xxx00xxx100,
          12'b1xxx01xxx000,
          12'b1xxx01xxx100,
          12'b1xxx01xx1011: alub_sel = `ALUB_PC;
          12'b0001xxxxxxxx: alub_sel = `ALUB_PCH;
          default:          alub_sel = `ALUB_DIN;
        endcase
      end
      `WR1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10100100,
          12'b1xxx10101100: alub_sel = `ALUB_BB;
          12'b1xxx10000100,
          12'b1xxx10001100,
          12'b1xxx10100010,
          12'b1xxx10101010,
          12'b1xxx10110010,
          12'b1xxx10111010: alub_sel = `ALUB_BC;
          12'b1xxx10000010,
          12'b1xxx10001010,
          12'b1xxx10010010,
          12'b1xxx10011010: alub_sel = `ALUB_CC;
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11001010: alub_sel = `ALUB_DE;
          12'b1xxx00111110,
          12'b1xxx00111111,
          12'b1xxx00xx1111,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx11000011,
          12'b1xxx11001011,
          12'b1xxx100xx011,
          12'b1xxx10100000,
          12'b1xxx10100011,
          12'b1xxx10101000,
          12'b1xxx10101011,
          12'b1xxx10110000,
          12'b1xxx10110011,
          12'b1xxx10111000,
          12'b1xxx10111011: alub_sel = `ALUB_HL;
          12'b010000111110,
          12'b010000111111,
          12'b010000xx1111,
          12'b010100111110,
          12'b010100111111,
          12'b010100xx1111,
          12'b000000100010,
          12'b010000100010,
          12'b010100100010,
          12'b1xxx01xx0011: alub_sel = `ALUB_TMP;
          default:          alub_sel = `ALUB_SP;
        endcase
      end
      `WR1B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10010010,
          12'b1xxx10011010,
          12'b010000001111,
          12'b010100001111,
          12'b1xxx00001111,
          12'b1xxx1001x011,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: alub_sel = `ALUB_BB;
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx10110000,
          12'b1xxx10111000: alub_sel = `ALUB_BC;
          12'b010000011111,
          12'b010100011111,
          12'b1xxx00011111: alub_sel = `ALUB_DD;
          12'b010000101111,
          12'b010100101111,
          12'b1xxx00101111,
          12'b000000100010,
          12'b000011100011: alub_sel = `ALUB_HH;
          12'b010011100101: alub_sel = `ALUB_IX;
          12'b010000111111,
          12'b010100111110,
          12'b1xxx00111111,
          12'b010000100010,
          12'b010011100011: alub_sel = `ALUB_IXH;
          12'b010111100101: alub_sel = `ALUB_IY;
          12'b010000111110,
          12'b010100111111,
          12'b1xxx00111110,
          12'b010100100010,
          12'b010111100011: alub_sel = `ALUB_IYH;
          12'b1xxx01000011: alub_sel = `ALUB_BC;
          12'b1xxx01010011: alub_sel = `ALUB_DE;
          12'b1xxx01100011: alub_sel = `ALUB_HL;
          12'b1xxx01110011: alub_sel = `ALUB_SP;
          12'b000011000101: alub_sel = `ALUB_BC;
          12'b000011010101: alub_sel = `ALUB_DE;
          12'b000011100101: alub_sel = `ALUB_HL;
          12'b000011110101: alub_sel = `ALUB_AF;
          12'b1xxx01100101,
          12'b1xxx01100110: alub_sel = `ALUB_TMP;
          default:          alub_sel = `ALUB_PC;
        endcase
      end
      `WR2A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10000010,
          12'b1xxx10001010,
          12'b1xxx10010010,
          12'b1xxx10011010: alub_sel = `ALUB_CC;
          12'b1xxx10100010,
          12'b1xxx10101010,
          12'b1xxx10110010,
          12'b1xxx10111010: alub_sel = `ALUB_BC;
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11001010: alub_sel = `ALUB_DE;
          12'b000011001101,
          12'b000011xxx100: alub_sel = `ALUB_DIN;
          default:          alub_sel = `ALUB_HL;
        endcase
      end
      `WR2B: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10011010,
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx100xx011,
          12'b1xxx10100010,
          12'b1xxx10100011,
          12'b1xxx10101010,
          12'b1xxx10101011,
          12'b1xxx10110010,
          12'b1xxx10110011,
          12'b1xxx10111010,
          12'b1xxx10111011: alub_sel = `ALUB_BB;
          12'b1xxx10010100,
          12'b1xxx10011100,
          12'b1xxx11000010,
          12'b1xxx11000011,
          12'b1xxx11001010,
          12'b1xxx11001011,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx10100000,
          12'b1xxx10101000,
          12'b1xxx10110000,
          12'b1xxx10111000: alub_sel = `ALUB_BC;
          default:          alub_sel = `ALUB_PC;
        endcase
      end
      `BLK1:                alub_sel = `ALUB_HL;
      `BLK2:                alub_sel = (inst_reg[4]) ? `ALUB_BC : `ALUB_PC;
      `PCA,
      `PCO:                 alub_sel = `ALUB_PC;
      `IF1A: begin
        casex ({page_reg, inst_reg}) //synopsys parallel_case
          12'b1xxx10100011,
          12'b1xxx10101011,
          12'b1xxx10110011,
          12'b1xxx10111011: alub_sel = `ALUB_BB;
          12'b1xxx10100100,
          12'b1xxx10101100,
          12'b1xxx100xx011: alub_sel = `ALUB_CC;
          12'b1xxx11000011,
          12'b1xxx11001011,
          12'b1xxx10100000,
          12'b1xxx10101000,
          12'b1xxx10110100,
          12'b1xxx10111100,
          12'b1xxx10110000,
          12'b1xxx10111000: alub_sel = `ALUB_DE;
          12'b1xxx10000010,
          12'b1xxx10000100,
          12'b1xxx10001010,
          12'b1xxx10001100,
          12'b1xxx10010010,
          12'b1xxx10010100,
          12'b1xxx10011010,
          12'b1xxx10011100,
          12'b1xxx10101010,
          12'b1xxx10111010,
          12'b1xxx10100010,
          12'b1xxx10110010,
          12'b1xxx11000010,
          12'b1xxx11001010: alub_sel = `ALUB_HL;
          default:          alub_sel = `ALUB_DIN;
          endcase
        end
      `INTA:                alub_sel = `ALUB_SP;
      `INTB:                alub_sel = `ALUB_PCH;
      default:              alub_sel = `ALUB_PC;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  register write control                                                               */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg or carry_bit or par_bit or sign_bit or
            vector_int or zero_bit) begin
    casex (state_reg) //synopsys parallel_case
      `OF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx1xx1xxxx1xxx1: wr_addr = `WREG_BB;
          default:          wr_addr = `WREG_NUL;
          endcase
        end
      `OF2B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxx1xxxxxx11xxxxx1x: wr_addr = `WREG_SP;
          28'b0000xxxxxxxx1xxxxxx1xx1xxxx1: wr_addr = ( !zero_bit) ? `WREG_SP : `WREG_NUL;
          28'b0000xxxxxxxx1xxxxxx11xxxxxx1: wr_addr = (  zero_bit) ? `WREG_SP : `WREG_NUL;
          28'b0000xxxxxxxx1xxxxx1xxx1xxxx1: wr_addr = (!carry_bit) ? `WREG_SP : `WREG_NUL;
          28'b0000xxxxxxxx1xxxxx1x1xxxxxx1: wr_addr = ( carry_bit) ? `WREG_SP : `WREG_NUL;
          28'b0000xxxxxxxx1xxxx1xxxx1xxxx1: wr_addr = (  !par_bit) ? `WREG_SP : `WREG_NUL;
          28'b0000xxxxxxxx1xxxx1xx1xxxxxx1: wr_addr = (   par_bit) ? `WREG_SP : `WREG_NUL;
          28'b0000xxxxxxxx1xxx1xxxxx1xxxx1: wr_addr = ( !sign_bit) ? `WREG_SP : `WREG_NUL;
          28'b0000xxxxxxxx1xxx1xxx1xxxxxx1: wr_addr = (  sign_bit) ? `WREG_SP : `WREG_NUL;
          default:          wr_addr = `WREG_NUL;
          endcase
        end
      `IF3B:                wr_addr = `WREG_TMP;
      `ADR1: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxxx1x1xxxxx1xxxx1: wr_addr = `WREG_TMP;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `ADR2: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1: wr_addr = `WREG_HL;
          28'b1xxxxxxxxxxxxx1xx1xxxx1xxx1x,
          28'b1xxxxxxxxxxxxx1xx1xxxx1xx1xx,
          28'b0000xxxxx1xx1xxxxxxxxxxx1xxx,
          28'b0000xxxxxxxx1xxxxxxxxx1xxx1x,
          28'b0100xxxxxxxx1xxxx1xxxx1xxx1x,
          28'b0101xxxxxxxx1xxxx1xxxx1xxx1x: wr_addr = `WREG_SP;
          28'b0100xxxxxxxxxxx11xxxxxx1xx1x,
          28'b0100xxxxxxxxxxx11xxxxx1x1xxx,
          28'b0100xxxxxxxxxxx11xxx1xxxx1xx,
          28'b0100xxxxxxxxxxx11xxx1xxx1xxx,
          28'b0100xxxxxxxxxxx1xxxxxx1x1xxx,
          28'b0100xxxxxxxxxxx1xxxx1xxx1xxx,
          28'b0101xxxxxxxxxxx11xxxxxx1xx1x,
          28'b0101xxxxxxxxxxx11xxxxx1x1xxx,
          28'b0101xxxxxxxxxxx11xxx1xxxx1xx,
          28'b0101xxxxxxxxxxx11xxx1xxx1xxx,
          28'b0101xxxxxxxxxxx1xxxxxx1x1xxx,
          28'b0101xxxxxxxxxxx1xxxx1xxx1xxx,
          28'b0000xxxxxxxxxxx1x1xxxxx1x1xx,
          28'b0000xxxxxxxxxxx1x1xxx1xxx1xx,
          28'b0100xxxxxxxxxxx1x1xxxxx1x1xx,
          28'b0100xxxxxxxxxxx1x1xxx1xxx1xx,
          28'b0100xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0100xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xxxxx1x1xx,
          28'b0101xxxxxxxxxxx1x1xxx1xxx1xx,
          28'b0101xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0101xxxxxxxxxxx11xxxxx1xxx1x,
          28'b1xxxxxxxxxxxxx1xxxxxxxx11xxx,
          28'b1xxxxxxxxxxxxx1xxxxxx1xx1xxx: wr_addr = `WREG_TMP;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `RD1A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx,
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: wr_addr = `WREG_BB;
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxx1xxxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxx1xxxxxx1xxx11xxx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: wr_addr = `WREG_BC;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `RD1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxx1xxxxxx1x1xxxx1x,
          28'b0000xxxxx0xx1xxxxxxxxxxxxxx1,
          28'b0000xxxxxxxx1xxxxxxxxxx1xx1x,
          28'b0100xxxxxxxx1xxxx1xxxxx1xx1x,
          28'b0101xxxxxxxx1xxxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxx1x,
          28'b1xxxxxxxxxxxxx1xxxx11xxxxx1x: wr_addr = `WREG_SP;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `RD2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1,
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: wr_addr = `WREG_BB;
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxx1xxxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxx1xxxxxx1xxx11xxx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: wr_addr = `WREG_BC;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `RD2B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx: wr_addr = `WREG_CC;
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1: wr_addr = `WREG_DE;
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxx1xx,
          28'b1xxxxxxxxxxx1xxxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xxx1xx: wr_addr = `WREG_HL;
          28'b0000xxxxxxxx1xxxxxx1x1xxxx1x,
          28'b0000xxxxx0xx1xxxxxxxxxxxxxx1,
          28'b0000xxxxxxxx1xxxxxxxxxx1xx1x,
          28'b0001xxxxxxxxxxxxxxxxxxxxxxxx,
          28'b0100xxxxxxxx1xxxx1xxxxx1xx1x,
          28'b0101xxxxxxxx1xxxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxx1x,
          28'b1xxxxxxxxxxxxx1xxxx11xxxxx1x: wr_addr = `WREG_SP;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `WR1A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxxx1xx1xxxx1xxx1x,
          28'b1xxxxxxxxxxxxx1xx1xxxx1xx1xx: wr_addr = `WREG_TMP;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `WR1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1: wr_addr = `WREG_BB;
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx: wr_addr = `WREG_CC;
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1: wr_addr = `WREG_DE;
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxx1xxxxxx1xxx11xxx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xx1xxx,
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: wr_addr = `WREG_HL;
          28'b1xxxxxxxxxxxxx1xx1xxxx1xxx1x,
          28'b1xxxxxxxxxxxxx1xx1xxxx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxxx1x,
          28'b0000xxxxx1xx1xxxxxxxxxxxxxx1,
          28'b0000xxxxx1xx1xxxxxxxxxxx1xxx,
          28'b0000xxxxxxxx1xxxxxxxxx1xxx1x,
          28'b0001xxxxxxxxxxxxxxxxxxxxxxxx,
          28'b0100xxxxxxxx1xxxx1xxxx1xxx1x,
          28'b0101xxxxxxxx1xxxx1xxxx1xxx1x: wr_addr = `WREG_SP;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `WR2B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx: wr_addr = `WREG_CC;
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1: wr_addr = `WREG_DE;
          28'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxx1xxxxxx1xxx11xxx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xx1xxx,
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: wr_addr = `WREG_HL;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `BLK2: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: wr_addr = `WREG_HL;
          default:          wr_addr = `WREG_NUL;
        endcase
      end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx1xxx1xx1x1xxx,
          28'b0000xxxxxxxxxxx1xxx1x1xxx1xx,
          28'b0000xxxxxxxxxxx1xxx11xxx1xxx,
          28'b0000xxxxxxxxxxx1xx1xxx1x1xxx,
          28'b0000xxxxxxxxxxx1xx1xx1xxx1xx,
          28'b0000xxxxxxxxxxx1xx1x1xxx1xxx,
          28'b0000xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b0000xxxxxxxxxxx1x1xx1xxx1xxx,
          28'b0000xxxxxxxxxxx11xxxx1xxx1xx,
          28'b0000xxxxxx0xxxx11xxx1xxxxxxx,
          28'b0000xxxxxxxxxxx11xxx1xxxx1xx,
          28'b0000xxxx1xxxxx1x1xxxxxxxxxxx,
          28'b0000xxxx0xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxx1xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxx0xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxx1xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxx0xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxx1xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxx0xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxxx1xx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxx1xx,
          28'b0000xxxxxxxx1xxxxx1xxx1xx1xx,
          28'b0000xxxxxxxx1xxxxx1xx1xx1xxx,
          28'b0000xxxxxxxx1xxxxx1x1xxxx1xx,
          28'b0000xxxxxxxx1xxxx1xxxx1xx1xx,
          28'b0000xxxxxxxx1xxxx1xx1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxxxx1xx1xx,
          28'b0010xxxxx1xxxxx1xxxxxxxx1xxx,
          28'b00101xxxx1xxxxxxxxxxxxxx1xxx,
          28'b0100xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0100xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0100xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0100xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0100xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0100xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0100xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0100xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0100xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0100xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0100xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0100xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0100xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0100xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0100xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0101xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0101xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0101xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0101xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0101xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0101xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0101xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0101xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0101xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0101xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0101xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0101xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b010xxxxxxx0xxx1x1xxx1xxxxxxx,
          28'b010xxxxxxxxxxx1x1xxx1xxxx1xx,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxx1xxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xxx1x1xxx1xxx,
          28'b1xxxxxxxxxxxxx1xx1xxxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xx1xx1xxx1xxx,
          28'b1xxx0xxxxxxxxxxx1xxxx1xxxxx1: wr_addr = `WREG_AA;
          28'b0000xxxxxxxx1xxx1xxxxxx1xx1x: wr_addr = `WREG_AF;
          28'b0000xxxxxx0xxxx1xxx1xx1xxxxx,
          28'b0000xxxxxxxxxxx1xxx1xx1xx1xx,
          28'b0000xxxx0xxxxx1xxxx1xxxxxxxx,
          28'b0010xxxxx0xxxxx1xxxxxxxxxxx1,
          28'b00101xxxx0xxxxxxxxxxxxxxxxx1,
          28'b010xxxxxxx0xxx1xxxx1xx1xxxxx,
          28'b010xxxxxxxxxxx1xxxx1xx1xx1xx,
          28'b1xxx0xxxxxxxxxxxxxx1xxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: wr_addr = `WREG_BB;
          28'b0100xxxxxxxxxxx1xxx1xx1x1xxx,
          28'b0101xxxxxxxxxxx1xxx1xx1x1xxx,
          28'b1xxxxxxxxxxxxxx1xxx1xx1x1xxx,
          28'b1xxxxxxxxxxxxxx1xxx1xxx1x1xx,
          28'b1xxxxxxxxxxxxxx1xxx1xxx11xxx,
          28'b0000xxxxxxxxxxx1xxx1xxx1xx1x,
          28'b0000xxxxx0xxxxx1xxx1xxxx1xxx,
          28'b0000xxxxxxxx1xxxxxx1xxx1xx1x,
          28'b1xxxxxxxxxxxxx1xxxx11xxxxxx1,
          28'b1xxxxxxxxxxxxx1xxxx1x1xx1xxx: wr_addr = `WREG_BC;
          28'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0000xxxxxx0xxxx1xxx11xxxxxxx,
          28'b0000xxxxxxxxxxx1xxx11xxxx1xx,
          28'b0000xxxx1xxxxx1xxxx1xxxxxxxx,
          28'b0010xxxxx0xxxxx1xxxxxxxxxx1x,
          28'b00101xxxx0xxxxxxxxxxxxxxxx1x,
          28'b010xxxxxxx0xxx1xxxx11xxxxxxx,
          28'b010xxxxxxxxxxx1xxxx11xxxx1xx,
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx,
          28'b1xxx0xxxxxxxxxxxxxx1x1xxxxx1: wr_addr = `WREG_CC;
          28'b0000xxxxxx0xxxx1xx1xxx1xxxxx,
          28'b0000xxxxxxxxxxx1xx1xxx1xx1xx,
          28'b0000xxxx0xxxxx1xxx1xxxxxxxxx,
          28'b0010xxxxx0xxxxx1xxxxxxxxx1xx,
          28'b00101xxxx0xxxxxxxxxxxxxxx1xx,
          28'b010xxxxxxx0xxx1xxx1xxx1xxxxx,
          28'b010xxxxxxxxxxx1xxx1xxx1xx1xx,
          28'b1xxx0xxxxxxxxxxxxx1xxxx1xxx1: wr_addr = `WREG_DD;
          28'b0100xxxxxxxxxxx1xx1xxx1x1xxx,
          28'b0101xxxxxxxxxxx1xx1xxx1x1xxx,
          28'b1xxxxxxxxxxxxxx1xx1xxx1x1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxxxxx1xx1xxxx1x1xx,
          28'b1xxxxxxxxxxxxxx1xx1xxxx11xxx,
          28'b0000xxxxxxxx1xxxxx1xxxx1xx1x,
          28'b0000xxxxx0xxxxx1xx1xxxxx1xxx,
          28'b0000xxxxxxxxxxx1xx1xxxx1xx1x,
          28'b1xxxxxxxxxxxxx1xxx1x1xxxxxx1,
          28'b1xxxxxxxxxxxxx1xxx1xx1xx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1: wr_addr = `WREG_DE;
          28'b0000xxxxxxxx1xxxx1xxx1xx1xxx: wr_addr = `WREG_DEHL;
          28'b0000xxxxxx0xxxx1xx1x1xxxxxxx,
          28'b0000xxxxxxxxxxx1xx1x1xxxx1xx,
          28'b0000xxxx1xxxxx1xxx1xxxxxxxxx,
          28'b0010xxxxx0xxxxx1xxxxxxxx1xxx,
          28'b00101xxxx0xxxxxxxxxxxxxx1xxx,
          28'b010xxxxxxx0xxx1xxx1x1xxxxxxx,
          28'b010xxxxxxxxxxx1xxx1x1xxxx1xx,
          28'b1xxx0xxxxxxxxxxxxx1xx1xxxxx1: wr_addr = `WREG_EE;
          28'b0000xxxxxx0xxxx1x1xxxx1xxxxx,
          28'b0000xxxxxxxxxxx1x1xxxx1xx1xx,
          28'b0000xxxx0xxxxx1xx1xxxxxxxxxx,
          28'b0010xxxxx1xxxxx1xxxxxxxxxxx1,
          28'b00101xxxx1xxxxxxxxxxxxxxxxx1,
          28'b010xxxxxxxxxxx1xx1xxxx1xx1xx,
          28'b1xxx0xxxxxxxxxxxx1xxxxx1xxx1: wr_addr = `WREG_HH;
          28'b0100xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b0101xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b1xxxxxxxxxxxxxx1x1xxxxx1x1xx,
          28'b1xxxxxxxxxxxxxx1x1xxxxx11xxx,
          28'b1xxxxxxxxxxxxxx1x1xxxx1x1xxx,
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0000xxxxxxxxxxx1x1xxxxx1xx1x,
          28'b0000xxxxxxxxxxx1x1xxx1xxx1xx,
          28'b0000xxxxx0xxxxx1x1xxxxxx1xxx,
          28'b0000xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0000xxxxxxxx1xxxx1xxxxx1xx1x,
          28'b0000xxxxxxxx1xxxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxxx1xx1xx1xxxxxx1,
          28'b1xxxxxxxxxxxxx1xx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxxx1xxxxxxxx1x1xx,
          28'b1xxxxxxxxxxxxx1xxxxxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxx1xx,
          28'b1xxxxxxxxxxx1xxxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xxx1xx: wr_addr = `WREG_HL;
          28'b1xxxxxxxxxxxxx1xxxx1xx1x1xxx: wr_addr = `WREG_II;
          28'b0100xxxxxxxxxxx11xxxxx1x1xxx,
          28'b0101xxxxxxxxxxx11xxxxxx1xx1x,
          28'b1xxxxxxxxxxxxxx11xxxxx1x1xxx,
          28'b1xxxxxxxxxxxxxx11xxxxxx1x1xx,
          28'b1xxxxxxxxxxxxx1xxx1xxx1xxxx1,
          28'b0100xxxxxxxxxxx1x1xxxxx1xx1x,
          28'b0100xxxxxxxxxxx1x1xxxxx11xxx,
          28'b0100xxxxxxxxxxx1x1xxx1xxx1xx,
          28'b0100xxxxxxxxxxx1x1xxx1xx1xxx,
          28'b0100xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0100xxxxxxxx1xxxx1xxxxx1xx1x,
          28'b0100xxxxxxxx1xxxx1xxxxx11xxx: wr_addr = `WREG_IX;
          28'b0100xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0100xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0100xxxxxxxxxxx1x1xxxx1xx1xx,
          28'b0100xxxxxxxxxx1xx1xxxxx1xxxx,
          28'b0100xxxxxx0xxx1xx1xxxx1xxxxx,
          28'b0100xxxxxxxxxx1xx1xxxx1x1xxx: wr_addr = `WREG_IXH;
          28'b0100xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0100xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0100xxxxxxxxxxx1x1xx1xxxx1xx,
          28'b0100xxxxxxxxxx1xx1xxx1xxxxxx,
          28'b0100xxxxxx0xxx1xx1xx1xxxxxxx,
          28'b0100xxxxxxxxxx1xx1xx1xxx1xxx: wr_addr = `WREG_IXL;
          28'b0100xxxxxxxxxxx11xxxxxx1xx1x,
          28'b0101xxxxxxxxxxx11xxxxx1x1xxx,
          28'b1xxxxxxxxxxxxxx11xxxxx1xx1xx,
          28'b1xxxxxxxxxxxxxx11xxxxxx11xxx,
          28'b1xxxxxxxxxxxxx1xxx1xxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xxxxx1xx1x,
          28'b0101xxxxxxxxxxx1x1xxxxx11xxx,
          28'b0101xxxxxxxxxxx1x1xxx1xxx1xx,
          28'b0101xxxxxxxxxxx1x1xxx1xx1xxx,
          28'b0101xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0101xxxxxxxx1xxxx1xxxxx1xx1x,
          28'b0101xxxxxxxx1xxxx1xxxxx11xxx: wr_addr = `WREG_IY;
          28'b0101xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0101xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xxxx1xx1xx,
          28'b0101xxxxxxxxxx1xx1xxxxx1xxxx,
          28'b0101xxxxxx0xxx1xx1xxxx1xxxxx,
          28'b0101xxxxxxxxxx1xx1xxxx1x1xxx: wr_addr = `WREG_IYH;
          28'b0101xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0101xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0101xxxxxxxxxxx1x1xx1xxxx1xx,
          28'b0101xxxxxxxxxx1xx1xxx1xxxxxx,
          28'b0101xxxxxx0xxx1xx1xx1xxxxxxx,
          28'b0101xxxxxxxxxx1xx1xx1xxx1xxx: wr_addr = `WREG_IYL;
          28'b0000xxxxxx0xxxx1x1xx1xxxxxxx,
          28'b0000xxxxxxxxxxx1x1xx1xxxx1xx,
          28'b0000xxxx1xxxxx1xx1xxxxxxxxxx,
          28'b0010xxxxx1xxxxx1xxxxxxxxxx1x,
          28'b00101xxxx1xxxxxxxxxxxxxxxx1x,
          28'b010xxxxxxxxxxx1xx1xx1xxxx1xx,
          28'b1xxx0xxxxxxxxxxxx1xxx1xxxxx1: wr_addr = `WREG_LL;
          28'b1xxxxxxxxxxxxx1xxxx11xxx1xxx: wr_addr = `WREG_RR;
          28'b0000xxxxxxxxxxx11xxxxxx1xx1x,
          28'b0000xxxxx0xxxxx11xxxxxxx1xxx,
          28'b0000xxxxxxxx1xxx1xxxx1xxxx1x,
          28'b010xxxxxxxxx1xxx1xxxx1xxxx1x,
          28'b1xxxxxxxxxxxxx1x1xxx1xxxxxx1,
          28'b1xxxxxxxxxxxxx1x1xxxx1xx1xxx: wr_addr = `WREG_SP;
          default:          wr_addr = `WREG_NUL;
          endcase
        end
      `INTB:                wr_addr = (vector_int) ? `WREG_TMP : `WREG_SP;
      default:              wr_addr = `WREG_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  s flag control                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `WR2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0000xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0010xxxxxxxxxxx1xxxxxxxxxxxx,
          28'b0100xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0100xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0101xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0101xxxxxxxxxxx11xxxxx1xxx1x,
          28'b011xxxxxxxxxxxx1xxxxxxxxxxxx: sflg_en = 1'b1;
          default:          sflg_en = 1'b0;
          endcase
        end
      `BLK1: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: sflg_en = 1'b1;
          default:          sflg_en = 1'b0;
        endcase
      end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b0000xx0xx1xxxxx1xxxxxxxxxxx1,28'b0000xxxxx1xxxxx1x1xxxxxxxxx1,28'b0000xxxxxxxxxxx11xxx1xxxxxx1,
          28'b0000xx0xx1xxxxx1xxxxxxxxxx1x,28'b0000xxxxx1xxxxx1x1xxxxxxxx1x,28'b0000xxxxxxxxxxx11xxx1xxxxx1x,
          28'b0000xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0000xxxx0xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0000xxxx1xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0000xxxx0xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0000xxxx1xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0000xxxx0xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0000xxxx1xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0000xxxx0xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0000xxxx1xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxxx1xx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxx1xx,
          28'b0000xxxxxxxx1xxxxx1xxx1xx1xx,
          28'b0000xxxxxxxx1xxxxx1x1xxxx1xx,
          28'b0000xxxxxxxx1xxxx1xxxx1xx1xx,
          28'b0000xxxxxxxx1xxxx1xx1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxxxx1xx1xx,
          28'b0000xxxxxxxx1xxx1xxx1xxxx1xx,
          28'b0010xxxxx0xxxxx1xxxxxxxxxxxx,
          28'b0010xxxxx10xxxx1xxxxxxxxxxxx,
          28'b0010xxxxx1xxxxx1xxxxxxxx1xxx,
          28'b0100xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0100xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0100xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0100xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0100xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0100xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0100xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0100xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0100xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0100xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0100xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0100xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0100xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0100xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0100xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0100xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0100xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0100xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0100xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0100xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0100xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0101xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0101xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0101xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0101xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0101xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0101xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0101xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0101xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0101xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0101xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0101xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0101xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0101xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0101xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0101xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0101xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0101xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0101xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b1xxxxxxxxxxxxxx11xxxxx1xxxx1,
          28'b1xxxxxxxxxxxxxx1xxxxxxxxxxx1,
          28'b1xxxxx1xxxxxxx1xxxxxxx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxx1xxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xxx1x1xxx1xxx,
          28'b1xxxxxxxxxxxxx1xx1xxxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xx1xx1xxx1xxx,
          28'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxx1xxxxxxxx1x1xx,
          28'b1xxxxxxxxxxxxx1xxxxxx1xxx1xx: sflg_en = 1'b1;
          default:          sflg_en = 1'b0;
        endcase
      end
      default:              sflg_en = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  z flag control                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `RD1A,
      `RD2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxx1xxxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxx1xxxxxx1xxx11xxx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xx1xxx,
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: zflg_en = 1'b1;
          default:          zflg_en = 1'b0;
          endcase
        end
      `WR1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1: zflg_en = 1'b1;
          default:          zflg_en = 1'b0;
        endcase
      end
      `WR2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0000xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0010xxxxxxxxxxx1xxxxxxxxxxxx,
          28'b0100xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0100xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0101xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0101xxxxxxxxxxx11xxxxx1xxx1x,
          28'b011xxxxxxxxxxxx1xxxxxxxxxxxx: zflg_en = 1'b1;
          default:          zflg_en = 1'b0;
        endcase
      end
      `BLK1: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: zflg_en = 1'b1;
          default:          zflg_en = 1'b0;
        endcase
      end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b0000xx0xx1xxxxx1xxxxxxxxxxx1,28'b0000xxxxx1xxxxx1x1xxxxxxxxx1,28'b0000xxxxxxxxxxx11xxx1xxxxxx1,
          28'b0000xx0xx1xxxxx1xxxxxxxxxx1x,28'b0000xxxxx1xxxxx1x1xxxxxxxx1x,28'b0000xxxxxxxxxxx11xxx1xxxxx1x,
          28'b0000xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0000xxxx0xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0000xxxx1xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0000xxxx0xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0000xxxx1xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0000xxxx0xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0000xxxx1xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0000xxxx0xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0000xxxx1xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxxx1xx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxx1xx,
          28'b0000xxxxxxxx1xxxxx1xxx1xx1xx,
          28'b0000xxxxxxxx1xxxxx1x1xxxx1xx,
          28'b0000xxxxxxxx1xxxx1xxxx1xx1xx,
          28'b0000xxxxxxxx1xxxx1xx1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxxxx1xx1xx,
          28'b0000xxxxxxxx1xxx1xxx1xxxx1xx,
          28'b0010xxxxx0xxxxx1xxxxxxxxxxxx,28'b0010xxxxx10xxxx1xxxxxxxxxxxx,28'b0010xxxxx1xxxxx1xxxxxxxx1xxx,
          28'b0010xxxxx1xxxx1xxxxxxxxxx1xx,
          28'b0010xxxxxxxxxx1xxxxxxxxxxxxx,
          28'b0100xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0100xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0100xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0100xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0100xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0100xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0100xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0100xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0100xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0100xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0100xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0100xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0100xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0100xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0100xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0100xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0100xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0100xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0100xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0100xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0100xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0101xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0101xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0101xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0101xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0101xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0101xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0101xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0101xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0101xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0101xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0101xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0101xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0101xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0101xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0101xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0101xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0101xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0101xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0110xxxxx1xxxx1xxxxxxxxxx1xx,
          28'b0111xxxxx1xxxx1xxxxxxxxxx1xx,
          28'b1xxxxxxxxxxxxxx1xxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxx1xxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xxx1x1xxx1xxx,
          28'b1xxxxxxxxxxxxx1xx1xxxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xx1xx1xxx1xxx,
          28'b1xxxxx1xxxxxxx1xxxxxxx1xxxx1,
          28'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxx1xxxxxxxx1x1xx,
          28'b1xxxxxxxxxxxxx1xxxxxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: zflg_en = 1'b1;
          default:          zflg_en = 1'b0;
        endcase
      end
      default:              zflg_en = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  h flag control                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `WR2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0010xxxxxxxxxxx1xxxxxxxxxxxx,
          28'b011xxxxxxxxxxxx1xxxxxxxxxxxx,
          28'b1xxxxxxxxxxxxx1xx1xxxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xx1xx1xxx1xxx: hflg_ctl = `HFLG_0;
          28'b0000xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0000xxxxxxxxxxx11xxxxx1xxx1x,
          28'b010xxxxxxxxxxxx11xxxxx1xxxx1,
          28'b010xxxxxxxxxxxx11xxxxx1xxx1x: hflg_ctl = `HFLG_H;
          default:          hflg_ctl = `HFLG_NUL;
          endcase
        end
      `BLK1: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: hflg_ctl = `HFLG_H;
          default:          hflg_ctl = `HFLG_NUL;
        endcase
      end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx1xxx1xx1x1xxx,
          28'b0000xxxxxxxxxxx1xxx11xxx1xxx,
          28'b0000xxxxxxxxxxx1xx1xxx1x1xxx,
          28'b0000xxxxxxxxxxx1xx1x1xxx1xxx,
          28'b0000xxxxxxxxxxx11xxxxx1x1xxx,
          28'b0000xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0000xxxx1xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0000xxxx0xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxx1xx1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxxxx1xx1xx,
          28'b0010xxxx0xxxxxx1xxx1xxxxxxxx,
          28'b0010xxxx1xxxxxx1xxx1xxxxxxxx,
          28'b0010xxxx0xxxxxx1xx1xxxxxxxxx,
          28'b0010xxxx1xxxxxx1xx1xxxxxxxxx,
          28'b0010xxxx0xxxxxx1x1xxxxxxxxxx,
          28'b0010xxxx1xxxxxx1x1xxxxxxxxxx,
          28'b0010xxxx0xxxxxx11xxxxxxxxxxx,
          28'b0010xxxx1xxxxxx11xxxxxxxxxxx,
          28'b0100xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0100xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0100xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0101xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0101xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b1xxxxxxxx0xxxxx1xxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxx1xxx1xxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xxx1x1xxx1xxx,
          28'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1: hflg_ctl = `HFLG_0;
          28'b0000xxxxxxxxxxx1x1xx1xxx1xxx,
          28'b0000xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0000xxxx0xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxx1xxxx1xxxx1xx1xx,
          28'b0010xxxxx1xxxx1xxxxxxxxxx1xx,
          28'b0010xxxxxxxxxx1xxxxxxxxxxxxx,
          28'b0100xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0100xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0100xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0101xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0101xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0110xxxxx1xxxx1xxxxxxxxxx1xx,
          28'b0111xxxxx1xxxx1xxxxxxxxxx1xx,
          28'b1xxxxxxxx1xxxxx1xxxxxxxxxxx1,
          28'b1xxxxx1xxxxxxx1xxxxxxx1xxxx1: hflg_ctl = `HFLG_1;
          28'b0000xxxxxxxxxxx11xxx1xxx1xxx,
          28'b0000xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b0000xx0xx1xxxxx1xxxxxxxxxxx1,28'b0000xxxxx1xxxxx1x1xxxxxxxxx1,28'b0000xxxxxxxxxxx11xxx1xxxxxx1,
          28'b0000xx0xx1xxxxx1xxxxxxxxxx1x,28'b0000xxxxx1xxxxx1x1xxxxxxxx1x,28'b0000xxxxxxxxxxx11xxx1xxxxx1x,
          28'b0000xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0000xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0000xxxx0xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0000xxxx1xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0000xxxx0xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0000xxxx1xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0000xxxx1xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxxx1xx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxx1xx,
          28'b0000xxxxxxxx1xxxxx1xxx1xx1xx,
          28'b0000xxxxxxxx1xxxxx1x1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxx1xxxx1xx,
          28'b0100xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0100xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0100xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0100xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0100xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0100xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0100xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0100xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0100xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0100xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0100xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0100xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0100xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0100xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0100xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0101xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0101xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0101xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0101xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0101xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0101xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0101xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0101xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0101xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0101xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0101xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0101xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0101xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxxxxxxx1x1xx,
          28'b1xxxxxxxxxxxxx1xxxxxx1xxx1xx: hflg_ctl = `HFLG_H;
          default:          hflg_ctl = `HFLG_NUL;
        endcase
      end
      default:              hflg_ctl = `HFLG_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  pv flag control                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `RD1A,
      `RD2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: pflg_ctl = `PFLG_B;
          default:          pflg_ctl = `PFLG_NUL;
          endcase
        end
      `WR2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0010xxxxxxxxxxx1xxxxxxxxxxxx,
          28'b011xxxxxxxxxxxx1xxxxxxxxxxxx: pflg_ctl = `PFLG_P;
          28'b0000xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0000xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0100xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0100xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0101xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0101xxxxxxxxxxx11xxxxx1xxx1x: pflg_ctl = `PFLG_V;
          default:          pflg_ctl = `PFLG_NUL;
        endcase
      end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxxx1xxx1xxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xxx1x1xxx1xxx: pflg_ctl = `PFLG_F;
          28'b0000xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b0000xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0000xxxx0xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0000xxxx1xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0000xxxx0xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxx1xxxx1xx1xx,
          28'b0000xxxxxxxx1xxxx1xx1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxxxx1xx1xx,
          28'b0010xxxxx0xxxxx1xxxxxxxxxxxx,28'b0010xxxxx10xxxx1xxxxxxxxxxxx,28'b0010xxxxx1xxxxx1xxxxxxxx1xxx,
          28'b0100xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0100xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0100xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0100xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0100xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0100xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0101xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0101xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0101xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0101xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b1xxxxxxxxxxxxxx1xxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxxx11xxxxx1xxxx1,
          28'b1xxxxx1xxxxxxx1xxxxxxx1xxxx1,
          28'b1xxxxxxxxxxxxx1xx1xxxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xx1xx1xxx1xxx,
          28'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1: pflg_ctl = `PFLG_P;
          28'b0000xx0xx1xxxxx1xxxxxxxxxxx1,28'b0000xxxxx1xxxxx1x1xxxxxxxxx1,28'b0000xxxxxxxxxxx11xxx1xxxxxx1,
          28'b0000xx0xx1xxxxx1xxxxxxxxxx1x,28'b0000xxxxx1xxxxx1x1xxxxxxxx1x,28'b0000xxxxxxxxxxx11xxx1xxxxx1x,
          28'b0000xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0000xxxx0xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0000xxxx1xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0000xxxx0xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0000xxxx1xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0000xxxx1xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxxx1xx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxx1xx,
          28'b0000xxxxxxxx1xxxxx1xxx1xx1xx,
          28'b0000xxxxxxxx1xxxxx1x1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxx1xxxx1xx,
          28'b0100xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0100xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0100xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0100xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0100xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0100xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0100xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0100xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0100xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0100xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0100xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0100xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0100xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0100xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0101xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0101xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0101xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0101xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0101xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0101xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0101xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0101xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0101xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0101xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0101xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0101xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxxxxxxx1x1xx,
          28'b1xxxxxxxxxxxxx1xxxxxx1xxx1xx: pflg_ctl = `PFLG_V;
          default:          pflg_ctl = `PFLG_NUL;
        endcase
      end
      default:              pflg_ctl = `PFLG_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  n flag control                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `WR1A,
      `WR2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b1xxxxxxxxxxxx1xxx1xxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1x1xx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: nflg_ctl = `NFLG_S;
          default:          nflg_ctl = `NFLG_NUL;
          endcase
        end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxxxx1xxx1xx1x1xxx,
          28'b0000xxxxxxxxxxx1xxx11xxx1xxx,
          28'b0000xxxxxxxxxxx1xx1xxx1x1xxx,
          28'b0000xxxxxxxxxxx1xx1x1xxx1xxx,
          28'b0000xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0000xxxxxxxxxxx11xxxxx1x1xxx,
          28'b0000xxxxxxxxxxx11xxx1xxx1xxx,
          28'b0000xxxxx1xxxxx1xxxxxxxxxxx1,
          28'b0000xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0000xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0000xxxx0xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0000xxxx1xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0000xxxx0xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0000xxxx1xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0000xxxx0xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxxx1xx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxx1xx,
          28'b0000xxxxxxxx1xxxx1xxxx1xx1xx,
          28'b0000xxxxxxxx1xxxx1xx1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxxxx1xx1xx,
          28'b0100xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0100xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0100xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0100xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0100xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0100xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0100xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0100xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0100xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0100xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0100xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0100xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0100xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0101xxxxxxxxxxx1x1xxxx1xxxx1,
          28'b0101xxxxxxxxxxx1x1xx1xxxxxx1,
          28'b0101xxxxxxxxxxx11xxxxx1xxxx1,
          28'b0101xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0101xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0101xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0101xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0101xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0101xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0101xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0101xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b00100xxxxxxxxxxxxxxxxxxxxxxx,
          28'b011x0xxxxxxxxxxxxxxxxxxxxxxx,
          28'b1xxxxxxxxxxxxxx1xxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxxx11xxxxx1xxxx1,
          28'b1xxxxx1xxxxxxx1xxxxxxx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxx1xxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xxx1x1xxx1xxx,
          28'b1xxxxxxxxxxxxx1xx1xxxx1x1xxx,
          28'b1xxxxxxxxxxxxx1xx1xx1xxx1xxx,
          28'b1xxxxxxxx0xxxx1xxxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxx1xxxxxx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xxx1,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxxx1: nflg_ctl = `NFLG_0;
          28'b1xxxxxxxxxxxx1xxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxxx11xxxxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xxxx1x1xx,
          28'b1xxxxxxxxxxxx1xxxx1xxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxxx1xx1xxx1xx,
          28'b1xxxxxxxxxxxx1xxxx1x1xxxxxx1,
          28'b1xxxxxxxxxxxx1xxx1xxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xxx1xx1xxxxxx1,
          28'b1xxxxxxxxxxxx1xx1xxxxx1xxxx1,
          28'b1xxxxxxxxxxxx1xx1xxx1xxxxxx1,
          28'b1xxxxxxxxxxx1xxxxxx1xxx1x1xx,
          28'b1xxxxxxxxxxx1xxxxxx1xxx11xxx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xxx1xx,
          28'b1xxxxxxxxxxx1xxxxxx1x1xx1xxx,
          28'b0000xxxxxxxxxxx1x1xx1xxx1xxx,
          28'b0000xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0000xxxxx1xxxxx1xxxxxxxxxx1x,
          28'b0000xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0000xxxx0xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0000xxxx1xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0000xxxx1xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxx1xxx1xx1xx,
          28'b0000xxxxxxxx1xxxxx1x1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxx1xxxx1xx,
          28'b0100xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0100xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0100xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0100xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0100xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0100xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0100xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0100xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0100xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0101xxxxxxxxxxx1x1xxxx1xxx1x,
          28'b0101xxxxxxxxxxx1x1xx1xxxxx1x,
          28'b0101xxxxxxxxxxx11xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0101xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0101xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0101xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0101xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0101xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0101xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxxxxxxx1x1xx,
          28'b1xxxxx0xx0xxx1xxxxxxxxxx1xxx,
          28'b1xxxxxxxxxxxx1xxx1xxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xxx1xxx1xxxx1x,
          28'b1xxxxxxxxxxxx1xx1xxxxxx1xx1x,
          28'b1xxxxxxxxxxxx1xx1xxxx1xxxx1x: nflg_ctl = `NFLG_1;
          default:          nflg_ctl = `NFLG_NUL;
        endcase
      end
      default:              nflg_ctl = `NFLG_NUL;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /*  c flag control                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `WR2A: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0010xxxxxxxxxxx1xxxxxxxxxxxx,
          28'b011xxxxxxxxxxxx1xxxxxxxxxxxx: cflg_en = 1'b1;
          default:          cflg_en = 1'b0;
          endcase
        end
      `IF1B: begin
        casex ({page_reg, inst_reg, opcode_pair}) //synopsys parallel_case
          28'b0000xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0000xxxx0xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0000xxxx1xxxx1xxx1xxxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0000xxxx0xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxx1xxxx1xx1xx,
          28'b0000xxxxxxxx1xxxx1xx1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxxxx1xx1xx,
          28'b0100xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0100xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0100xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0100xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0100xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0100xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0100xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0100xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xxxx1xxxx1,
          28'b0101xxxxxxxxx1xxx1xxxx1xxx1x,
          28'b0101xxxxxxxxx1xxx1xxxx1xx1xx,
          28'b0101xxxxxxxxx1xxx1xx1xxxxxx1,
          28'b0101xxxxxxxxx1xxx1xx1xxxxx1x,
          28'b0101xxxxxxxxx1xxx1xx1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxxxx1xxxx1,
          28'b0101xxxxxxxxx1xx1xxxxx1xxx1x,
          28'b0101xxxxxxxxx1xx1xxxxx1xx1xx,
          28'b0000xxxxxxxxxxx11xxxxx1x1xxx,
          28'b0000xxxxxxxxxxx1xxx1xx1x1xxx,
          28'b0000xxxxxxxxxxx1xxx11xxx1xxx,
          28'b0000xxxxxxxxxxx1xx1xxx1x1xxx,
          28'b0000xxxxxxxxxxx1xx1x1xxx1xxx,
          28'b0000xxxxxxxxxxx1x1xxxx1x1xxx,
          28'b0000xxxxxxxxxxx11xxx1xxx1xxx,
          28'b0000xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0000xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0000xxxx0xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0000xxxx1xxxx1xxxxx1xxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0000xxxx0xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0000xxxx1xxxx1xxxx1xxxxxxxxx,
          28'b0000xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0000xxxx1xxxx1xx1xxxxxxxxxxx,
          28'b0000xxxxxxxx1xxxxxx1xx1xx1xx,
          28'b0000xxxxxxxx1xxxxxx11xxxx1xx,
          28'b0000xxxxxxxx1xxxxx1xxx1xx1xx,
          28'b0000xxxxxxxx1xxxxx1x1xxxx1xx,
          28'b0000xxxxxxxx1xxx1xxx1xxxx1xx,
          28'b0010xxxxx0xxxxx1xxxxxxxxxxxx,28'b0010xxxxx10xxxx1xxxxxxxxxxxx,28'b0010xxxxx1xxxxx1xxxxxxxx1xxx,
          28'b0100xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0100xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0100xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0100xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0100xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0100xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0100xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0100xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0100xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0100xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0100xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0100xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0100xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0100xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0100xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b0101xxxxxxxxxxx1xxxxx1xxxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xxxx1,
          28'b0101xxxxxxxxx1xxxxx1xx1xxx1x,
          28'b0101xxxxxxxxx1xxxxx1xx1xx1xx,
          28'b0101xxxxxxxxx1xxxxx11xxxxxx1,
          28'b0101xxxxxxxxx1xxxxx11xxxxx1x,
          28'b0101xxxxxxxxx1xxxxx11xxxx1xx,
          28'b0101xxxxxxxxx1xxxx1xxx1xxxx1,
          28'b0101xxxxxxxxx1xxxx1xxx1xxx1x,
          28'b0101xxxxxxxxx1xxxx1xxx1xx1xx,
          28'b0101xxxxxxxxx1xxxx1x1xxxxxx1,
          28'b0101xxxxxxxxx1xxxx1x1xxxxx1x,
          28'b0101xxxxxxxxx1xxxx1x1xxxx1xx,
          28'b0101xxxxxxxxx1xx1xxx1xxxxxx1,
          28'b0101xxxxxxxxx1xx1xxx1xxxxx1x,
          28'b0101xxxxxxxxx1xx1xxx1xxxx1xx,
          28'b1xxxxxxxxxxxxxx1xxxxxxxxxxx1,
          28'b1xxxxxxxxxxxxxx11xxxxx1xxxx1,
          28'b1xxxxx1xxxxxxx1xxxxxxx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxxx1xx1xxxx1,
          28'b1xxxxxxxxxxxxx1xxxxxxxx1x1xx,
          28'b1xxxxxxxxxxxxx1xxxxxx1xxx1xx: cflg_en = 1'b1;
          default:          cflg_en = 1'b0;
        endcase
      end
      default:              cflg_en = 1'b0;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* temporary flag control                                                                */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (opcode_pair or inst_reg or page_reg or state_reg) begin
    casex (state_reg) //synopsys parallel_case
      `OF1B:                tflg_ctl = `TFLG_Z;
      `RD1A,
      `RD2A: begin
        casex ({page_reg, inst_reg, opcode_pair})
          28'b1xxxxxxxxxxxx1xxx1xxxxx11xxx,
          28'b1xxxxxxxxxxxx1xxx1xxx1xx1xxx,
          28'b1xxxxxxxxxxxx1xx1xxxxxx11xxx,
          28'b1xxxxxxxxxxxx1xx1xxxx1xx1xxx: tflg_ctl = `TFLG_1;
          default:          tflg_ctl = `TFLG_Z;
          endcase
        end
      `BLK1:                tflg_ctl = `TFLG_B;
      default:              tflg_ctl = `TFLG_NUL;
      endcase
    end

  endmodule






/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** data path module                                                  Rev 0.0  05/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module datapath (ctrl_call, ctrl_rst, imm3_kind, width_opcode, pc_sel_raw, width_dec, stack_loop, mem_addr_bank, abs_rr_loop, abs_rr_opcode, jp_third, prefix_pending, madl_mode, prefix_valid, data_long, imm_long, adl_mode, mbase, state_reg, cpu_ce, addr_reg_in, carry_bit, dmar_reg, dout_io_reg, dout_mem_reg, inst_reg,
                 intr_reg, page_reg, par_bit, sign_bit, tflg_reg, vector_int, xhlt_reg,
                 zero_bit, add_sel, alua_sel, alub_sel, aluop_sel, clearb, clkc, cflg_en,
                 data_in, di_ctl, dma_req, do_ctl, ex_af_pls, ex_bank_pls, ex_dehl_inst,
                 hflg_ctl, ief_ctl, imd_ctl, int_req, ivec_rd, ld_ctrl, ld_inst, ld_page,
                 nflg_ctl, nmi_req, page_sel, pc_sel, pflg_ctl, resetb, sflg_en, tflg_ctl,
                 wait_st, wr_addr, zflg_en, rreg_en, opcode_pair, opcode_prefix);

  input cpu_ce;
  input [7:0] mem_addr_bank;   /* latched external memory address upper byte */
  input         cflg_en;       /* carry flag control                                       */
  input         clearb;        /* master (testing) reset                                   */
  input         clkc;          /* main cpu clock                                           */
  input         dma_req;       /* dma request                                              */
  input         ex_af_pls;     /* exchange af,af'                                          */
  input         ex_bank_pls;   /* exchange register bank                                   */
  input         ex_dehl_inst;  /* exchange de,hl                                           */
  input         int_req;       /* interrupt request                                        */
  input         ivec_rd;       /* interrupt vector enable                                  */
  input         ld_ctrl;       /* load control register                                    */
  input         ld_inst;       /* load instruction register                                */
  input         ld_page;       /* load page register                                       */
  input         nmi_req;       /* nmi request                                              */
  input         resetb;        /* internal (user) reset                                    */
  input         rreg_en;       /* update R register                                        */
  input         sflg_en;       /* sign flag control                                        */
  input         wait_st;       /* wait state identifier                                    */
  input         zflg_en;       /* zero flag control                                        */
  input   [3:0] page_sel;      /* instruction decode "page" control                        */
  input   [7:0] data_in;       /* read data bus                                            */
  input  [`ADCTL_IDX:0] add_sel;     /* address output mux control                         */
  input   [`ALUA_IDX:0] alua_sel;    /* alu input a mux control                            */
  input   [`ALUB_IDX:0] alub_sel;    /* alu input b mux control                            */
  input  [`ALUOP_IDX:0] aluop_sel;   /* alu operation control                              */
  input     [`DI_IDX:0] di_ctl;      /* data input control                                 */
  input     [`DO_IDX:0] do_ctl;      /* data output control                                */
  input   [`HFLG_IDX:0] hflg_ctl;    /* half-carry flag control                            */
  input    [`IEF_IDX:0] ief_ctl;     /* interrupt enable control                           */
  input    [`IMD_IDX:0] imd_ctl;     /* interrupt mode control                             */
  input   [`NFLG_IDX:0] nflg_ctl;    /* negate flag control                                */
  input  [`PCCTL_IDX:0] pc_sel;      /* program counter source control                     */
  input  [`PCCTL_IDX:0] pc_sel_raw;  /* before extension-cycle overrides */
  input width_dec;
  input   [`PFLG_IDX:0] pflg_ctl;    /* parity/overflow flag control                       */
  input   [`TFLG_IDX:0] tflg_ctl;    /* temp flag control                                  */
  input   [`WREG_IDX:0] wr_addr;     /* register write address bus                         */
  output        carry_bit;     /* carry flag                                               */
  output        dmar_reg;      /* latched dma request                                      */
  output        intr_reg;      /* latched interrupt request                                */
  output        par_bit;       /* parity flag                                              */
  output        sign_bit;      /* sign flag                                                */
  output        tflg_reg;      /* temporary flag                                           */
  output        vector_int;    /* int vector enable                                        */
  output        xhlt_reg;      /* halt exit                                                */
  output        zero_bit;      /* zero flag                                                */
  output  [3:0] page_reg;      /* instruction decode "page"                                */
  output  [7:0] inst_reg;      /* instruction register                                     */
  output reg [15:0] opcode_pair; // N4a: registered raw opcode pair decode
  output reg  [3:0] opcode_prefix; // N4b raw prefix recognition
  output  [7:0] dout_io_reg;   /* i/o write data bus                                       */
  output  [7:0] dout_mem_reg;  /* memory write data bus                                    */
  output reg adl_mode;
  output reg madl_mode;
  output reg prefix_valid;
  output data_long, imm_long;
  reg prefix_data_long, prefix_imm_long;
  output reg prefix_pending;
  output reg jp_third;
  output abs_rr_loop, abs_rr_opcode, stack_loop;
  output ctrl_call, ctrl_rst, imm3_kind, width_opcode;
  reg abs_rr_third;
  reg [7:0] jp_upper;
  output reg [7:0] mbase;
  input [`STATE_IDX:0] state_reg;
  // ADL entry/exit: existing width-prefixed unconditional JP path.
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      adl_mode <= 1'b0;
      mbase <= 8'h00;
    end else if (cpu_ce) begin
      if (jp_commit && prefix_valid) adl_mode <= data_long;
      if (mb_write) mbase <= aa_reg_out;
    end
  end

  output [23:0] addr_reg_in;   /* processor address bus                                    */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire         adder_c;                                    /* math carry                   */
  wire         carry16;                                    /* raw 16-bit ALU carry/borrow  */
  wire         carry24;                                    /* raw 24-bit ALU carry/borrow  */
  wire [23:0]  adder_full;                                 /* native 24-bit math result    */
  wire pc_inc_carry = carry16 && (alua_reg == `ALUA_ONE) &&
                      (alub_reg == `ALUB_PC) && (aluop_reg == `ALUOP_ADD);
  wire         adder_hc;                                   /* math half-carry              */
  wire         adder_ov;                                   /* math overflow result         */
  wire         alu_carry;                                  /* final carry                  */
  wire         alu_hcar;                                   /* final half-carry             */
  wire         alu_neg;                                    /* final negate                 */
  wire         alu_one;                                    /* final one                    */
  wire         alu_sign;                                   /* final sign                   */
  wire         alu_zero;                                   /* final zero                   */
  wire         bit7, bit6, bit5, bit4;                     /* bit decode                   */
  wire         bit3, bit2, bit1, bit0;
  wire         carry_bit;                                  /* carry flag                   */
  wire         carry_daa;                                  /* daa carry                    */
  wire         cry_nxt;                                    /* combined carry               */
  wire         daa_l1, daa_l2, daa_l3, daa_l4;             /* decimal adjust               */
  wire         daa_l5, daa_h1, daa_h2, daa_h3;
  wire         daa_h4, daa_h5, daa_h6, daa_h7;
  wire         daa1, daa2, daa3, daa4, daa5;
  wire         daa6, daa7;
  wire         hcar_nxt;                                   /* combined half-carry          */
  wire         hi_byte;                                    /* replicate data byte          */
  wire         ld_m_aa, ld_m_ff, ld_m_bb, ld_m_cc;         /* register loads               */
  wire         ld_m_dd, ld_m_ee, ld_m_hh, ld_m_ll;
  wire         ld_a_aa, ld_a_ff, ld_a_bb, ld_a_cc;
  wire         ld_a_dd, ld_a_ee, ld_a_hh, ld_a_ll;
  wire         ld_sp;
  wire         ld_ixh,  ld_ixl,  ld_iyh,  ld_iyl;
  wire         ld_ii,   ld_rr,   ld_tmp;
  wire         ld_dout_io, ld_dout_mem;                    /* load data out                */
  wire         ld_flag;                                    /* load flags                   */
  wire         ld_regf;                                    /* load register file           */
  wire         ld_tflg;                                    /* load temp flag               */
  wire         logic_c;                                    /* logic carry                  */
  wire         logic_hc;                                   /* logic half-carry             */
  wire         one_nxt;                                    /* combined one                 */
  wire         par_bit;                                    /* parity flag                  */
  wire         par_nxt;                                    /* combined parity              */
  wire         shft_c;                                     /* shift carry                  */
  wire         sign_bit;                                   /* sign flag                    */
  wire         sign_nxt;                                   /* combined sign                */
  wire         vector_int;                                 /* int vector enable            */
  wire         zero_bit;                                   /* zero flag                    */
  wire         zero_nxt;                                   /* combined zero                */
  wire   [7:0] bit_mask;                                   /* mask for bit inst            */
  wire   [7:0] daa_out;                                    /* daa result                   */
  wire   [7:0] ff_reg_in;                                  /* register input               */
  wire   [7:0] aa_reg_out, ff_reg_out;                     /* register outputs             */
  wire   [7:0] new_flags;                                  /* new flag byte                */
  wire   [7:0] rst_addr;                                   /* restart address              */
  wire   [7:0] shft_out;                                   /* shift result                 */
  wire  [15:8] bsign_ext;                                  /* address alu b sign extend    */
  wire  [15:0] adda_in, addb_in;                           /* address alu inputs           */
  wire  [15:0] adder_out;                                  /* math result                  */
  wire  [15:0] addr_alu8, addr_alu, addr_hl, addr_pc, addr_sp; /* address mux terms            */
  wire  [23:0] addr_reg_in;                                /* address register input       */
  // N3d: declare before ALUOUT port binding (Gowin EX3638/EX1998).
  wire   [7:0] index_addr_upper;
  wire [23:0] alua_full, alub_full;
  wire [15:0] alua_in = alua_full[15:0];
  wire [15:0] alub_in = alub_full[15:0];                           /* alu inputs                   */
  // N3c: ALUOUT drives the native bus; legacy consumers use the low word.
  wire  [23:0] data_bus24;
  wire  [15:0] data_bus = data_bus24[15:0];                /* alu output                   */
  wire  [15:0] de_reg_in;                                  /* register inputs              */
  wire  [15:0] af_reg_out, bc_reg_out;                     /* register outputs             */
  wire  [15:0] de_reg_out, hl_reg_out;
  wire  [15:0] logic_out;                                  /* logic result                 */

  reg          alt_af_reg, alt_bnk_reg;                    /* main/alt select              */
  reg          alu_ovflo;                                  /* final ov                     */
  reg          daa_sel, daa_op;                            /* daa operation                */
  reg          decr_sel, decr_op;                          /* decrement operation          */
  reg          dmar_reg;                                   /* latched dma request          */
  reg          ex_dehl_reg;                                /* special exchange             */
  reg          ief1_reg;                                   /* int enable flag 1            */
  reg          ief2_reg;                                   /* int enable flag 2            */
  reg          imd1_reg;                                   /* int mode 1                   */
  reg          imd2_reg;                                   /* int mode 2                   */
  reg          intr_reg;                                   /* latched int req              */
  reg          ld_dmar, ld_intr;                           /* sample int/dma               */
  wire         ld_pc;                                      /* load pc                      */
  reg          nmi_hld;                                    /* nmi edge tracker             */
  reg          nmi_reg;                                    /* latched nmi req              */
  reg          tflg_nxt, tflg_reg;                         /* temp flag                    */
  reg          valid_dma;                                  /* valid dma request            */
  reg          valid_int, valid_nmi, valid_xhlt;           /* valid int request            */
  reg          word_sel, word_op;                          /* 16-bit operation             */
  reg          xhlt_reg;                                   /* halt exit                    */
  reg    [3:0] page_reg /* synthesis syn_preserve=1 */;
  reg    [7:0] inst_reg;                                   /* instruction register         */
  reg    [7:0] m_aa_reg, m_ff_reg, a_aa_reg, a_ff_reg;
  // N1: native register pairs. Preserve byte write enables and the
  // existing distinct low-word (clearb) and upper-byte (resetb) resets.
  reg   [23:0] m_bc24_reg, m_de24_reg, m_hl24_reg;
  reg   [23:0] a_bc24_reg, a_de24_reg, a_hl24_reg;
  // Read-only aliases keep debugging/test probes compatible.
  wire [7:0] m_bcu_reg = m_bc24_reg[23:16];
  wire [7:0] m_bb_reg = m_bc24_reg[15:8];
  wire [7:0] m_cc_reg = m_bc24_reg[7:0];
  wire [7:0] m_deu_reg = m_de24_reg[23:16];
  wire [7:0] m_dd_reg = m_de24_reg[15:8];
  wire [7:0] m_ee_reg = m_de24_reg[7:0];
  wire [7:0] m_hlu_reg = m_hl24_reg[23:16];
  wire [7:0] m_hh_reg = m_hl24_reg[15:8];
  wire [7:0] m_ll_reg = m_hl24_reg[7:0];
  wire [7:0] a_bcu_reg = a_bc24_reg[23:16];
  wire [7:0] a_bb_reg = a_bc24_reg[15:8];
  wire [7:0] a_cc_reg = a_bc24_reg[7:0];
  wire [7:0] a_deu_reg = a_de24_reg[23:16];
  wire [7:0] a_dd_reg = a_de24_reg[15:8];
  wire [7:0] a_ee_reg = a_de24_reg[7:0];
  wire [7:0] a_hlu_reg = a_hl24_reg[23:16];
  wire [7:0] a_hh_reg = a_hl24_reg[15:8];
  wire [7:0] a_ll_reg = a_hl24_reg[7:0];
  reg    [7:0] ii_reg, rr_reg;
  reg    [7:0] din0_reg, din1_reg;                         /* data input registers         */
  reg    [7:0] dout_io_reg, dout_mem_reg;                  /* data output registers        */
  reg   [15:0] adda_out;                                   /* address alu out              */
  reg   [15:0] int_addr;                                   /* interrupt address            */
  reg   [23:0] ix24_reg, iy24_reg;
  wire [15:0] ix_reg = ix24_reg[15:0];
  wire [15:0] iy_reg = iy24_reg[15:0];
  wire [7:0] ixu_reg = ix24_reg[23:16];
  wire [7:0] iyu_reg = iy24_reg[23:16];
  reg   [23:0] pc_reg;                                     /* program counter              */
  // N5: one PC bank increment/decrement candidate, in parallel with
  // the low-word increment. Short PC increments use the same low word.
  wire [7:0] pc_inc_bank = pc_reg[23:16] + 8'd1;
  wire [7:0] pc_dec_bank = pc_reg[23:16] - 8'd1;
  wire [15:0] pc_inc_low = pc_reg[15:0] + 16'd1;
  wire pc_low_wrap_inc = &pc_reg[15:0];
  wire [7:0] pc_seq_bank = pc_low_wrap_inc ? pc_inc_bank : pc_reg[23:16];
  reg   [15:0] sp_reg;                                     /* stack pointer                */
  reg   [15:0] tmp_reg;                                    /* temporary register           */
  reg [`ADCTL_IDX:0] addsel_reg  /* synthesis syn_preserve=1 */;
  reg  [`ALUA_IDX:0] alua_reg    /* synthesis syn_preserve=1 */;
  reg  [`ALUB_IDX:0] alub_reg    /* synthesis syn_preserve=1 */;
  reg [`ALUOP_IDX:0] aluop_reg   /* synthesis syn_preserve=1 */;
  // v050e9: separate Z80 SPS and ADL SPL. Only the selected pointer
  // is written. Short operations do not modify SPL.
  reg [23:0] spl_reg;
  wire [15:0] sp_active = data_long ? spl_reg[15:0] : sp_reg;
  wire [7:0] spl_inc_bank = spl_reg[23:16] + 8'd1;
  wire [7:0] spl_dec_bank = spl_reg[23:16] - 8'd1;
  wire spl_low_wrap_inc = &spl_reg[15:0];
  wire spl_low_wrap_dec = !(|spl_reg[15:0]);

  // v050e12a: fetch-time raw opcode predecode. These flags are NOT
  // architectural state and do not add any CPU cycle. Page/prefix/ADL
  // are deliberately qualified at use time, including a held fetch.
  reg op_call;
  reg op_ret;
  reg op_rst;
  reg op_push_main;
  reg op_pop_main;
  reg op_push_index;
  reg op_pop_index;
  reg op_ex_sp;
  reg op_lea;
  reg op_pea;
  reg op_block;
  reg op_abs_main;
  reg op_abs_ed;
  reg op_ind_common;
  reg op_ind_ed;
  reg op_ind_index;
  reg op_jpu;
  reg op_jpc;
  reg op_abs_a;
  reg op_ldimm_main;
  reg op_ldimm_index;
  reg op_width;

  // v050e10: native ADL control transfers share the existing long
  // stack byte cycle. Width-prefixed CALL/RET/RST and interrupt returns
  // need mixed-mode frame handling and are deliberately excluded.
  wire native_ctrl = adl_mode && !prefix_valid;
  wire ctrl_call = native_ctrl && page_reg == `MAIN_PG && op_call;
  wire ctrl_rst = native_ctrl && page_reg == `MAIN_PG && op_rst;
  wire ctrl_ret = native_ctrl && page_reg == `MAIN_PG && op_ret;
  wire ctrl_push = ctrl_call || ctrl_rst;
  // A single extra-cycle flag is shared by long PUSH, POP, EX (SP),
  // native CALL, RET and RST.
  // PUSH repeats WR1A/B before the final low-byte write.
  // POP repeats RD2A/B. EX repeats both RD2A/B and WR2A/B.
  wire stack_page = page_reg == `MAIN_PG || page_reg == `DD_PAGE ||
                    page_reg == `FD_PAGE;
  // v050e12: native LEA/PEA use the existing IX/IY signed-displacement
  // low-word path. PEA adds the same third stack cycle as PUSH rr.
  wire lea24 = native_ctrl && page_reg == `ED_PAGE && op_lea;
  wire pea24 = native_ctrl && page_reg == `ED_PAGE && op_pea;
  wire lea_wr = lea24 && state_reg == `sIF1B && ld_regf;
  wire stack_push = pea24 || (data_long && stack_page &&
                    (ctrl_push || (page_reg == `MAIN_PG ? op_push_main : op_push_index)));
  wire stack_pop = data_long && stack_page &&
                   (ctrl_ret || (page_reg == `MAIN_PG ? op_pop_main : op_pop_index));
  wire stack_ex = data_long && stack_page && op_ex_sp;
  // AF has a zero dummy upper byte, not an upper architectural register.
  wire stack_af = page_reg == `MAIN_PG && inst_reg[5:4] == 2'b11 &&
                  (stack_push || stack_pop) && !ctrl_push && !ctrl_ret;
  reg stack_third;
  reg [7:0] stack_ex_upper;
  assign stack_loop = !stack_third &&
                      ((stack_push && state_reg == `sWR1B) ||
                       ((stack_pop || stack_ex) && state_reg == `sRD2B) ||
                       (stack_ex && state_reg == `sWR2B));
  wire stack_read_upper = stack_third && state_reg == `sRD2B;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      stack_third <= 1'b0;
      stack_ex_upper <= 8'h00;
    end else if (cpu_ce && ld_ctrl) begin
      if (stack_loop) stack_third <= 1'b1;
      else if (stack_third && (state_reg == `sWR1B ||
                               state_reg == `sRD2B ||
                               state_reg == `sWR2B))
        stack_third <= 1'b0;
      if ((stack_ex || ctrl_ret) && stack_read_upper) stack_ex_upper <= data_in;
    end
  end
  wire stack_pop_upper_wr = stack_pop && !ctrl_ret && !stack_af && stack_read_upper && ld_ctrl;
  wire stack_ex_upper_wr = stack_ex && state_reg == `sIF1B && ld_regf;
  wire [23:0] bc_long = alt_bnk_reg ? a_bc24_reg : m_bc24_reg;
  wire [23:0] de_long = alt_bnk_reg ? a_de24_reg : m_de24_reg;
  wire [23:0] hl_long = alt_bnk_reg ? a_hl24_reg : m_hl24_reg;
  wire [23:0] ix_long = ix24_reg;
  wire [23:0] iy_long = iy24_reg;
  // v050e11: native ADL memory-block transfer/compare (ED A0/A1/A8/A9,
  // B0/B1/B8/B9). I/O block and width-prefix semantics are separate.
  wire block24 = native_ctrl && page_reg == `ED_PAGE && op_block;
  wire block_count_cycle = block24 && (state_reg == `sRD1A || state_reg == `sRD2A);
  wire block_bc_last = (bc_long == 24'd1);
  wire block_bc_wr = block_count_cycle && ld_regf;
  wire block_de_wr = block24 && !inst_reg[0] && ld_regf &&
                     (state_reg == `sRD2B || state_reg == `sIF1B);
  wire block_hl_wr = block24 && ld_regf &&
                     ((!inst_reg[0] && (state_reg == `sWR1B || state_reg == `sWR2B)) ||
                      (inst_reg[0] && state_reg == `sBLK2));
  wire block_step_wr = block_bc_wr || block_de_wr || block_hl_wr;
  // Early block boundary tests: BC decrements; HL/DE follow direction.
  wire block_wrap =
      (alub_reg[`AB_BC] && !(|bc_reg_out)) ||
      (alub_reg[`AB_DE] && (inst_reg[3] ? !(|de_reg_out) : (&de_reg_out))) ||
      (alub_reg[`AB_HL] && (inst_reg[3] ? !(|hl_reg_out) : (&hl_reg_out)));
  // Shared upper byte of the existing registered B operand selection.
  wire [7:0] rr_step_upper = alub_full[23:16];
  // Match the low-word writeback in IF1B, including its wait_st guard.
  // Do not require ld_ctrl here: low-word writeback may occur on the
  // first stalled fetch cycle. Subsequent stalled cycles do not repeat it.
  wire upper_step_wr = data_long && (state_reg == `sIF1B) && !wait_st &&
                       opcode_pair[12] && !inst_reg[2] && opcode_pair[3];
  wire upper_imm_wr = ld_ctrl && !wait_st &&
                      (state_reg == `sOF2B) && jp_third && ld_imm24;
  // N2: the native ALUMATH result supplies both low and upper lanes.
  // Keep the old raw-carry observation available to regression probes.
  wire rr_math_sub = (aluop_reg == `ALUOP_SBC);
  wire [7:0] rr_math_a = alua_full[23:16];
  wire [8:0] rr_math_result = {carry24 ^ rr_math_sub, adder_full[23:16]};
  // The block ADDRESS path is separate from register arithmetic.
  // Its prior early boundary shortcut avoids a late 24-bit ALU -> address
  // mux path. All block ADD producers select A=+1/-1 and B=BC/DE/HL.
  wire [7:0] block_addr_step = rr_step_upper +
                            (alua_reg[`AA_M1] ? 8'hff : 8'h01);
  wire [7:0] block_step_bank = (aluop_reg == `ALUOP_ADD && block_wrap) ?
                            block_addr_step : rr_step_upper;
  wire [7:0] upper_arith_data = adder_full[23:16];
  wire rr_math_kind = ((((page_reg == `MAIN_PG) || (page_reg == `DD_PAGE) ||
                       (page_reg == `FD_PAGE)) &&
                       opcode_pair[12] && opcode_pair[6] && opcode_pair[1]) ||
                     ((page_reg == `ED_PAGE) && opcode_pair[13] &&
                       !inst_reg[2] && opcode_pair[2]));
  wire rr_math_wr = data_long && (state_reg == `sIF1B) && !wait_st && rr_math_kind;
  wire rr_math_carry = carry24;
  wire rr_math_zero = !(|adder_full);
  wire rr_math_overflow = ((rr_math_a[7] ^ rr_step_upper[7]) == rr_math_sub) &&
                           (rr_math_a[7] ^ rr_math_result[7]);

  // Absolute word transfers: BC/DE/HL/IX/IY and SPS/SPL.
  assign abs_rr_opcode = (stack_page && op_abs_main) ||
                         (page_reg == `ED_PAGE && op_abs_ed);
  // Extended register indirect LD, 10 forms in each of ED/DD/FD.
  // DD/FD 31/37/3E/3F select the opposite/same index register.
  // Do not include these in abs_rr_opcode: no 24-bit immediate fetch.
  wire ind_rr_index = page_reg == `DD_PAGE || page_reg == `FD_PAGE;
  wire ind_rr_opcode = native_ctrl && (page_reg == `ED_PAGE || ind_rr_index) &&
                       (op_ind_common || (ind_rr_index ? op_ind_index : op_ind_ed));
  wire ind_rr_read = !inst_reg[3];
  wire [2:0] ind_rr_dest = inst_reg[5:4] != 2'b11 ? {1'b0, inst_reg[5:4]} :
      ((ind_rr_index ? (page_reg[0] ^ (inst_reg == 8'h31 || inst_reg == 8'h3e)) :
                        !inst_reg[0]) ? 3'd4 : 3'd3);
  wire rr_xfer_read = ind_rr_opcode ? ind_rr_read : inst_reg[3];
  assign abs_rr_loop = data_long && (abs_rr_opcode || ind_rr_opcode) && !abs_rr_third &&
                      ((rr_xfer_read && (state_reg == `sRD2B)) ||
                       (!rr_xfer_read && (state_reg == `sWR2B)));
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) abs_rr_third <= 1'b0;
    else if (cpu_ce && ld_ctrl) begin
      if (abs_rr_loop) abs_rr_third <= 1'b1;
      else if (abs_rr_third && ((state_reg == `sRD2B) ||
                                (state_reg == `sWR2B)))
        abs_rr_third <= 1'b0;
    end
  end
  wire upper_mem_wr = abs_rr_third && (abs_rr_opcode || ind_rr_opcode) && rr_xfer_read &&
                      (state_reg == `sRD2B) && ld_ctrl;
  // Shared upper-byte transfer mux: BC/DE/HL/IX/IY/SPL, and dummy AF.
  wire abs_sp_opcode = page_reg == `ED_PAGE && inst_reg[5:4] == 2'b11 &&
                       abs_rr_opcode;
  wire imm_sp_opcode = page_reg == `MAIN_PG && inst_reg == 8'h31;
  // v050e12c: one transfer destination decoder for the third-byte
  // immediate, memory and stack operations. SP stays in its own block.
  wire [2:0] abs_rr_dest = ind_rr_opcode ? ind_rr_dest :
                           (page_reg == `DD_PAGE) ? 3'd3 :
                           (page_reg == `FD_PAGE) ? 3'd4 :
                           (abs_sp_opcode || (imm_sp_opcode && ld_imm24)) ? 3'd5 :
                           stack_af ? 3'd6 :
                           (page_reg == `ED_PAGE || stack_push || stack_pop || ld_imm24) ?
                           {1'b0, inst_reg[5:4]} : 3'd2;
  wire [5:0] rr_transfer_sel;
  genvar transfer_i;
  generate
    for (transfer_i=0; transfer_i<6; transfer_i=transfer_i+1) begin : gen_rr_transfer_sel
      assign rr_transfer_sel[transfer_i] = (abs_rr_dest == transfer_i);
    end
  endgenerate
  wire [7:0] abs_rr_store_upper =
      ({8{rr_transfer_sel[0]}} & bc_long[23:16]) |
      ({8{rr_transfer_sel[1]}} & de_long[23:16]) |
      ({8{rr_transfer_sel[2]}} & hl_long[23:16]) |
      ({8{rr_transfer_sel[3]}} & ixu_reg) |
      ({8{rr_transfer_sel[4]}} & iyu_reg) |
      ({8{rr_transfer_sel[5]}} & spl_reg[23:16]);
  wire upper_step_valid = upper_step_wr &&
                          (((page_reg == `MAIN_PG) && !opcode_pair[11]) ||
                           (((page_reg == `DD_PAGE) || (page_reg == `FD_PAGE)) &&
                            opcode_pair[10]));
  // v050e12b: select data by instruction class, not by the late
  // write pulse. These classes are mutually exclusive for a given page
  // and opcode. Data is don't-care when no upper register is written.
  wire upper_src_lea = lea24;
  wire upper_src_ex = stack_ex;
  wire upper_src_mem = ld_imm24 || abs_rr_opcode || ind_rr_opcode || stack_pop;
  wire upper_src_arith = !(upper_src_lea || upper_src_ex || upper_src_mem);
  // ALUOUT performs the same upper-lane selection; retain this read alias.
  wire [7:0] upper_write_data = data_bus24[23:16];
  // v050e12c: reuse the original 16-bit register-write selection.
  // A two-byte write selects the same register pair in the upper lane:
  // no independent opcode/page -> destination decode for arithmetic,
  // LEA, block step or EX (SP). The original long-write qualification
  // remains essential: an 8-bit LD/ALU/MLT must not alter an upper byte.
  wire [4:0] upper_word_sel = {
      wr_addr[`WR_IYH] && wr_addr[`WR_IYL],
      wr_addr[`WR_IXH] && wr_addr[`WR_IXL],
      wr_addr[`WR_HH] && wr_addr[`WR_LL],
      wr_addr[`WR_DD] && wr_addr[`WR_EE],
      wr_addr[`WR_BB] && wr_addr[`WR_CC]};
  wire upper_pair_wr = upper_step_valid || rr_math_wr ||
                       stack_ex_upper_wr || lea_wr || block_step_wr;
  // Unlike the common pair writes, the third byte of LD/POP is
  // committed before the legacy IF1B low-word write. Reuse the transfer
  // decoder for that byte; preserve the existing cycle and WAIT guards.
  wire upper_early_wr = upper_imm_wr || upper_mem_wr || stack_pop_upper_wr;
  wire [4:0] upper_dest_ce = ({5{upper_pair_wr}} & upper_word_sel) |
                            ({5{upper_early_wr}} & rr_transfer_sel[4:0]);
  // v050e8: exchange the upper DE/HL bytes on exactly the same CE as
  // the existing lower-word exchange. EXX already selects the same
  // main/alternate bank for both lower and upper register bytes.
  wire upper_ex_dehl = data_long && ex_dehl_reg &&
                       (state_reg == `sIF1B) && ld_regf &&
                       wr_addr[`WR_DD] && wr_addr[`WR_EE] &&
                       wr_addr[`WR_HH] && wr_addr[`WR_LL];
  // Same organization as the original low-byte register interface:
  // common data, independent register enables, local EX data selection.
  wire ld_m_bcu = !alt_bnk_reg && !upper_ex_dehl && upper_dest_ce[0];
  wire ld_a_bcu =  alt_bnk_reg && !upper_ex_dehl && upper_dest_ce[0];
  wire ld_m_deu = !alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[1]);
  wire ld_a_deu =  alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[1]);
  wire ld_m_hlu = !alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[2]);
  wire ld_a_hlu =  alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[2]);
  wire ld_ixu = !upper_ex_dehl && upper_dest_ce[3];
  wire ld_iyu = !upper_ex_dehl && upper_dest_ce[4];
  wire [7:0] upper_de_data = upper_ex_dehl ? hl_long[23:16] : upper_write_data;
  wire [7:0] upper_hl_data = upper_ex_dehl ? de_long[23:16] : upper_write_data;
  // N3c: use the common ALUOUT bus and retain both local exchange muxes.
  // No new clock enable, register, state, or address-selection logic.
  wire [23:0] de_write_data24 = {upper_de_data, de_reg_in};
  wire [23:0] hl_write_data24 = {upper_hl_data, data_bus};
  // SPL is written only in the SP register block below.
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      m_bc24_reg[23:16] <= 8'h00; m_de24_reg[23:16] <= 8'h00; m_hl24_reg[23:16] <= 8'h00;
      a_bc24_reg[23:16] <= 8'h00; a_de24_reg[23:16] <= 8'h00; a_hl24_reg[23:16] <= 8'h00;
      ix24_reg[23:16] <= 8'h00; iy24_reg[23:16] <= 8'h00;
    end else if (cpu_ce) begin
      if (ld_m_bcu) m_bc24_reg[23:16] <= data_bus24[23:16];
      if (ld_a_bcu) a_bc24_reg[23:16] <= data_bus24[23:16];
      if (ld_m_deu) m_de24_reg[23:16] <= de_write_data24[23:16];
      if (ld_a_deu) a_de24_reg[23:16] <= de_write_data24[23:16];
      if (ld_m_hlu) m_hl24_reg[23:16] <= hl_write_data24[23:16];
      if (ld_a_hlu) a_hl24_reg[23:16] <= hl_write_data24[23:16];
      if (ld_ixu) ix24_reg[23:16] <= data_bus24[23:16];
      if (ld_iyu) iy24_reg[23:16] <= data_bus24[23:16];
    end
  end


  /*****************************************************************************************/
  /*                                                                                       */
  /* input synchronization                                                                 */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      nmi_hld    <= 1'b0;
      valid_dma  <= 1'b0;
      valid_int  <= 1'b0;
      valid_nmi  <= 1'b0;
      valid_xhlt <= 1'b0;
      end
    else if (cpu_ce) begin
      nmi_hld    <= (nmi_req && !valid_nmi) || (!(ivec_rd && nmi_reg) && nmi_hld);
      valid_dma  <= dma_req;
      valid_int  <= nmi_req || nmi_hld || ((&ief_ctl[1:0] || ief1_reg) && int_req);
      valid_nmi  <= nmi_req || nmi_hld;
      valid_xhlt <= !dma_req && (nmi_req || nmi_hld || (ief1_reg && int_req));
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt mode and enables                                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      ief1_reg   <= 1'b0;
      ief2_reg   <= 1'b0;
      imd1_reg   <= 1'b0;
      imd2_reg   <= 1'b0;
      end
    else if (cpu_ce) begin
      if (|ief_ctl[2:1]) ief1_reg <= (ief_ctl[1]) ? ief_ctl[0] : (ief_ctl[0] && ief2_reg);
      if (|ief_ctl[2:1]) ief2_reg <= (ief_ctl[1]) ? ief_ctl[0] :
                                     (ief_ctl[0]) ? ief2_reg   : (nmi_reg && ief1_reg);
      if (|imd_ctl)      imd1_reg <= imd_ctl[1] && !imd_ctl[0];
      if (|imd_ctl)      imd2_reg <= &imd_ctl;
      end
    end

  assign vector_int = imd2_reg && !nmi_reg;

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt pending                                                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (pc_sel or wait_st) begin
    case (pc_sel)
      `PC_DMA,                                             /* dma xfer dma sample          */
      `PC_INT:  ld_dmar = 1'b1;                            /* block inst dma sample        */
      `PC_NILD: ld_dmar = !wait_st;                        /* inst end dma sample          */
      default:  ld_dmar = 1'b0;
      endcase
    end

  always @ (pc_sel or wait_st) begin
    case (pc_sel)
      `PC_INT:  ld_intr = 1'b1;                            /* block inst int sample        */
      `PC_NILD: ld_intr = !wait_st;                        /* inst end int sample          */
      default:  ld_intr = 1'b0;
      endcase
    end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      dmar_reg <= 1'b0;
      intr_reg <= 1'b0;
      nmi_reg  <= 1'b0;
      xhlt_reg <= 1'b0;
      end
    else if (cpu_ce) begin
      if (ld_dmar) dmar_reg <= valid_dma;
      if (ld_intr) intr_reg <= !valid_dma && (valid_nmi || (ief1_reg && valid_int));
      if (ld_intr) nmi_reg  <= !valid_dma &&  valid_nmi;
      if (ld_intr) xhlt_reg <= !valid_dma &&  valid_xhlt;
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* register control                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  // Factor PC data-write CE before the override encoder. Keep the
  // original effective pc_sel for interrupt/DMA sampling unchanged.
  wire raw_pc_write = (pc_sel_raw == `PC_LD) ||
      ((pc_sel_raw == `PC_NILD) && !((ief1_reg && valid_int) || valid_nmi || valid_dma)) ||
      ((pc_sel_raw == `PC_NILD2) && !(intr_reg || dmar_reg));
  assign ld_pc = !wait_st && (width_dec || (!(abs_rr_loop || stack_loop) && raw_pc_write));

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      alt_af_reg  <= 1'b0;
      alt_bnk_reg <= 1'b0;
      ex_dehl_reg <= 1'b0;
      end
    else if (cpu_ce) begin
      alt_af_reg  <= ex_af_pls   ^ alt_af_reg;
      alt_bnk_reg <= ex_bank_pls ^ alt_bnk_reg;
      ex_dehl_reg <= ex_dehl_inst && ld_ctrl;
      end
    end

  assign ld_flag = (sflg_en || zflg_en || |hflg_ctl || |pflg_ctl || |nflg_ctl ||
                    cflg_en) && !wait_st;
  wire mb_commit = adl_mode && (state_reg == `sDEC2) &&
                   (page_reg == `ED_PAGE) && ld_ctrl && !wait_st;
  // Native conditional JP consumes the third immediate even if false.
  // CALL consumes it before starting any stack write.
  wire jp_abs = (page_reg == `MAIN_PG) &&
                (op_jpu || (native_ctrl && op_jpc));
  wire ctrl_indirect = native_ctrl && stack_page && inst_reg == 8'he9;
  wire ctrl_rel = native_ctrl && page_reg == `MAIN_PG &&
                  (inst_reg == 8'h10 || inst_reg == 8'h18 ||
                   (inst_reg & 8'he7) == 8'h20);
  // A signed byte can cross a 64 KiB boundary only from 00xx/FFxx.
  // Check the low-byte carry independently of the 16-bit ALUMATH;
  // like SPL, select the adjusted upper byte on the data path.
  wire [8:0] pc_rel_low_sum = {1'b0, pc_reg[7:0]} + {1'b0, din0_reg};
  wire pc_rel_wrap = din0_reg[7] ?
                     (!(|pc_reg[15:8]) && !pc_rel_low_sum[8]) :
                     ((&pc_reg[15:8]) && pc_rel_low_sum[8]);
  wire [7:0] pc_rel_adjusted = din0_reg[7] ? pc_dec_bank : pc_inc_bank;
  wire [7:0] pc_rel_bank = pc_rel_wrap ?
                           pc_rel_adjusted : pc_reg[23:16];
  // Repeating block instructions exit through PCA/PCO. At ordinary
  // completion the PC is unchanged; on an early interrupt/DMA exit
  // the legacy sequencer rewinds it by two bytes. Use the same bank
  // for the target fetch address and the PC register.
  wire block_pc_target = block24 && inst_reg[4] && state_reg == `sPCO;
  wire [7:0] block_pc_bank =
      ((alua_reg == `ALUA_M2) && !(|pc_reg[15:1])) ? pc_dec_bank : pc_reg[23:16];
  wire ctrl_target = ctrl_push && state_reg == `sWR2B;
  wire [7:0] ctrl_target_bank = ctrl_rst ? 8'h00 : jp_upper;
  wire [7:0] ctrl_indirect_bank = rr_step_upper;
  wire abs_mem24 = imm_long && ((page_reg == `MAIN_PG && op_abs_a) || abs_rr_opcode);
  wire ld_imm24 = data_long && imm_long &&
                  ((page_reg == `MAIN_PG && op_ldimm_main) ||
                   (ind_rr_index && op_ldimm_index));
  wire imm3_kind = ((jp_abs || ctrl_call) && imm_long) || ld_imm24 || abs_mem24;
  wire jp_commit = jp_abs && (state_reg == `sPCA) && ld_ctrl && !wait_st;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin jp_third <= 0; jp_upper <= 0; end
    else if (cpu_ce && ld_ctrl) begin
      if (state_reg == `sOF2B && imm3_kind) begin
        if (!jp_third) jp_third <= 1;
        else begin jp_upper <= data_in; jp_third <= 0; end
      end
    end
  end
  wire width_opcode = op_width;
  assign data_long = prefix_valid ? prefix_data_long : adl_mode;
  assign imm_long = prefix_valid ? prefix_imm_long : adl_mode;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      madl_mode <= 1'b0;
      prefix_valid <= 1'b0;
      prefix_data_long <= 1'b0;
      prefix_imm_long <= 1'b0;
      prefix_pending <= 1'b0;
    end else if (cpu_ce && ld_ctrl) begin
      if (state_reg == `sDEC2 && page_reg == `ED_PAGE && !wait_st) begin
        if (inst_reg == 8'h7d) madl_mode <= 1'b1;
        if (inst_reg == 8'h7e) madl_mode <= 1'b0;
      end
      if (state_reg == `sDEC1) begin
        prefix_pending <= width_opcode;
        if (width_opcode) begin
          prefix_valid <= 1'b1;
          prefix_data_long <= inst_reg[3];
          prefix_imm_long <= inst_reg[4];
        end
      end
      if (state_reg == `sIF1B) begin
        if (!prefix_pending) prefix_valid <= 1'b0;
        prefix_pending <= 1'b0;
      end
      if (state_reg == `sINTA || state_reg == `sDMA1) begin
        prefix_valid <= 1'b0;
        prefix_pending <= 1'b0;
      end
    end
  end
  wire mb_write = mb_commit && (inst_reg == 8'h6d);
  wire mb_read  = mb_commit && (inst_reg == 8'h6e);
  assign ld_regf = wr_addr[`WR_REG] && !wait_st;

  /*****************************************************************************************/
  /*                                                                                       */
  /* cpu register interface                                                                */
  /*                                                                                       */
  /*****************************************************************************************/
  assign ff_reg_in    = (ld_flag)     ? new_flags : data_bus[7:0];
  assign de_reg_in    = (ex_dehl_reg) ? hl_reg_out : data_bus;

  assign ld_m_aa =   ld_regf && wr_addr[`WR_AA] && !alt_af_reg;
  assign ld_m_ff = ((ld_regf && wr_addr[`WR_FF]) || ld_flag) && !alt_af_reg;
  assign ld_m_bb =   ld_regf && wr_addr[`WR_BB] && !alt_bnk_reg;
  assign ld_m_cc =   ld_regf && wr_addr[`WR_CC] && !alt_bnk_reg;
  assign ld_m_dd =   ld_regf && wr_addr[`WR_DD] && !alt_bnk_reg;
  assign ld_m_ee =   ld_regf && wr_addr[`WR_EE] && !alt_bnk_reg;
  assign ld_m_hh =   ld_regf && wr_addr[`WR_HH] && !alt_bnk_reg;
  assign ld_m_ll =   ld_regf && wr_addr[`WR_LL] && !alt_bnk_reg;
  assign ld_a_aa =   ld_regf && wr_addr[`WR_AA] &&  alt_af_reg;
  assign ld_a_ff = ((ld_regf && wr_addr[`WR_FF]) || ld_flag) &&  alt_af_reg;
  assign ld_a_bb =   ld_regf && wr_addr[`WR_BB] &&  alt_bnk_reg;
  assign ld_a_cc =   ld_regf && wr_addr[`WR_CC] &&  alt_bnk_reg;
  assign ld_a_dd =   ld_regf && wr_addr[`WR_DD] &&  alt_bnk_reg;
  assign ld_a_ee =   ld_regf && wr_addr[`WR_EE] &&  alt_bnk_reg;
  assign ld_a_hh =   ld_regf && wr_addr[`WR_HH] &&  alt_bnk_reg;
  assign ld_a_ll =   ld_regf && wr_addr[`WR_LL] &&  alt_bnk_reg;
  assign ld_sp   =   ld_regf && wr_addr[`WR_SP];
  assign ld_ixh  =   ld_regf && wr_addr[`WR_IXH];
  assign ld_ixl  =   ld_regf && wr_addr[`WR_IXL];
  assign ld_iyh  =   ld_regf && wr_addr[`WR_IYH];
  assign ld_iyl  =   ld_regf && wr_addr[`WR_IYL];
  assign ld_ii   =   ld_regf && wr_addr[`WR_II];
  assign ld_rr   =   ld_regf && wr_addr[`WR_RR];
  assign ld_tmp  =   ld_regf && wr_addr[`WR_TMP];

  assign af_reg_out = (alt_af_reg)  ? {a_aa_reg, a_ff_reg} : {m_aa_reg, m_ff_reg};
  assign bc_reg_out = bc_long[15:0];
  assign de_reg_out = de_long[15:0];
  assign hl_reg_out = hl_long[15:0];
  assign aa_reg_out = af_reg_out[15:8];
  assign ff_reg_out = af_reg_out[7:0];
  assign carry_bit  = af_reg_out[0];
  assign par_bit    = af_reg_out[2];
  assign sign_bit   = af_reg_out[7];
  assign zero_bit   = af_reg_out[6];
  assign hi_byte    = (wr_addr[`WR_AA] && !wr_addr[`WR_FF]) ||
                      (wr_addr[`WR_BB] && !wr_addr[`WR_CC]) ||
                      (wr_addr[`WR_DD] && !wr_addr[`WR_EE]) ||
                      (wr_addr[`WR_HH] && !wr_addr[`WR_LL]) ||
                      (wr_addr[`WR_IXH]&& !wr_addr[`WR_IXL]) ||
                      (wr_addr[`WR_IYH]&& !wr_addr[`WR_IYL]) ||
                       wr_addr[`WR_II] || wr_addr[`WR_RR];

  /*****************************************************************************************/
  /*                                                                                       */
  /* cpu registers                                                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge clearb) begin
    if (!clearb) begin
      m_aa_reg <= 8'h00;
      m_ff_reg <= 8'h00;
      m_bc24_reg[15:8] <= 8'h00;
      m_bc24_reg[7:0] <= 8'h00;
      m_de24_reg[15:8] <= 8'h00;
      m_de24_reg[7:0] <= 8'h00;
      m_hl24_reg[15:8] <= 8'h00;
      m_hl24_reg[7:0] <= 8'h00;
      a_aa_reg <= 8'h00;
      a_ff_reg <= 8'h00;
      a_bc24_reg[15:8] <= 8'h00;
      a_bc24_reg[7:0] <= 8'h00;
      a_de24_reg[15:8] <= 8'h00;
      a_de24_reg[7:0] <= 8'h00;
      a_hl24_reg[15:8] <= 8'h00;
      a_hl24_reg[7:0] <= 8'h00;
      ix24_reg[15:0]   <= 16'h0000;
      iy24_reg[15:0]   <= 16'h0000;
      end
    else if (cpu_ce) begin
      if (mb_read && !alt_af_reg) m_aa_reg <= mbase;
      else if (ld_m_aa) m_aa_reg <= data_bus[15:8];
      if (ld_m_ff) m_ff_reg <= ff_reg_in;
      if (ld_m_bb) m_bc24_reg[15:8] <= data_bus24[15:8];
      if (ld_m_cc) m_bc24_reg[7:0] <= data_bus24[7:0];
      if (ld_m_dd) m_de24_reg[15:8] <= de_write_data24[15:8];
      if (ld_m_ee) m_de24_reg[7:0] <= de_write_data24[7:0];
      if (ld_m_hh) m_hl24_reg[15:8] <= hl_write_data24[15:8];
      if (ld_m_ll) m_hl24_reg[7:0] <= hl_write_data24[7:0];
      if (mb_read && alt_af_reg) a_aa_reg <= mbase;
      else if (ld_a_aa) a_aa_reg <= data_bus[15:8];
      if (ld_a_ff) a_ff_reg <= ff_reg_in;
      if (ld_a_bb) a_bc24_reg[15:8] <= data_bus24[15:8];
      if (ld_a_cc) a_bc24_reg[7:0] <= data_bus24[7:0];
      if (ld_a_dd) a_de24_reg[15:8] <= de_write_data24[15:8];
      if (ld_a_ee) a_de24_reg[7:0] <= de_write_data24[7:0];
      if (ld_a_hh) a_hl24_reg[15:8] <= hl_write_data24[15:8];
      if (ld_a_ll) a_hl24_reg[7:0] <= hl_write_data24[7:0];
      if (ld_ixh)  ix24_reg[15:8] <= data_bus24[15:8];
      if (ld_ixl)  ix24_reg[7:0]  <= data_bus24[7:0];
      if (ld_iyh)  iy24_reg[15:8] <= data_bus24[15:8];
      if (ld_iyl)  iy24_reg[7:0]  <= data_bus24[7:0];
      end
    end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      ii_reg  <= 8'h00;
      pc_reg  <= 24'h000000;
      rr_reg  <= 8'h00;
      sp_reg  <= 16'h0000;
      spl_reg <= 24'h000000;
      tmp_reg <= 16'h0000;
      end
    else if (cpu_ce) begin
      if (ld_ii)  ii_reg  <= data_bus[15:8];
      if (jp_commit) begin
        pc_reg <= {data_long ? (imm_long ? jp_upper : mbase) : mbase,
                   din1_reg, din0_reg};
      end else if (ld_pc) begin
        if (jp_third && state_reg == `sOF2A)
          pc_reg <= {adl_mode ? pc_seq_bank : mbase, pc_inc_low};
        else
          // Keep all upper-byte choices on the PC data path.
          pc_reg <= {block_pc_target ? block_pc_bank :
                     ctrl_target ? ctrl_target_bank :
                     (ctrl_ret && state_reg == `sPCA) ? stack_ex_upper :
                     (ctrl_indirect && state_reg == `sPCO) ? ctrl_indirect_bank :
                     (ctrl_rel && state_reg == `sPCA) ? pc_rel_bank :
                     adl_mode ? ((pc_inc_carry && state_reg != `sPCA) ?
                                 pc_inc_bank : pc_reg[23:16]) : mbase,
                     data_bus};
      end
      if (ld_rr)
        rr_reg  <= data_bus[15:8];
`ifdef RREG_EMU
      else
        rr_reg[6:0] <= rr_reg[6:0] + {6'h0, rreg_en && !dmar_reg && !wait_st};
`endif
      if (ld_sp) begin
        if (data_long) begin
          spl_reg[15:0] <= data_bus;
          // v050e9a: the SP step is always +/-1. Reuse the existing
          // stack address boundary detectors and precomputed bank values.
          // The lower 16-bit ALUMATH still writes data_bus as before.
          // Do not feed its late carry16 into SPL's upper-byte write mux:
          // synthesis can turn a conditional self-hold into a CE path.
          if (aluop_reg == `ALUOP_ADD && alub_reg[`AB_SP]) begin
            if (alua_reg == `ALUA_M1)
              spl_reg[23:16] <= spl_low_wrap_dec ? spl_dec_bank : spl_reg[23:16];
            else if (alua_reg == `ALUA_ONE)
              spl_reg[23:16] <= spl_low_wrap_inc ? spl_inc_bank : spl_reg[23:16];
          end else if (stack_page && inst_reg == 8'hf9)
            spl_reg[23:16] <= rr_step_upper; // LD SP,HL/IX/IY
        end else sp_reg <= data_bus;
      end
      // Upper byte arrives before the existing IF1B low-word commit.
      if ((upper_imm_wr && imm_sp_opcode) || (upper_mem_wr && abs_sp_opcode))
        spl_reg[23:16] <= data_in;
      if (ld_tmp) tmp_reg <= (ivec_rd) ? {ii_reg, data_in} : data_bus;
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* temporary flag                                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  assign ld_tflg = |tflg_ctl && !wait_st;

  always @ (tflg_ctl or alu_one or alu_zero or ff_reg_out or
            block_count_cycle or block_bc_last) begin
    casex (tflg_ctl)
      `TFLG_1:  tflg_nxt = alu_one;                        /* blk set if done (next xfr)   */
      `TFLG_Z:  tflg_nxt = block_count_cycle ? block_bc_last : alu_zero;
      `TFLG_B:  tflg_nxt = alu_zero || !ff_reg_out[2];     /* blk cp set if done or match  */
      default:  tflg_nxt = 1'b0;
      endcase
    end

  always @ (posedge clkc or negedge resetb) begin
    if      (!resetb) tflg_reg <= 1'b0;
    else if (cpu_ce) if (ld_tflg) tflg_reg <= tflg_nxt;
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* data input and data output registers                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  assign ld_dout_io   = do_ctl[1] && !wait_st;
  assign ld_dout_mem  = do_ctl[2] && !wait_st;

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      din0_reg     <= 8'h00;
      din1_reg     <= 8'h00;
      dout_io_reg  <= 8'h00;
      dout_mem_reg <= 8'h00;
      end
    else if (cpu_ce) begin
      if (di_ctl[0])   din0_reg     <= data_in;
      if (di_ctl[1] && !(jp_third && state_reg == `sOF2B) &&
          !(abs_rr_third && state_reg == `sRD2B) &&
          !stack_read_upper) din1_reg <= data_in;
      if (ld_dout_io)  dout_io_reg  <= data_bus[7:0];
      if (ld_dout_mem)
        dout_mem_reg <= (pea24 && !stack_third && state_reg == `sWR1A) ?
                        index_addr_upper :
                        (ctrl_push && !stack_third && state_reg == `sWR1A) ?
                        pc_reg[23:16] :
                        ((abs_rr_third && state_reg == `sWR2A) ||
                         (stack_push && !stack_third && state_reg == `sWR1A) ||
                         (stack_ex && stack_third && state_reg == `sWR2A)) ?
                        abs_rr_store_upper :
                        ((do_ctl[0]) ? data_bus[15:8] : data_bus[7:0]);
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* instruction and page registers                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      inst_reg <= 8'h00;
      opcode_pair <= 16'h1111; // opcode 00: one-hot bit 0 of every group
      opcode_prefix <= 4'b0000; // opcode 00 is no Z80 prefix
      op_call <= 1'b0;
      op_ret <= 1'b0;
      op_rst <= 1'b0;
      op_push_main <= 1'b0;
      op_pop_main <= 1'b0;
      op_push_index <= 1'b0;
      op_pop_index <= 1'b0;
      op_ex_sp <= 1'b0;
      op_lea <= 1'b0;
      op_pea <= 1'b0;
      op_block <= 1'b0;
      op_abs_main <= 1'b0;
      op_abs_ed <= 1'b0;
      op_ind_common <= 1'b0;
      op_ind_ed <= 1'b0;
      op_ind_index <= 1'b0;
      op_jpu <= 1'b0;
      op_jpc <= 1'b0;
      op_abs_a <= 1'b0;
      op_ldimm_main <= 1'b0;
      op_ldimm_index <= 1'b0;
      op_width <= 1'b0;
    end else if (cpu_ce && ld_inst) begin
      inst_reg <= data_in;
      // N4b: raw prefix type, sampled with inst_reg, also on CB/ED/DD/FD pages.
      // Only CONTROL's page/state context interprets the byte as a prefix.
      opcode_prefix <= {(data_in == 8'hfd), (data_in == 8'hed),
                        (data_in == 8'hdd), (data_in == 8'hcb)};
      // Capture on the SAME edge/CE as inst_reg. Never latch page or ADL.
      opcode_pair <= {
        (data_in[7:6] == 2'b11), (data_in[7:6] == 2'b10), (data_in[7:6] == 2'b01), (data_in[7:6] == 2'b00),
        (data_in[5:4] == 2'b11), (data_in[5:4] == 2'b10), (data_in[5:4] == 2'b01), (data_in[5:4] == 2'b00),
        (data_in[3:2] == 2'b11), (data_in[3:2] == 2'b10), (data_in[3:2] == 2'b01), (data_in[3:2] == 2'b00),
        (data_in[1:0] == 2'b11), (data_in[1:0] == 2'b10), (data_in[1:0] == 2'b01), (data_in[1:0] == 2'b00)
      };
      op_call <= (data_in == 8'hcd || (data_in & 8'hc7) == 8'hc4);
      op_ret <= (data_in == 8'hc9 || (data_in & 8'hc7) == 8'hc0);
      op_rst <= ((data_in & 8'hc7) == 8'hc7);
      op_push_main <= ((data_in & 8'hcf) == 8'hc5);
      op_pop_main <= ((data_in & 8'hcf) == 8'hc1);
      op_push_index <= (data_in == 8'he5);
      op_pop_index <= (data_in == 8'he1);
      op_ex_sp <= (data_in == 8'he3);
      op_lea <= ((data_in & 8'hce) == 8'h02 || data_in == 8'h54 || data_in == 8'h55);
      op_pea <= (data_in == 8'h65 || data_in == 8'h66);
      op_block <= ((data_in & 8'he6) == 8'ha0);
      op_abs_main <= (data_in == 8'h22 || data_in == 8'h2a);
      op_abs_ed <= ((data_in & 8'hc7) == 8'h43);
      op_ind_common <= (((data_in & 8'hc7) == 8'h07 && data_in[5:4] != 2'b11) || data_in == 8'h37 || data_in == 8'h3e || data_in == 8'h3f);
      op_ind_ed <= (data_in == 8'h36);
      op_ind_index <= (data_in == 8'h31);
      op_jpu <= (data_in == 8'hc3);
      op_jpc <= ((data_in & 8'hc7) == 8'hc2);
      op_abs_a <= (data_in == 8'h32 || data_in == 8'h3a);
      op_ldimm_main <= (data_in == 8'h01 || data_in == 8'h11 || data_in == 8'h21 || data_in == 8'h31);
      op_ldimm_index <= (data_in == 8'h21);
      op_width <= (data_in == 8'h40 || data_in == 8'h49 || data_in == 8'h52 || data_in == 8'h5b);
    end
  end

  always @ (posedge clkc or negedge resetb) begin
    if                 (!resetb) page_reg <= 4'b0000;
    else if (cpu_ce) if (ld_page && ld_ctrl) page_reg <= page_sel;
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu control pipeline registers                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (aluop_sel) begin
    case (aluop_sel) //synopsys parallel_case
      `ALUOP_DAA:  daa_sel = 1'b1;
      default:     daa_sel = 1'b0;
      endcase
    end

  always @ (aluop_sel) begin
    case (aluop_sel) //synopsys parallel_case
      `ALUOP_BDEC: decr_sel = 1'b1;
      default:     decr_sel = 1'b0;
      endcase
    end

  always @ (aluop_sel) begin
    case (aluop_sel) //synopsys parallel_case
      `ALUOP_ADC,
      `ALUOP_ADD,
      `ALUOP_PASS,
      `ALUOP_SBC,
      `ALUOP_SUB:  word_sel = 1'b1;
      default:     word_sel = 1'b0;
      endcase
    end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      addsel_reg <= `ADD_RSTVAL;
      alua_reg   <= `ALUA_RSTVAL;
      alub_reg   <= `ALUB_RSTVAL;
      aluop_reg  <= `ALUOP_RSTVAL;
      daa_op     <= 1'b0;
      decr_op    <= 1'b0;
      word_op    <= 1'b0;
      end
    else if (cpu_ce) if (ld_ctrl) begin
      addsel_reg <= add_sel;
      alua_reg   <= alua_sel;
      alub_reg   <= alub_sel;
      aluop_reg  <= aluop_sel;
      daa_op     <= daa_sel;
      decr_op    <= decr_sel;
      word_op    <= word_sel;
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* bit manipulation constant generator                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  assign bit7     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b111);
  assign bit6     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b110);
  assign bit5     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b101);
  assign bit4     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b100);
  assign bit3     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b011);
  assign bit2     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b010);
  assign bit1     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b001);
  assign bit0     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b000);
  assign bit_mask = {bit7, bit6, bit5, bit4, bit3, bit2, bit1, bit0};

  /*****************************************************************************************/
  /*                                                                                       */
  /* decimal adjust accumulator constant generator                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  assign daa_l1 = !ff_reg_out[1] && !ff_reg_out[4] &&
                  (!aa_reg_out[3] || (aa_reg_out[3] && !aa_reg_out[2] && !aa_reg_out[1]));
  assign daa_l2 = !ff_reg_out[1] && !ff_reg_out[4] &&
                  (aa_reg_out[3] && (aa_reg_out[2] || aa_reg_out[1]));
  assign daa_l3 = !ff_reg_out[1] &&  ff_reg_out[4] && (!aa_reg_out[3] && !aa_reg_out[2]);
  assign daa_l4 =  ff_reg_out[1] && !ff_reg_out[4] &&
                  (!aa_reg_out[3] || (aa_reg_out[3] && !aa_reg_out[2] && !aa_reg_out[1]));
  assign daa_l5 =  ff_reg_out[1] &&  ff_reg_out[4] &&
                  ((!aa_reg_out[3] && aa_reg_out[2] && aa_reg_out[1]) || aa_reg_out[3]);
  assign daa_h1 = !ff_reg_out[0] && (aa_reg_out[7] && (aa_reg_out[6] || aa_reg_out[5]));
  assign daa_h2 =  ff_reg_out[0] &&
                  (!aa_reg_out[7] && !aa_reg_out[6] && (!aa_reg_out[5] || !aa_reg_out[4]));
  assign daa_h3 = !ff_reg_out[0] &&
                  (aa_reg_out[7] && (aa_reg_out[6] || aa_reg_out[5] || aa_reg_out[4]));
  assign daa_h4 =  ff_reg_out[0] && (!aa_reg_out[7] && !aa_reg_out[6]);
  assign daa_h5 =  ff_reg_out[0] &&
                  ((aa_reg_out[6] && aa_reg_out[5] && aa_reg_out[4]) || aa_reg_out[7]);
  assign daa_h6 = !ff_reg_out[0] &&
                  ((!aa_reg_out[6] && !aa_reg_out[5] && !aa_reg_out[4]) || !aa_reg_out[7]);
  assign daa_h7 =  ff_reg_out[0] && ((aa_reg_out[6] && aa_reg_out[5]) || aa_reg_out[7]);

  assign daa1   = daa_l2 || daa_l3 || daa_l5;
  assign daa2   = daa_l2 || daa_l3;
  assign daa3   = daa_l5;
  assign daa4   = daa_l5 && (daa_h6 || daa_h7);
  assign daa5   = (daa_l1 && (daa_h1 || daa_h2)) || (daa_l2 && (daa_h2 || daa_h3)) ||
                  (daa_l3 && (daa_h1 || daa_h4)) || (daa_l4 && daa_h5) ||
                  (daa_l5 && daa_h6);
  assign daa6   = (daa_l1 && (daa_h1 || daa_h2)) || (daa_l2 && (daa_h2 || daa_h3)) ||
                  (daa_l3 && (daa_h1 || daa_h4)) || (daa_l5 && daa_h6);
  assign daa7   = (daa_l4 && daa_h5) || (daa_l5 && (daa_h6 || daa_h7));

  assign daa_out   = {daa7, daa6, daa5, daa4, daa3, daa2, daa1, 1'b0};
  assign carry_daa = (daa_l1 && (daa_h1 || daa_h2)) || (daa_l2 && (daa_h2 || daa_h3)) ||
                     (daa_l3 && (daa_h1 || daa_h4)) || (daa_l4 && daa_h5) ||
                     (daa_l5 && daa_h7);

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt/restart address generator                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  assign rst_addr = {2'b00, inst_reg[5:3], 3'b000};

  always @ (nmi_reg or imd2_reg or imd1_reg or din0_reg or din1_reg) begin
    casex ({nmi_reg, imd2_reg, imd1_reg})
      3'b001:  int_addr = 16'h0038;
      3'b010:  int_addr = {din1_reg, din0_reg};
      3'b1xx:  int_addr = 16'h0066;
      default: int_addr = 16'h0000;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu input selects                                                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  aluamux AMUX ( .adda_in(adda_in), .alua_in(alua_full), .alua_reg(alua_reg),
                 .aa_reg_out(aa_reg_out), .bit_mask(bit_mask), .daa_out(daa_out),
                 .hl_reg_out(hl_long), .ii_reg(ii_reg), .int_addr(int_addr),
                 .ix_reg(ix_long), .iy_reg(iy_long), .pc_reg(pc_reg[15:0]), .rr_reg(rr_reg),
                 .rst_addr(rst_addr), .tmp_reg(tmp_reg) );

  alubmux BMUX ( .addb_in(addb_in), .alub_in(alub_full), .alub_reg(alub_reg),
                 .af_reg_out(af_reg_out), .bc_reg_out(bc_long), .de_reg_out(de_long),
                 .din0_reg(din0_reg), .din1_reg(din1_reg), .hl_reg_out(hl_long),
                 .ix_reg(ix_long), .iy_reg(iy_long), .pc_reg(pc_reg[15:0]), .sp_reg({spl_reg[23:16], sp_active}),
                 .tmp_reg(tmp_reg) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* function units                                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  alu_log  ALULOG  ( .logic_c(logic_c), .logic_hc(logic_hc), .logic_out(logic_out),
                     .alua_in(alua_in), .alub_in(alub_in), .aluop_reg(aluop_reg[`AOP_IDX:0]),
                     .carry_bit(carry_bit) );

  assign adder_out = adder_full[15:0];
  alu_math ALUMATH ( .carry16(carry16), .carry24(carry24), .adder_c(adder_c),
                     .adder_hc(adder_hc), .adder_out(adder_full), .adder_ov(adder_ov),
                     .alua_in(alua_full), .alub_in(alub_full),
                     .aluop_reg(aluop_reg[`AOP_IDX:0]), .carry_bit(carry_bit),
                     .carry_daa(carry_daa), .daa_op(daa_op), .word_op(word_op) );

  alu_shft ALUSHFT ( .shft_c(shft_c), .shft_out(shft_out), .alub_in(alub_in[7:0]),
                     .aluop_reg(aluop_reg[`AOP_IDX:0]), .carry_bit(carry_bit) );
  wire [15:0] mult_out = alub_in[15:8] * alub_in[7:0];
  aluout   ALUOUT  ( .cry_nxt(cry_nxt), .data_bus(data_bus24), .hcar_nxt(hcar_nxt),
                     .one_nxt(one_nxt), .par_nxt(par_nxt), .sign_nxt(sign_nxt),
                     .zero_nxt(zero_nxt), .adder_c(adder_c), .adder_hc(adder_hc),
                     .adder_out(adder_full),
                     .upper_src_arith(upper_src_arith), .upper_src_lea(upper_src_lea),
                     .upper_src_ex(upper_src_ex), .upper_src_mem(upper_src_mem),
                     .lea_upper(index_addr_upper), .ex_upper(stack_ex_upper), .mem_upper(data_in),
                     .hi_byte(hi_byte), .logic_c(logic_c),
                     .logic_hc(logic_hc), .logic_out(logic_out), .shft_c(shft_c),
                     .shft_out(shft_out), .mult_out(mult_out), .unit_sel(aluop_reg[7:6]), .word_op(word_op) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* flag generation                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  assign alu_carry = decr_op ^ cry_nxt;
  assign alu_hcar  = (hflg_ctl[1]) ? hflg_ctl[0] : (decr_op ^ hcar_nxt);
  assign alu_neg   = (nflg_ctl[1]) ? nflg_ctl[0] : sign_nxt;
  assign alu_one   = one_nxt;
  assign alu_sign  = sign_nxt;
  assign alu_zero  = zero_nxt;

  always @ (pflg_ctl or adder_ov or ief2_reg or par_nxt or zero_nxt or
            block_count_cycle or block_bc_last) begin
    case (pflg_ctl)
      `PFLG_V: alu_ovflo = adder_ov;
      `PFLG_1: alu_ovflo = 1'b1;
      `PFLG_P: alu_ovflo = par_nxt;
      `PFLG_B: alu_ovflo = block_count_cycle ? !block_bc_last : !zero_nxt;
      `PFLG_F: alu_ovflo = ief2_reg;
      default: alu_ovflo = 1'b0;
      endcase
    end

  assign new_flags[7] = (sflg_en) ? (rr_math_wr ? rr_math_result[7] : alu_sign) : ff_reg_out[7];
  assign new_flags[6] = (zflg_en) ? (rr_math_wr ? rr_math_zero : alu_zero) : ff_reg_out[6];
  assign new_flags[5] =                           ff_reg_out[5];
  assign new_flags[4] = (|hflg_ctl) ? alu_hcar  : ff_reg_out[4];
  assign new_flags[3] =                           ff_reg_out[3];
  assign new_flags[2] = (|pflg_ctl) ?
                         ((rr_math_wr && pflg_ctl == `PFLG_V) ? rr_math_overflow : alu_ovflo) :
                         ff_reg_out[2];
  assign new_flags[1] = (|nflg_ctl) ? alu_neg   : ff_reg_out[1];
  assign new_flags[0] = (cflg_en) ? (rr_math_wr ? rr_math_carry : alu_carry) : ff_reg_out[0];

  /*****************************************************************************************/
  /*                                                                                       */
  /* address alu                                                                           */
  /*                                                                                       */
  /*****************************************************************************************/
  assign bsign_ext = {addb_in[7],  addb_in[7],  addb_in[7],  addb_in[7],
                      addb_in[7],  addb_in[7],  addb_in[7],  addb_in[7]};

  // v050e4: reuse the existing signed-displacement address adder.
  // Zero-extend the 16-bit operands to expose the carry from bit 15.
  wire [16:0] addr_disp_sum = {1'b0, adda_in} +
                             {1'b0, bsign_ext[15:8], addb_in[7:0]};
  always @ (aluop_reg or adda_in or addb_in or addr_disp_sum) begin
    case (aluop_reg)
      `ALUOP_ADS:  adda_out = addr_disp_sum[15:0];
      `ALUOP_BADD,
      `ALUOP_ADD:  adda_out = adda_in + addb_in;
      `ALUOP_APAS: adda_out = adda_in;
      default:     adda_out = addb_in;
      endcase
    end

  assign addr_alu8 = (addsel_reg[`AD_ALU8]) ? {8'h00, adda_out[7:0]}   : 16'h0000;
  assign addr_alu = (addsel_reg[`AD_ALU]) ? adda_out   : 16'h0000;
  assign addr_hl  = (addsel_reg[`AD_HL])  ? hl_reg_out : 16'h0000;
  assign addr_pc  = (addsel_reg[`AD_PC])  ? pc_reg[15:0] : 16'h0000;
  assign addr_sp  = (addsel_reg[`AD_SP])  ? sp_active  : 16'h0000;

  // ADR1 selects ALU/DIN; ADR2 issues the absolute memory transaction.
  // Never apply the operand bank to instruction fetch or other ALU addresses.
  wire abs_mem_addr = abs_mem24 && (state_reg == `sADR2) && addsel_reg[`AD_ALU];
  // v050e5: the LD r,(HL) / LD (HL),r opcode families share the
  // existing ADR2 address path. Exactly one register field must be
  // memory (110), excluding HALT (76h) and register-only transfers.
  wire ld_mem_r = (inst_reg[7:6] == 2'b01) &&
                  ((inst_reg[5:3] == 3'b110) ^ (inst_reg[2:0] == 3'b110));
  wire ld_mem_n = (inst_reg == 8'h36);
  // v050e8: the byte ALU stays 8 bits; only the operand address expands.
  wire alu_mem_r = (inst_reg[7:6] == 2'b10) && (inst_reg[2:0] == 3'b110);
  wire incdec_mem_r = (inst_reg[7:1] == 7'b0011010); // 34 / 35
  wire cb_mem_r = (inst_reg[2:0] == 3'b110);
  wire cb_rmw = cb_mem_r && (inst_reg[7:6] != 2'b01); // BIT is read-only
  wire rrd_rld = (inst_reg == 8'h67 || inst_reg == 8'h6f);
  wire index_page = (page_reg == `DD_PAGE || page_reg == `FD_PAGE);
  wire index_cb_page = (page_reg == `DDCB_PG || page_reg == `FDCB_PG);
  wire indirect24 = data_long && (page_reg == `MAIN_PG) &&
                    (state_reg == `sADR2);
  // LD (HL),n launches its write in OF1B, not ADR2.
  wire indirect_hl = data_long && addsel_reg[`AD_HL] &&
                     (((state_reg == `sADR2) &&
                       (((page_reg == `MAIN_PG) &&
                         (ld_mem_r || alu_mem_r || incdec_mem_r)) ||
                        ((page_reg == `CB_PAGE) && cb_mem_r) ||
                        ((page_reg == `ED_PAGE) && rrd_rld))) ||
                      ((page_reg == `MAIN_PG) &&
                       (state_reg == `sOF1B) && ld_mem_n));
  wire indirect_bc = indirect24 && addsel_reg[`AD_ALU] &&
                     (inst_reg == 8'h02 || inst_reg == 8'h0a);
  wire indirect_de = indirect24 && addsel_reg[`AD_ALU] &&
                     (inst_reg == 8'h12 || inst_reg == 8'h1a);
  // Reuse the signed displacement adder for byte LD and ALU accesses.
  // DD/FD 36h launches the write in OF2B, after d and n.
  // DD/FD CB d op launches the read in IF3B, when the final opcode is
  // being latched (inst_reg still holds CB before this edge).
  wire indexed24 = data_long &&
                   addsel_reg[`AD_ALU] && (aluop_reg == `ALUOP_ADS) &&
                   ((index_page &&
                     (((state_reg == `sADR2) &&
                       (ld_mem_r || alu_mem_r || incdec_mem_r)) ||
                      ((state_reg == `sOF2B) && ld_mem_n))) ||
                    (index_cb_page && (state_reg == `sIF3B)));
  // The EXTINT address register holds the original read address across
  // RD2A (TRAN_RSTVAL). At RD2B the existing RMW microsequence issues a
  // write to the same low word (HL or TMP); reuse its latched high byte.
  // This adds no address state or register. BIT and normal reads must
  // not select it when RD2B launches the following instruction fetch.
  wire rmw_hl = addsel_reg[`AD_HL] &&
                (((page_reg == `MAIN_PG) && incdec_mem_r) ||
                 ((page_reg == `CB_PAGE) && cb_rmw) ||
                 ((page_reg == `ED_PAGE) && rrd_rld));
  wire rmw_index = addsel_reg[`AD_ALU] &&
                   ((index_page && incdec_mem_r) ||
                    (index_cb_page && cb_rmw));
  wire rmw_bank24 = data_long && (state_reg == `sRD2B) &&
                    (rmw_hl || rmw_index);
  // For +d, carry increments the bank. For -d, absence of carry
  // decrements it. Compute the adjusted bank in parallel with the low word.
  // The registered ALUA selection also handles ED LEA/PEA (not DD/FD).
  wire [7:0] index_upper = alua_reg[`AA_IY] ? iy_long[23:16] : ix_long[23:16];
  wire [7:0] index_adjusted = index_upper +
                              (addb_in[7] ? 8'hff : 8'h01);
  assign index_addr_upper = (addr_disp_sum[16] ^ addb_in[7]) ?
                            index_adjusted : index_upper;
  // First two bytes use the existing ADR2 and RD1B/WR1B address ALU.
  // The third launches at RD2B/WR2B while preserving the original PC path.
  // Only long data operations carry across 64 KiB.
  wire abs_rr_first = abs_rr_opcode && (data_long || imm_long) &&
                      (state_reg == `sADR2);
  wire abs_rr_second = abs_rr_opcode && (data_long || imm_long) &&
                       ((state_reg == `sRD1B) || (state_reg == `sWR1B));
  wire ind_rr_first = ind_rr_opcode && state_reg == `sADR2;
  wire ind_rr_second = ind_rr_opcode &&
                        (state_reg == `sRD1B || state_reg == `sWR1B);
  wire [15:0] rr_xfer_base_low = ind_rr_opcode && !ind_rr_index ? hl_reg_out : tmp_reg;
  // EXTINT retains the previous transaction's bank. Byte 1 crosses if
  // base=FFFF; byte 2 crosses if base=FFFE. No extra bank register.
  wire ind_rr_cross = abs_rr_loop ? rr_xfer_base_low == 16'hfffe : (&rr_xfer_base_low);
  wire [7:0] abs_rr_base = data_long ? (imm_long ? jp_upper : 8'h00) : mbase;
  // +1 crosses at FFFF only; +2 crosses at FFFE and FFFF.
  // Precompute the bank update in parallel with the low-address adder.
  wire abs_rr_wrap = (&tmp_reg[15:1]) &&
                     (abs_rr_loop || (abs_rr_second && tmp_reg[0]));
  wire [7:0] rr_xfer_bank_base = ind_rr_opcode ? mem_addr_bank : abs_rr_base;
  wire rr_xfer_bank_step = ind_rr_opcode ? ind_rr_cross : (data_long && abs_rr_wrap);
  wire [7:0] rr_xfer_inc_bank = rr_xfer_bank_base + 8'd1;
  wire [7:0] rr_xfer_bank = rr_xfer_bank_step ? rr_xfer_inc_bank : rr_xfer_bank_base;
  // Stack address bank selection at transaction launch. The existing
  // address ALU generates SP, SP-1 or SP+1 for the first two byte cycles.
  // EX leaves SP unchanged; its added read/write use SP+2.
  wire stack_push_addr = stack_push &&
                         (state_reg == `sADR2 || state_reg == `sWR1B ||
                          (ctrl_call && jp_third && state_reg == `sOF2B &&
                           addsel_reg[`AD_ALU]));
  wire stack_pop_base = stack_pop && state_reg == `sADR2;
  wire stack_ex_base = stack_ex &&
                       (state_reg == `sADR2 ||
                        (state_reg == `sRD2B && !stack_loop));
  wire stack_plus1_addr = ((stack_pop || stack_ex) && state_reg == `sRD1B) ||
                          (stack_ex && state_reg == `sWR1B) ||
                          (stack_pop && stack_loop);
  wire stack_plus2_addr = stack_ex && stack_loop;
  // N5: both third-byte launch paths use a single +2 low-word adder.
  // Preserve abs_rr_loop priority, even if both selects are asserted.
  // Bank selection/boundary detection remains parallel and unchanged.
  wire [15:0] addr_plus2_base = abs_rr_loop ? rr_xfer_base_low : spl_reg[15:0];
  wire [15:0] addr_plus2 = addr_plus2_base + 16'd2;
  wire stack_addr24 = stack_push_addr || stack_pop_base || stack_ex_base ||
                      stack_plus1_addr || stack_plus2_addr;
  wire [7:0] stack_addr_bank =
      (stack_push_addr && spl_low_wrap_dec) ? spl_dec_bank :
      ((stack_plus1_addr && spl_low_wrap_inc) ||
       (stack_plus2_addr && (&spl_reg[15:1]))) ? spl_inc_bank :
      spl_reg[23:16];
  // The block address ALU already selects old HL/DE with PASS or
  // next HL/DE with ADD. Use its registered B selector and the same
  // upper data candidate; do not apply the block bank to PC fetches.
  wire block_addr24 = block24 && addsel_reg[`AD_ALU] &&
                      (alub_reg[`AB_HL] || alub_reg[`AB_DE]);
  // v050e12a: priority only on the one-bit controls, not on each
  // of the eight data bits. A lower-priority request is masked even
  // if an earlier request is also true. Group repeated source bytes.
  wire [14:0] bank_req = {
      block_pc_target, block_addr24, ind_rr_first, ind_rr_second,
      (abs_rr_first || abs_rr_second), stack_addr24, ctrl_target,
      (ctrl_indirect && state_reg == `sPCO), (adl_mode && addsel_reg[`AD_PC]),
      abs_mem_addr, indirect_hl, indirect_bc, indirect_de, indexed24, rmw_bank24};
  wire [14:0] bank_take;
  assign bank_take[14] = bank_req[14];
  genvar bank_i;
  generate
    for (bank_i=0; bank_i<14; bank_i=bank_i+1) begin : gen_bank_take
      assign bank_take[bank_i] = bank_req[bank_i] && !(|bank_req[14:bank_i+1]);
    end
  endgenerate
  wire [7:0] addr_upper =
      ({8{bank_take[14]}} & block_pc_bank) |
      ({8{bank_take[13]}} & block_step_bank) |
      ({8{(bank_take[12] && ind_rr_index) || bank_take[1]}} & index_addr_upper) |
      ({8{(bank_take[12] && !ind_rr_index) || bank_take[4]}} & hl_long[23:16]) |
      ({8{bank_take[11] || bank_take[10]}} & rr_xfer_bank) |
      ({8{bank_take[9]}} & stack_addr_bank) |
      ({8{bank_take[8]}} & ctrl_target_bank) |
      ({8{bank_take[7]}} & ctrl_indirect_bank) |
      ({8{bank_take[6]}} & pc_reg[23:16]) |
      ({8{bank_take[5]}} & jp_upper) |
      ({8{bank_take[3]}} & bc_long[23:16]) |
      ({8{bank_take[2]}} & de_long[23:16]) |
      ({8{bank_take[0]}} & mem_addr_bank) |
      ({8{!(|bank_req)}} & mbase);
  assign addr_reg_in = abs_rr_loop ? {rr_xfer_bank, addr_plus2} :
                       stack_plus2_addr ? {stack_addr_bank, addr_plus2} :
                       (stack_pop && stack_loop) ? {stack_addr_bank, adda_out} :
                       {addr_upper, (addr_alu8 | addr_alu | addr_hl | addr_pc | addr_sp)};

  endmodule












/*******************************************************************************************/
/**                                                                                       **/
/** COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED          **/
/**                                                                                       **/
/** alu logic module                                                  Rev 0.0  07/17/2011 **/
/**                                                                                       **/
/*******************************************************************************************/
module alu_log  (logic_c, logic_hc, logic_out, alua_in, alub_in, aluop_reg, carry_bit);

  input         carry_bit;     /* cpu carry flag                                           */
  input  [15:0] alua_in;       /* alu a input                                              */
  input  [15:0] alub_in;       /* alu b input                                              */
  input  [`AOP_IDX:0] aluop_reg;   /* alu operation control                                */
  output        logic_c;       /* alu logic carry result                                   */
  output        logic_hc;      /* alu logic half-carry result                              */
  output [15:0] logic_out;     /* alu logic result                                         */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  reg         logic_c;                                     /* logic carry output           */
  reg         logic_hc;                                    /* logic half-carry output      */
  reg  [15:0] logic_out;                                   /* logic output                 */

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu logic function                                                                    */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (aluop_reg or carry_bit) begin
    casex (aluop_reg)
      `AOP_CCF:   logic_c = !carry_bit;
      `AOP_SCF:   logic_c = 1'b1;
      default:    logic_c = 1'b0;
      endcase
    end

  always @ (aluop_reg or carry_bit) begin
    casex (aluop_reg)
      `AOP_BAND:  logic_hc = 1'b1;
      `AOP_CCF:   logic_hc = carry_bit;
      default:    logic_hc = 1'b0;
      endcase
    end

  always @ (aluop_reg or alua_in or alub_in) begin
    casex (aluop_reg)
      `AOP_BAND:  logic_out = {8'h00, alua_in[7:0] & alub_in[7:0]};
      `AOP_BOR:   logic_out = {8'h00, alua_in[7:0] | alub_in[7:0]};
      `AOP_BXOR:  logic_out = {8'h00, alua_in[7:0] ^ alub_in[7:0]};
      `AOP_RLD1:  logic_out = {8'h00, alub_in[3:0],  alua_in[3:0]};
      `AOP_RLD2:  logic_out = {8'h00, alua_in[7:4],  alub_in[7:4]};
      `AOP_RRD1:  logic_out = {8'h00, alua_in[3:0],  alub_in[7:4]};
      `AOP_RRD2:  logic_out = {8'h00, alua_in[7:4],  alub_in[3:0]};
      `AOP_APAS:  logic_out = alua_in;
      `AOP_PASS:  logic_out = alub_in;
      default:    logic_out = 16'h0000;
      endcase
    end

  endmodule






/*******************************************************************************************/
/**                                                                                       **/
/** COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED          **/
/**                                                                                       **/
/** alu math module                                                   Rev 0.0  07/29/2011 **/
/**                                                                                       **/
/*******************************************************************************************/
module alu_math (carry16, carry24, adder_c, adder_hc, adder_out, adder_ov, alua_in, alub_in, aluop_reg,
                 carry_bit, carry_daa, daa_op, word_op);

  input         carry_bit, carry_daa, daa_op, word_op;
  input  [23:0] alua_in, alub_in;
  input  [`AOP_IDX:0] aluop_reg;
  output        carry16, carry24, adder_c, adder_hc, adder_ov;
  output [23:0] adder_out;

  // N2: one inferred native carry chain, as in N0 ALU-B.
  // B is complemented for subtraction; invert carry-in and carry-out
  // to preserve Z80's borrow convention (including SBC).
  wire sub = (aluop_reg == `AOP_SUB) || (aluop_reg == `AOP_BSUB) ||
             (aluop_reg == `AOP_SBC) || (aluop_reg == `AOP_BSBC);
  wire use_c = (aluop_reg == `AOP_ADC) || (aluop_reg == `AOP_BADC) ||
               (aluop_reg == `AOP_SBC) || (aluop_reg == `AOP_BSBC);
  wire cin = (use_c && carry_bit) ^ sub;
  wire [23:0] b_ext = (aluop_reg == `AOP_ADS) ?
                    {{16{alub_in[7]}}, alub_in[7:0]} : alub_in;
  wire [23:0] bx = b_ext ^ {24{sub}};
  // The low dummy bit injects cin using ONE '+' rather than cascading
  // separate 24-bit additions. sum[25] is the final carry.
  wire [25:0] sum_ext = {1'b0, alua_in, 1'b1} + {1'b0, bx, cin};
  assign adder_out = sum_ext[24:1];

  // Carry into bit k = result[k] XOR A[k] XOR B_effective[k].
  // These are logic taps on sum bits, not external chain-break ports.
  // Preserve low word/byte and nibble flag semantics of N1.
  wire c4  = adder_out[4]  ^ alua_in[4]  ^ bx[4]  ^ sub;
  wire c8  = adder_out[8]  ^ alua_in[8]  ^ bx[8]  ^ sub;
  wire c12 = adder_out[12] ^ alua_in[12] ^ bx[12] ^ sub;
  assign carry16 = adder_out[16] ^ alua_in[16] ^ bx[16] ^ sub;
  assign carry24 = sum_ext[25] ^ sub;
  assign adder_c = word_op ? carry16 : daa_op ? carry_daa : c8;
  assign adder_hc = word_op ? c12 : c4;

  // Same opcode-dependent overflow behaviour and original operand signs
  // as the old ALUMATH. Native 24-bit S/Z/PV/C are selected in datapath.
  reg adder_ov;
  always @* begin
    case (aluop_reg)
      `AOP_ADC, `AOP_ADD:
          adder_ov = !(alua_in[15] ^ alub_in[15]) && (alua_in[15] ^ adder_out[15]);
      `AOP_BADC, `AOP_BADD, `AOP_BDEC:
          adder_ov = !(alua_in[7] ^ alub_in[7]) && (alua_in[7] ^ adder_out[7]);
      `AOP_SBC, `AOP_SUB:
          adder_ov = (alua_in[15] ^ alub_in[15]) && (alua_in[15] ^ adder_out[15]);
      `AOP_BSBC, `AOP_BSUB:
          adder_ov = (alua_in[7] ^ alub_in[7]) && (alua_in[7] ^ adder_out[7]);
      default: adder_ov = 1'b0;
    endcase
  end

  endmodule







/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** alu shifter module                                                Rev 0.0  06/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module alu_shft (shft_c, shft_out, alub_in, aluop_reg, carry_bit);

  input         carry_bit;     /* carry flag input                                         */
  input   [7:0] alub_in;       /* alu b input                                              */
  input  [`AOP_IDX:0] aluop_reg;   /* alu operation control subset                         */
  output        shft_c;        /* alu shifter carry output                                 */
  output  [7:0] shft_out;      /* alu shifter output                                       */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  reg         shft_c;                                      /* shifter carry output         */
  reg   [7:0] shft_out;                                    /* shifter output               */

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu shifter function                                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (aluop_reg or alub_in) begin
    casex (aluop_reg) //synopsys parallel_case
      `AOP_RL,
      `AOP_RLA:   shft_c = alub_in[7];
      `AOP_RLC,
      `AOP_RLCA:  shft_c = alub_in[7];
      `AOP_RR,
      `AOP_RRA:   shft_c = alub_in[0];
      `AOP_RRC,
      `AOP_RRCA:  shft_c = alub_in[0];
      `AOP_SLL,
      `AOP_SLA:   shft_c = alub_in[7];
      `AOP_SRA:   shft_c = alub_in[0];
      `AOP_SRL:   shft_c = alub_in[0];
      default:    shft_c = 1'b0;
      endcase
    end

  always @ (aluop_reg or alub_in or carry_bit) begin
    casex (aluop_reg) //synopsys parallel_case
      `AOP_RL,
      `AOP_RLA:   shft_out = {alub_in[6:0], carry_bit};
      `AOP_RLC,
      `AOP_RLCA:  shft_out = {alub_in[6:0], alub_in[7]};
      `AOP_RR,
      `AOP_RRA:   shft_out = {carry_bit, alub_in[7:1]};
      `AOP_RRC,
      `AOP_RRCA:  shft_out = {alub_in[0], alub_in[7:1]};
      `AOP_SLA:   shft_out = {alub_in[6:0], 1'b0};
      `AOP_SLL:   shft_out = {alub_in[6:0], 1'b1};
      `AOP_SRA:   shft_out = {alub_in[7], alub_in[7:1]};
      `AOP_SRL:   shft_out = {1'b0, alub_in[7:1]};
      default:    shft_out = 8'h00;
      endcase
    end

  endmodule






/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** alu a input multiplexer module                                    Rev 0.0  06/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module aluamux (adda_in, alua_in, alua_reg, aa_reg_out, bit_mask, daa_out, hl_reg_out,
                ii_reg, int_addr, ix_reg, iy_reg, pc_reg, rr_reg, rst_addr, tmp_reg);

  input   [7:0] aa_reg_out;    /* a register output                                        */
  input   [7:0] bit_mask;      /* bit mask for bit operations                              */
  input   [7:0] daa_out;       /* daa constant                                             */
  input   [7:0] ii_reg;        /* i register output                                        */
  input   [7:0] rr_reg;        /* r register output                                        */
  input   [7:0] rst_addr;      /* restart address                                          */
  input  [23:0] hl_reg_out;    /* hl register output                                       */
  input  [15:0] int_addr;      /* interrupt address                                        */
  input  [23:0] ix_reg;        /* ix register output                                       */
  input  [23:0] iy_reg;        /* iy register output                                       */
  input  [15:0] pc_reg;        /* pc register output                                       */
  input  [15:0] tmp_reg;       /* tmp register output                                      */
  input  [`ALUA_IDX:0] alua_reg;   /* pipelined alu input a mux control                    */
  output [15:0] adda_in;       /* address alu a input bus                                  */
  output [23:0] alua_in;       /* alu a input bus                                          */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  reg  [23:0] alua_in;
  reg  [23:0] alua_in_0,  alua_in_1,  alua_in_2,  alua_in_3,  alua_in_4,  alua_in_5;
  reg  [23:0] alua_in_6,  alua_in_7,  alua_in_8,  alua_in_9,  alua_in_10, alua_in_11;
  reg  [23:0] alua_in_12, alua_in_13, alua_in_14;

  wire [15:0] adda_in;
  wire [15:0] adda_in_0,  adda_in_1,  adda_in_2,  adda_in_4,  adda_in_5,  adda_in_12;
  wire [15:0] adda_in_14;

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu input a select                                                                    */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (alua_reg or aa_reg_out or bit_mask or daa_out or ii_reg or int_addr or
            hl_reg_out or ix_reg or iy_reg or pc_reg or rr_reg or rst_addr) begin
    alua_in_0  = 24'h0;
    alua_in_1  = 24'h0;
    alua_in_2  = 24'h0;
    alua_in_3  = 24'h0;
    alua_in_4  = 24'h0;
    alua_in_5  = 24'h0;
    alua_in_6  = 24'h0;
    alua_in_7  = 24'h0;
    alua_in_8  = 24'h0;
    alua_in_9  = 24'h0;
    alua_in_10 = 24'h0;
    alua_in_11 = 24'h0;
    alua_in_12 = 24'h0;
    alua_in_13 = 24'h0;
    alua_in_14 = 24'h0;
    if (alua_reg[`AA_ONE]) alua_in_0  = 24'h000001;
    if (alua_reg[`AA_M1])  alua_in_1  = 24'hffffff;
    if (alua_reg[`AA_M2])  alua_in_2  = 24'h00fffe;
    if (alua_reg[`AA_HL])  alua_in_3  = hl_reg_out;
    if (alua_reg[`AA_IX])  alua_in_4  = ix_reg;
    if (alua_reg[`AA_IY])  alua_in_5  = iy_reg;
    if (alua_reg[`AA_PC])  alua_in_6  = {8'h00, pc_reg};
    if (alua_reg[`AA_AA])  alua_in_7  = {16'h0000, aa_reg_out};
    if (alua_reg[`AA_BIT]) alua_in_8  = {16'h0000, bit_mask};
    if (alua_reg[`AA_DAA]) alua_in_9  = {16'h0000, daa_out};
    if (alua_reg[`AA_II])  alua_in_10 = {16'h0000, ii_reg};
    if (alua_reg[`AA_RR])  alua_in_11 = {16'h0000, rr_reg};
    if (alua_reg[`AA_INT]) alua_in_12 = {8'h00, int_addr};
    if (alua_reg[`AA_TMP]) alua_in_13 = {8'h00, tmp_reg};
    if (alua_reg[`AA_RST]) alua_in_14 = {16'h0000, rst_addr};
    end

  always @ (alua_in_0  or alua_in_1  or alua_in_2  or alua_in_3  or alua_in_4  or
            alua_in_5  or alua_in_6  or alua_in_7  or alua_in_8  or alua_in_9  or
            alua_in_10 or alua_in_11 or alua_in_12 or alua_in_13 or alua_in_14) begin
    alua_in = alua_in_0  | alua_in_1  | alua_in_2  | alua_in_3  | alua_in_4  |
              alua_in_5  | alua_in_6  | alua_in_7  | alua_in_8  | alua_in_9  |
              alua_in_10 | alua_in_11 | alua_in_12 | alua_in_13 | alua_in_14;
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* address alu input a select                                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  assign adda_in_0  = (alua_reg[`AA_ONE]) ? 16'h0001           : 16'h0000;
  assign adda_in_1  = (alua_reg[`AA_M1])  ? 16'hffff           : 16'h0000;
  assign adda_in_2  = (alua_reg[`AA_M2])  ? 16'hfffe           : 16'h0000;
  assign adda_in_4  = (alua_reg[`AA_IX])  ? ix_reg[15:0]       : 16'h0000;
  assign adda_in_5  = (alua_reg[`AA_IY])  ? iy_reg[15:0]       : 16'h0000;
  assign adda_in_12 = (alua_reg[`AA_INT]) ? int_addr           : 16'h0000;
  assign adda_in_14 = (alua_reg[`AA_RST]) ? {8'h00,  rst_addr} : 16'h0000;

  assign adda_in = adda_in_0  | adda_in_1  | adda_in_2  | adda_in_4  | adda_in_5 |
                   adda_in_12 | adda_in_14;

  endmodule








/*******************************************************************************************/
/**                                                                                       **/
/** COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED          **/
/**                                                                                       **/
/** alu b input multiplexer module                                    Rev 0.0  07/24/2011 **/
/**                                                                                       **/
/*******************************************************************************************/
module alubmux (addb_in, alub_in, alub_reg, af_reg_out, bc_reg_out, de_reg_out, din0_reg,
                din1_reg, hl_reg_out, ix_reg, iy_reg, pc_reg, sp_reg, tmp_reg);

  input   [7:0] din0_reg;      /* data input 0 register                                    */
  input   [7:0] din1_reg;      /* data input 1 register                                    */
  input  [15:0] af_reg_out;    /* af register output                                       */
  input  [23:0] bc_reg_out;    /* bc register output                                       */
  input  [23:0] de_reg_out;    /* de register output                                       */
  input  [23:0] hl_reg_out;    /* hl register output                                       */
  input  [23:0] ix_reg;        /* ix register output                                       */
  input  [23:0] iy_reg;        /* iy register output                                       */
  input  [15:0] pc_reg;        /* pc register output                                       */
  input  [23:0] sp_reg;        /* sp register output                                       */
  input  [15:0] tmp_reg;       /* temporary register output                                */
  input  [`ALUB_IDX:0] alub_reg;   /* pipelined alu input b mux control                    */
  output [15:0] addb_in;       /* address alu b input bus                                  */
  output [23:0] alub_in;       /* alu b input bus                                          */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire [23:0] alub_in;
  reg  [23:0] alub_mux;
  reg  [23:0] alub_mux_1, alub_mux_2, alub_mux_3, alub_mux_4, alub_mux_5;
  reg  [23:0] alub_mux_6, alub_mux_7, alub_mux_8, alub_mux_9, alub_mux_10, alub_mux_11;

  wire [15:0] addb_in;
  wire [15:0] addb_mux_2, addb_mux_3, addb_mux_4, addb_mux_5, addb_mux_6, addb_mux_7;
  wire [15:0] addb_mux_8, addb_mux_9, addb_mux_10, addb_mux_12;

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu input b select                                                                    */
  /*                                                                                       */
  /*****************************************************************************************/
   always @ (alub_reg or af_reg_out or bc_reg_out or de_reg_out or hl_reg_out or ix_reg or
             iy_reg or sp_reg or din1_reg or din0_reg or tmp_reg or pc_reg) begin
    alub_mux_1  = 24'h0;
    alub_mux_2  = 24'h0;
    alub_mux_3  = 24'h0;
    alub_mux_4  = 24'h0;
    alub_mux_5  = 24'h0;
    alub_mux_6  = 24'h0;
    alub_mux_7  = 24'h0;
    alub_mux_8  = 24'h0;
    alub_mux_9  = 24'h0;
    alub_mux_10 = 24'h0;
    alub_mux_11 = 24'h0;
    if (alub_reg[`AB_AF])  alub_mux_1  = {8'h00, af_reg_out};
    if (alub_reg[`AB_BC])  alub_mux_2  = bc_reg_out;
    if (alub_reg[`AB_DE])  alub_mux_3  = de_reg_out;
    if (alub_reg[`AB_HL])  alub_mux_4  = hl_reg_out;
    if (alub_reg[`AB_IX])  alub_mux_5  = ix_reg;
    if (alub_reg[`AB_IY])  alub_mux_6  = iy_reg;
    if (alub_reg[`AB_SP])  alub_mux_7  = sp_reg;
    if (alub_reg[`AB_DIN]) alub_mux_8  = {8'h00, din1_reg, din0_reg};
    if (alub_reg[`AB_IO])  alub_mux_9  = {8'h00, af_reg_out[15:8], din0_reg};
    if (alub_reg[`AB_TMP]) alub_mux_10 =  {8'h00, tmp_reg};
    if (alub_reg[`AB_PC])  alub_mux_11 = {8'h00, pc_reg};
    end

  always @ (alub_mux_1 or alub_mux_2 or alub_mux_3 or alub_mux_4 or alub_mux_5 or
            alub_mux_6 or alub_mux_7 or alub_mux_8 or alub_mux_9 or alub_mux_10 or
            alub_mux_11) begin
    alub_mux = alub_mux_1 | alub_mux_2 | alub_mux_3 | alub_mux_4 | alub_mux_5 |
               alub_mux_6 | alub_mux_7 | alub_mux_8 | alub_mux_9 | alub_mux_10 | alub_mux_11;
    end

  // AB_SHR only modifies the low word, as in the legacy byte path.
  // Preserve the old independent upper-lane value even when AB_SHR is set.
  assign alub_in = {alub_mux[23:16],
                    alub_reg[`AB_SHR] ? {alub_mux[15:8], alub_mux[15:8]} : alub_mux[15:0]};

  /*****************************************************************************************/
  /*                                                                                       */
  /* address alu input b select                                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  assign addb_mux_2  = (alub_reg[`AB_BC])  ? bc_reg_out[15:0]                   : 16'h0;
  assign addb_mux_3  = (alub_reg[`AB_DE])  ? de_reg_out[15:0]                   : 16'h0;
  assign addb_mux_4  = (alub_reg[`AB_HL])  ? hl_reg_out[15:0]                   : 16'h0;
  assign addb_mux_5  = (alub_reg[`AB_IX])  ? ix_reg[15:0]                       : 16'h0;
  assign addb_mux_6  = (alub_reg[`AB_IY])  ? iy_reg[15:0]                       : 16'h0;
  assign addb_mux_7  = (alub_reg[`AB_SP])  ? sp_reg[15:0]                       : 16'h0;
  assign addb_mux_8  = (alub_reg[`AB_DIN]) ? {din1_reg, din0_reg}         : 16'h0;
  assign addb_mux_9  = (alub_reg[`AB_IO])  ? {af_reg_out[15:8], din0_reg} : 16'h0;
  assign addb_mux_10 = (alub_reg[`AB_TMP]) ? tmp_reg                      : 16'h0;
  assign addb_mux_12 = (alub_reg[`AB_ADR]) ? pc_reg                       : 16'h0;

  assign addb_in =  addb_mux_2 | addb_mux_3 | addb_mux_4 | addb_mux_5  | addb_mux_6 |
                    addb_mux_7  | addb_mux_8 |addb_mux_9 | addb_mux_10 | addb_mux_12;

  endmodule






/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** alu function unit combiner module                                 Rev 0.0  06/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module aluout (cry_nxt, data_bus, hcar_nxt, one_nxt, par_nxt, sign_nxt, zero_nxt, adder_c,
               adder_hc, adder_out, hi_byte, logic_c, logic_hc, logic_out, shft_c, shft_out,
               mult_out,
               unit_sel, word_op, upper_src_arith, upper_src_lea, upper_src_ex, upper_src_mem,
               lea_upper, ex_upper, mem_upper);

  input         upper_src_arith, upper_src_lea, upper_src_ex, upper_src_mem;
  input   [7:0] lea_upper, ex_upper, mem_upper;

  input         adder_c;       /* math carry result                                        */
  input         adder_hc;      /* math half-carry result                                   */
  input         hi_byte;       /* shift left byte control                                  */
  input         logic_c;       /* logic carry result                                       */
  input         logic_hc;      /* logic half-carry result                                  */
  input         shft_c;        /* shift carry result                                       */
  input         word_op;       /* word operation                                           */
  input   [1:0] unit_sel;      /* alu function unit select                                 */
  input   [7:0] shft_out;      /* shift unit result                                        */
  input  [23:0] adder_out;     /* native math unit result                                  */
  input  [15:0] logic_out;     /* logic unit result                                        */
  input  [15:0] mult_out;      /* multiplier unit result                                   */
  output        cry_nxt;       /* carry flag next                                          */
  output        hcar_nxt;      /* half-carry flag next                                     */
  output        one_nxt;       /* one flag next                                            */
  output        par_nxt;       /* parity flag next                                         */
  output        sign_nxt;      /* sign flag next                                           */
  output        zero_nxt;      /* zero flag next                                           */
  output [23:0] data_bus;      /* native datapath data bus                                 */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire        one_nxt, par_nxt, sign_nxt, zero_nxt;
  wire [23:0] data_bus;

  reg         cry_nxt, hcar_nxt;
  reg  [15:0] alu_result;

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu function unit combination                                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (unit_sel or adder_out or logic_out or shft_out or mult_out) begin
    casex (unit_sel)
      2'b01:   alu_result = adder_out[15:0];
      2'b10:   alu_result = {8'h00, shft_out};
      2'b11:   alu_result = mult_out;
      default: alu_result = logic_out;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu flag outputs                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (unit_sel or adder_c or logic_c or shft_c) begin
    casex (unit_sel)
      2'b01:   cry_nxt = adder_c;
      2'b1x:   cry_nxt = shft_c;
      default: cry_nxt = logic_c;
      endcase
    end

  always @ (unit_sel or adder_hc or logic_hc) begin
    casex (unit_sel)
      2'b01:   hcar_nxt = adder_hc;
      2'b1x:   hcar_nxt = 1'b0;
      default: hcar_nxt = logic_hc;
      endcase
    end

  assign one_nxt  = ~|alu_result[7:1] && alu_result[0];
  assign par_nxt  = ~^alu_result[7:0];
  assign sign_nxt = (word_op) ?   alu_result[15]   :   alu_result[7];
  assign zero_nxt = (word_op) ? ~|alu_result[15:0] : ~|alu_result[7:0];

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu output left shift                                                                 */
  /*                                                                                       */
  /*****************************************************************************************/
  assign data_bus[15:0] = (hi_byte) ? {alu_result[7:0], alu_result[7:0]} : alu_result[15:0];

  // N3c: upper byte is independent of unit_sel and hi_byte. Preserve
  // the N3b raw arithmetic and third-byte LEA/EX/memory source equations.
  // Do not substitute alu_result[23:16] or widen the byte-logic unit:
  // the low-word ALU function can differ during an upper-byte transfer.
  assign data_bus[23:16] =
      ({8{upper_src_arith}} & adder_out[23:16]) |
      ({8{upper_src_lea}} & lea_upper) |
      ({8{upper_src_ex}} & ex_upper) |
      ({8{upper_src_mem}} & mem_upper);

  endmodule







/*******************************************************************************************/
/**                                                                                       **/
/** COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED          **/
/**                                                                                       **/
/** external interface module                                         Rev 0.0  07/21/2011 **/
/**                                                                                       **/
/*******************************************************************************************/
module extint (cpu_ce, data_in, dma_ack, ftch_tran, halt_tran, iack_tran, io_addr_out, io_data_out,
               io_read, io_strobe, io_tran, ivec_rd, mem_addr_out, mem_data_out, mem_rd,
               mem_tran, mem_wr, reti_tran, t1, addr_reg_in, clkc, dmar_reg,
               dout_io_reg, dout_mem_reg, halt_nxt, if_frst, inta_frst, io_data_in,
               ivec_data_in, ld_dmaa, ld_wait, mem_data_in, output_inh, rd_frst, rd_nxt,
               resetb, reti_nxt, tran_sel, wr_frst);

  input cpu_ce;
  input         clkc;          /* main cpu clock                                           */
  input         dmar_reg;      /* latched dma request                                      */
  input         halt_nxt;      /* halt cycle identifier                                    */
  input         if_frst;       /* first part of fetch cycle identifier                     */
  input         inta_frst;     /* first part of intack cycle identifier                    */
  input         ld_dmaa;       /* load dma request                                         */
  input         ld_wait;       /* load wait request                                        */
  input         output_inh;    /* disable cpu outputs                                      */
  input         rd_frst;       /* first part of read cycle identifier                      */
  input         rd_nxt;        /* read cycle identifier                                    */
  input         resetb;        /* internal reset                                           */
  input         reti_nxt;      /* reti cycle identifier                                    */
  input         wr_frst;       /* first part of write cycle identifier                     */
  input   [7:0] dout_io_reg;   /* io data output                                           */
  input   [7:0] dout_mem_reg;  /* mem data output                                          */
  input   [7:0] io_data_in;    /* i/o input data bus                                       */
  input   [7:0] ivec_data_in;  /* interrupt vector bus                                     */
  input   [7:0] mem_data_in;   /* memory input bus                                         */
  input  [23:0] addr_reg_in;   /* processor logical address bus                            */
  input  [`TTYPE_IDX:0] tran_sel;    /* transaction type select                            */
  output        dma_ack;       /* dma acknowledge                                          */
  output        ftch_tran;     /* instruction fetch transaction                            */
  output        halt_tran;     /* halt transaction                                         */
  output        iack_tran;     /* interrupt acknowledge transaction                        */
  output        io_read;       /* i/o read enable                                          */
  output        io_strobe;     /* i/o data strobe                                          */
  output        io_tran;       /* i/o transaction                                          */
  output        ivec_rd;       /* interrupt vector enable                                  */
  output        mem_rd;        /* memory read enable                                       */
  output        mem_tran;      /* memory transaction                                       */
  output        mem_wr;        /* memory write enable                                      */
  output        reti_tran;     /* return from interrupt transaction                        */
  output        t1;            /* first clock of transaction                               */
  output  [7:0] data_in;       /* data input bus                                           */
  output  [7:0] io_data_out;   /* i/o output data bus                                      */
  output  [7:0] mem_data_out;  /* memory output data bus                                   */
  output [15:0] io_addr_out;   /* i/o address bus                                          */
  output [23:0] mem_addr_out;  /* memory address bus                                       */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire          ld_io_addr;                                /* update io address            */
  wire          ld_mem_addr;                               /* update memory address        */
  wire    [7:0] io_data_out;                               /* i/o output data bus          */
  wire    [7:0] mem_data_out;                              /* memory output data bus       */

  reg           dma_ack;                                   /* dma acknowledge              */
  reg           ftch_tran;                                 /* inst fetch transaction       */
  reg           halt_tran;                                 /* halt transaction             */
  reg           iack_tran;                                 /* int ack transaction          */
  reg           io_read;                                   /* i/o read enable              */
  reg           io_tran;                                   /* i/o transaction              */
  reg           io_strobe;                                 /* i/o data strobe              */
  reg           ivec_rd;                                   /* interrupt vector enable      */
  reg           mem_rd;                                    /* memory read enable           */
  reg           mem_tran;                                  /* memory transaction           */
  reg           mem_wr;                                    /* memory write enable          */
  reg           out_inh_reg;                               /* latched output inhibit       */
  reg           reti_tran;                                 /* reti transaction             */
  reg           t1;                                        /* first clock of transaction   */
  reg     [7:0] data_in;                                   /* data input bus               */
  reg    [15:0] io_addr_out;                               /* i/o address bus              */
  reg    [23:0] mem_addr_out;                              /* memory address bus           */

  /*****************************************************************************************/
  /*                                                                                       */
  /* misc signals & buses                                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  assign io_data_out  = (out_inh_reg) ? 8'h00 : dout_io_reg;
  assign mem_data_out = (out_inh_reg) ? 8'h00 : dout_mem_reg;
  assign ld_io_addr   = tran_sel[`TT_IO] || output_inh;
  assign ld_mem_addr  = tran_sel[`TT_IAK] || tran_sel[`TT_IDL] || tran_sel[`TT_IF] ||
                        tran_sel[`TT_MEM] || tran_sel[`TT_STK];

  always @ (iack_tran or io_tran or io_data_in or ivec_data_in or mem_data_in) begin
    case ({iack_tran, io_tran})
      2'b01:    data_in = io_data_in;
      2'b10:    data_in = ivec_data_in;
      default:  data_in = mem_data_in;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* timing generation                                                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      dma_ack      <= 1'b0;
      ftch_tran    <= 1'b0;
      halt_tran    <= 1'b0;
      iack_tran    <= 1'b0;
      io_addr_out  <= 16'h0000;
      io_read      <= 1'b0;
      io_tran      <= 1'b0;
      mem_addr_out <= 24'h000000;
      mem_tran     <= 1'b0;
      out_inh_reg  <= 1'b0;
      reti_tran    <= 1'b0;
      end
    else if (cpu_ce) if (|tran_sel) begin
      dma_ack      <= ld_dmaa && dmar_reg;
      ftch_tran    <= tran_sel[`TT_IF];
      halt_tran    <= halt_nxt;
      iack_tran    <= tran_sel[`TT_IAK];
      if (ld_io_addr) io_addr_out <= (output_inh) ? 16'h0000 : addr_reg_in[15:0];
      io_read      <= tran_sel[`TT_IO] && rd_nxt;
      io_tran      <= tran_sel[`TT_IO];
      if (ld_mem_addr) mem_addr_out <= (output_inh) ? 24'h000000 : addr_reg_in;
      mem_tran     <= (tran_sel[`TT_IDL] || tran_sel[`TT_IF] || tran_sel[`TT_MEM] ||
                       tran_sel[`TT_STK]) && !output_inh;
      out_inh_reg  <= output_inh;
      reti_tran    <= reti_nxt;
      end
    end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      io_strobe    <= 1'b0;
      ivec_rd      <= 1'b0;
      mem_rd       <= 1'b0;
      mem_wr       <= 1'b0;
      t1           <= 1'b0;
      end
    else if (cpu_ce) begin
      io_strobe    <= io_tran && (rd_frst || wr_frst);
      ivec_rd      <= iack_tran && inta_frst;
      mem_rd       <= (if_frst || (mem_tran && rd_frst)) && ld_wait;
      mem_wr       <= mem_tran && wr_frst;
      t1           <= |tran_sel && !(halt_nxt || dmar_reg);
      end
    end

  endmodule











/*******************************************************************************************/
/**                                                                                       **/
/** COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED          **/
/**                                                                                       **/
/** state machine module                                              Rev 0.0  07/01/2011 **/
/**                                                                                       **/
/*******************************************************************************************/
module machine (cpu_ce, ld_ctrl, state_reg, wait_st, clkc, dmar_reg, intr_reg, ld_inta, ld_wait,
                resetb, state_nxt, wait_req);

  input cpu_ce;
  input         clkc;          /* main cpu clock                                           */
  input         dmar_reg;      /* latched dma request                                      */
  input         intr_reg;      /* latched interrupt request                                */
  input         ld_inta;       /* load interrupt request                                   */
  input         ld_wait;       /* load wait request                                        */
  input         resetb;        /* internal reset                                           */
  input         wait_req;      /* wait request                                             */
  input   [`STATE_IDX:0] state_nxt;   /* next processor state                              */
  output        ld_ctrl;       /* load control register                                    */
  output        wait_st;       /* wait state identifier                                    */
  output  [`STATE_IDX:0] state_reg;   /* current processor state                           */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire         ld_ctrl;                                    /* advance state                */

  reg          wait_st;                                    /* wait state - inhibit op      */
  reg  [`STATE_IDX:0] state_reg;                           /* current processor state      */

  /*****************************************************************************************/
  /*                                                                                       */
  /* processor state machine                                                               */
  /*                                                                                       */
  /*****************************************************************************************/
  assign ld_ctrl = !ld_wait || !wait_req;

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) wait_st   <= 1'b0;
    else if (cpu_ce)         wait_st   <= !ld_ctrl;
    end

  always @ (posedge clkc or negedge resetb) begin
    if      (!resetb) state_reg <= `sRST;
    else if (cpu_ce) if (ld_ctrl) state_reg <= (ld_inta && dmar_reg) ? `sDMA1 :
                                   (ld_inta && intr_reg) ? `sINTA : state_nxt;
    end

  endmodule






/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** processor top level                                               Rev 0.0  06/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module y80_top (madl_mode, prefix_valid, data_long, imm_long, adl_mode, mbase, cpu_ce, ftch_tran, dma_ack, halt_tran, iack_tran, io_addr_out, io_data_out, io_read, io_strobe,
                io_tran, ivec_rd, mem_addr_out, mem_data_out, mem_rd, mem_tran, mem_wr,
                reti_tran, t1, clearb, clkc, dma_req, int_req, io_data_in, ivec_data_in,
                mem_data_in, nmi_req, resetb, wait_req);

  output adl_mode;
  output madl_mode, prefix_valid, data_long, imm_long;
  output [7:0] mbase;
  output ftch_tran;
  input cpu_ce;
  input         clearb;        /* master (test) reset                                      */
  input         clkc;          /* main cpu clock                                           */
  input         dma_req;       /* dma request                                              */
  input         int_req;       /* interrupt request                                        */
  input         nmi_req;       /* nmi request                                              */
  input         resetb;        /* internal (user) reset                                    */
  input         wait_req;      /* wait request                                             */
  input   [7:0] io_data_in;    /* i/o input data bus                                       */
  input   [7:0] ivec_data_in;  /* interrupt vector bus                                     */
  input   [7:0] mem_data_in;   /* memory input bus                                         */
  output        dma_ack;       /* dma acknowledge                                          */
  output        halt_tran;     /* halt transaction                                         */
  output        iack_tran;     /* interrupt acknowledge transaction                        */
  output        io_read;       /* i/o read enable                                          */
  output        io_tran;       /* i/o transaction                                          */
  output        io_strobe;     /* i/o data strobe                                          */
  output        ivec_rd;       /* interrupt vector enable                                  */
  output        mem_rd;        /* memory read enable                                       */
  output        mem_tran;      /* memory transaction                                       */
  output        mem_wr;        /* memory write enable                                      */
  output        reti_tran;     /* return from interrupt transaction                        */
  output        t1;            /* first clock of transaction                               */
  output  [7:0] io_data_out;   /* i/o output data bus                                      */
  output  [7:0] mem_data_out;  /* memory output data bus                                   */
  output [15:0] io_addr_out;   /* i/o address bus                                          */
  output [23:0] mem_addr_out;  /* memory address bus                                       */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire          burst_done;                                /* burst/mlt done               */
  wire          cflg_en;                                   /* carry flag control           */
  wire          carry_bit;                                 /* carry flag                   */
  wire          dma_ack;                                   /* dma acknowledge              */
  wire          dmar_reg;                                  /* latched dma request          */
  wire          ex_af_pls;                                 /* exchange af,af'              */
  wire          ex_bank_pls;                               /* exchange register bank       */
  wire          ex_dehl_inst;                              /* exchange de,hl               */
  wire          ftch_tran;                                 /* inst fetch transaction       */
  wire          halt_nxt, halt_tran;                       /* halt transaction             */
  wire          iack_tran;                                 /* int ack transaction          */
  wire          if_frst;                                   /* first clock if ifetch        */
  wire          inta_frst;                                 /* first clock of intack        */
  wire          intr_reg;                                  /* latched interrupt request    */
  wire          io_read;                                   /* i/o read enable              */
  wire          io_tran;                                   /* i/o transaction              */
  wire          io_strobe;                                 /* i/o data strobe              */
  wire          ivec_rd;                                   /* interrupt vector enable      */
  wire          ld_ctrl;                                   /* load control register        */
  wire          ld_dmaa;                                   /* load dma request             */
  wire          ld_inst;                                   /* load instruction register    */
  wire          ld_inta;                                   /* sample latched int           */
  wire          ld_page;                                   /* load page register           */
  wire          ld_wait;                                   /* sample wait input            */
  wire          mem_rd;                                    /* memory read enable           */
  wire          mem_tran;                                  /* memory transaction           */
  wire          mem_wr;                                    /* memory write enable          */
  wire          output_inh;                                /* disable cpu outputs          */
  wire          par_bit;                                   /* parity flag                  */
  wire          rd_brst;                                   /* burst read                   */
  wire          rd_frst;                                   /* first clock of read          */
  wire          rd_nxt;                                    /* read trans next              */
  wire          reti_nxt, reti_tran;                       /* reti transaction             */
  wire          rreg_en;                                   /* update refresh register      */
  wire          sflg_en;                                   /* sign flag control            */
  wire          sign_bit;                                  /* sign flag                    */
  wire          tflg_reg;                                  /* temporary flag               */
  wire          t1;                                        /* first clock of transaction   */
  wire          vector_int;                                /* int vector enable            */
  wire          wait_st;                                   /* wait state identifier        */
  wire          wr_brst;                                   /* burst write                  */
  wire          wr_frst;                                   /* first clock of write         */
  wire          xhlt_reg;                                  /* halt exit                    */
  wire          zero_bit;                                  /* zero flag                    */
  wire          zflg_en;                                   /* zero flag control            */
  wire    [3:0] page_sel;                                  /* inst decode page control     */
  wire    [3:0] page_reg;                                  /* instruction decode "page"    */
  wire    [7:0] inst_reg;                                  /* instruction register         */
  wire   [15:0] opcode_pair;                               /* N4a raw opcode predecode     */
  wire    [3:0] opcode_prefix;                             /* N4b raw prefix type          */
  wire    [7:0] data_in;                                   /* read data bus                */
  wire    [7:0] dout_io_reg, dout_mem_reg;                 /* write data bus               */
  wire   [23:0] addr_reg_in;                               /* processor logical address    */
  wire    [7:0] io_data_out;                               /* i/o output data bus          */
  wire    [7:0] mem_data_out;                              /* memory output data bus       */
  wire   [15:0] io_addr_out;                               /* i/o address bus              */
  wire   [23:0] mem_addr_out;                              /* memory address bus           */
  wire  [`ADCTL_IDX:0] add_sel;                            /* address output mux control   */
  wire   [`ALUA_IDX:0] alua_sel;                           /* alu input a mux control      */
  wire   [`ALUB_IDX:0] alub_sel;                           /* alu input b mux control      */
  wire  [`ALUOP_IDX:0] aluop_sel;                          /* alu operation control        */
  wire     [`DI_IDX:0] di_ctl;                             /* data input control           */
  wire     [`DO_IDX:0] do_ctl;                             /* data output control          */
  wire   [`HFLG_IDX:0] hflg_ctl;                           /* half-carry flag control      */
  wire    [`IEF_IDX:0] ief_ctl;                            /* interrupt enable control     */
  wire    [`IMD_IDX:0] imd_ctl;                            /* interrupt mode control       */
  wire   [`NFLG_IDX:0] nflg_ctl;                           /* negate flag control          */
  wire  [`PCCTL_IDX:0] pc_sel;                             /* pc source control            */
  wire   [`PFLG_IDX:0] pflg_ctl;                           /* parity/overflow flag control */
  wire jp_third, prefix_pending;
  wire abs_rr_loop, abs_rr_opcode, stack_loop;
  wire rd_nxt_raw;
  assign rd_nxt = ((abs_rr_loop || stack_loop) && state_reg == `sRD2B) ? 1'b1 : rd_nxt_raw;
  // Shared, already predecoded instruction classes from DATAPATH.
  wire ctrl_call, ctrl_rst, imm3_kind, width_opcode;
  wire width_dec = state_reg == `sDEC1 && width_opcode;
  wire jp_extra = state_reg == `sOF2B && !jp_third && imm3_kind;
  wire [`STATE_IDX:0] state_nxt_raw;
  wire [`PCCTL_IDX:0] pc_sel_raw;
  wire [`TTYPE_IDX:0] tran_sel_raw;
  wire [`ADCTL_IDX:0] add_sel_raw;
  wire  [`STATE_IDX:0] state_nxt, state_reg;               /* machine state                */
  wire  [`TTYPE_IDX:0] tran_sel;                           /* transaction type             */
  assign state_nxt = jp_extra ? `sOF2A :
                     stack_loop ? ((state_reg == `sWR1B) ? `sWR1A :
                                   (state_reg == `sRD2B) ? `sRD2A : `sWR2A) :
                     abs_rr_loop ? ((state_reg == `sRD2B) ? `sRD2A : `sWR2A) :
                     state_nxt_raw;
  assign pc_sel = width_dec ? `PC_LD : (abs_rr_loop || stack_loop) ? `PC_NUL : pc_sel_raw;
  assign tran_sel = jp_extra ? `TRAN_IF : (abs_rr_loop || stack_loop) ? `TRAN_MEM : tran_sel_raw;
  // CALL's original OF2A prepares SP-1 for the first stack write.
  // For the second immediate byte, prepare PC instead; only the
  // repeated OF2A may prepare SP-1 (taken CALL) or PC (not taken).
  assign add_sel = (jp_extra || (ctrl_call && !jp_third &&
                                 state_reg == `sOF2A)) ? `ADD_PC : add_sel_raw;
  wire   [`TFLG_IDX:0] tflg_ctl;                           /* temp flag control            */
  wire   [`WREG_IDX:0] wr_addr, wr_addr_raw;
  wire   [`ALUB_IDX:0] alub_sel_raw;
  assign wr_addr = (jp_extra && ctrl_call) ? `WREG_NUL : wr_addr_raw;
  assign alub_sel = (stack_loop && state_reg == `sWR1B &&
                     (ctrl_call || ctrl_rst)) ? `ALUB_PCH : alub_sel_raw;

  /*****************************************************************************************/
  /*                                                                                       */
  /* interface module                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  extint   EXTINT   ( .data_in(data_in), .dma_ack(dma_ack), .ftch_tran(ftch_tran),
                      .halt_tran(halt_tran), .iack_tran(iack_tran),
                      .io_addr_out(io_addr_out), .io_data_out(io_data_out),
                      .io_read(io_read), .io_strobe(io_strobe), .io_tran(io_tran),
                      .ivec_rd(ivec_rd), .mem_addr_out(mem_addr_out),
                      .mem_data_out(mem_data_out), .mem_rd(mem_rd), .mem_tran(mem_tran),
                      .mem_wr(mem_wr), .reti_tran(reti_tran), .t1(t1),
                      .addr_reg_in(addr_reg_in), .clkc(clkc), .cpu_ce(cpu_ce), .dmar_reg(dmar_reg),
                      .dout_io_reg(dout_io_reg), .dout_mem_reg(dout_mem_reg),
                      .halt_nxt(halt_nxt), .if_frst(if_frst), .inta_frst(inta_frst),
                      .io_data_in(io_data_in), .ivec_data_in(ivec_data_in),
                      .ld_dmaa(ld_dmaa), .ld_wait(ld_wait), .mem_data_in(mem_data_in),
                      .output_inh(output_inh), .rd_frst(rd_frst), .rd_nxt(rd_nxt),
                      .resetb(resetb), .reti_nxt(reti_nxt), .tran_sel(tran_sel), 
                      .wr_frst(wr_frst) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* state machine module                                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  machine  MACHINE  ( .ld_ctrl(ld_ctrl), .state_reg(state_reg), .wait_st(wait_st),
                      .clkc(clkc), .cpu_ce(cpu_ce), .dmar_reg(dmar_reg), .intr_reg(intr_reg),
                      .ld_inta(ld_inta), .ld_wait(ld_wait), .resetb(resetb),
                      .state_nxt(state_nxt), .wait_req(wait_req) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* control module                                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  control CONTROL   ( .opcode_prefix(opcode_prefix), .opcode_pair(opcode_pair), .add_sel(add_sel_raw), .alua_sel(alua_sel), .alub_sel(alub_sel_raw),
                      .aluop_sel(aluop_sel), .cflg_en(cflg_en), .di_ctl(di_ctl),
                      .do_ctl(do_ctl), .ex_af_pls(ex_af_pls), .ex_bank_pls(ex_bank_pls),
                      .ex_dehl_inst(ex_dehl_inst), .halt_nxt(halt_nxt), .hflg_ctl(hflg_ctl),
                      .ief_ctl(ief_ctl), .if_frst(if_frst), .inta_frst(inta_frst),
                      .imd_ctl(imd_ctl), .ld_dmaa(ld_dmaa), .ld_inst(ld_inst),
                      .ld_inta(ld_inta), .ld_page(ld_page), .ld_wait(ld_wait),
                      .nflg_ctl(nflg_ctl), .output_inh(output_inh), .page_sel(page_sel),
                      .pc_sel(pc_sel_raw), .pflg_ctl(pflg_ctl), .rd_frst(rd_frst),
                      .rd_nxt(rd_nxt_raw), .reti_nxt(reti_nxt), .rreg_en(rreg_en), .sflg_en(sflg_en),
                      .state_nxt(state_nxt_raw), .tflg_ctl(tflg_ctl), .tran_sel(tran_sel_raw),
                      .wr_addr(wr_addr_raw), .wr_frst(wr_frst), .zflg_en(zflg_en),
                      .carry_bit(carry_bit), .dmar_reg(dmar_reg), .inst_reg(inst_reg),
                      .intr_reg(intr_reg), .page_reg(page_reg), .par_bit(par_bit),
                      .sign_bit(sign_bit), .state_reg(state_reg), .tflg_reg(tflg_reg),
                      .vector_int(vector_int), .xhlt_reg(xhlt_reg), .zero_bit(zero_bit),
                      .int_req(int_req) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* data path module                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  datapath DATAPATH ( .opcode_prefix(opcode_prefix), .opcode_pair(opcode_pair), .ctrl_call(ctrl_call), .ctrl_rst(ctrl_rst),
                      .imm3_kind(imm3_kind), .width_opcode(width_opcode),
                      .pc_sel_raw(pc_sel_raw), .width_dec(width_dec), .stack_loop(stack_loop), .mem_addr_bank(mem_addr_out[23:16]), .abs_rr_loop(abs_rr_loop), .abs_rr_opcode(abs_rr_opcode), .jp_third(jp_third), .prefix_pending(prefix_pending), .madl_mode(madl_mode), .prefix_valid(prefix_valid),
                      .data_long(data_long), .imm_long(imm_long), .adl_mode(adl_mode), .mbase(mbase), .state_reg(state_reg), .addr_reg_in(addr_reg_in), .carry_bit(carry_bit), .dmar_reg(dmar_reg),
                      .dout_io_reg(dout_io_reg), .dout_mem_reg(dout_mem_reg),
                      .inst_reg(inst_reg), .intr_reg(intr_reg), .page_reg(page_reg),
                      .par_bit(par_bit), .sign_bit(sign_bit), .tflg_reg(tflg_reg),
                      .vector_int(vector_int), .xhlt_reg(xhlt_reg), .zero_bit(zero_bit),
                      .add_sel(add_sel), .alua_sel(alua_sel), .alub_sel(alub_sel),
                      .aluop_sel(aluop_sel), .clearb(clearb), .clkc(clkc), .cpu_ce(cpu_ce), .cflg_en(cflg_en),
                      .data_in(data_in), .di_ctl(di_ctl), .dma_req(dma_req), .do_ctl(do_ctl),
                      .ex_af_pls(ex_af_pls), .ex_bank_pls(ex_bank_pls),
                      .ex_dehl_inst(ex_dehl_inst), .hflg_ctl(hflg_ctl), .ief_ctl(ief_ctl),
                      .imd_ctl(imd_ctl), .int_req(int_req), .ivec_rd(ivec_rd),
                      .ld_ctrl(ld_ctrl), .ld_inst(ld_inst), .ld_page(ld_page),
                      .nflg_ctl(nflg_ctl), .nmi_req(nmi_req), .page_sel(page_sel),
                      .pc_sel(pc_sel), .pflg_ctl(pflg_ctl), .resetb(resetb), .rreg_en(rreg_en),
                      .sflg_en(sflg_en), .tflg_ctl(tflg_ctl), .wait_st(wait_st),
                      .wr_addr(wr_addr), .zflg_en(zflg_en) );

  endmodule








