module cpu_top (RAM_rst,
    clk,
    halt,
    inp_loaded,
    inp_req,
    load_btn,
    reset,
    start,
    vss,
    vdd,
    enter_data,
    out_display,
    pc_disp,
    sw_addr);
 input RAM_rst;
 input clk;
 output halt;
 input inp_loaded;
 output inp_req;
 input load_btn;
 input reset;
 input start;
 input vss;
 input vdd;
 input [7:0] enter_data;
 output [7:0] out_display;
 output [3:0] pc_disp;
 input [3:0] sw_addr;

 wire \CPU.INP_inst.data_out[0] ;
 wire \CPU.INP_inst.data_out[1] ;
 wire \CPU.INP_inst.data_out[2] ;
 wire \CPU.INP_inst.data_out[3] ;
 wire \CPU.INP_inst.data_out[4] ;
 wire \CPU.INP_inst.data_out[5] ;
 wire \CPU.INP_inst.data_out[6] ;
 wire \CPU.INP_inst.data_out[7] ;
 wire \CPU.a_alu_in[0] ;
 wire \CPU.a_alu_in[1] ;
 wire \CPU.a_alu_in[2] ;
 wire \CPU.a_alu_in[3] ;
 wire \CPU.a_alu_in[4] ;
 wire \CPU.a_alu_in[5] ;
 wire \CPU.a_alu_in[6] ;
 wire \CPU.a_alu_in[7] ;
 wire \CPU.alu_inst.b[0] ;
 wire \CPU.alu_inst.b[1] ;
 wire \CPU.alu_inst.b[2] ;
 wire \CPU.alu_inst.b[3] ;
 wire \CPU.alu_inst.b[4] ;
 wire \CPU.alu_inst.b[5] ;
 wire \CPU.alu_inst.b[6] ;
 wire \CPU.alu_inst.b[7] ;
 wire \CPU.cout ;
 wire \CPU.cu_inst.halt ;
 wire \CPU.cu_inst.inp_wait ;
 wire \CPU.cu_inst.opcode[0] ;
 wire \CPU.cu_inst.opcode[1] ;
 wire \CPU.cu_inst.opcode[2] ;
 wire \CPU.cu_inst.opcode[3] ;
 wire \CPU.cu_inst.running ;
 wire \CPU.cu_inst.stage[0] ;
 wire \CPU.cu_inst.stage[1] ;
 wire \CPU.cu_inst.stage[2] ;
 wire \CPU.cu_inst.zero_flag ;
 wire \CPU.ir_bus_out[0] ;
 wire \CPU.ir_bus_out[1] ;
 wire \CPU.ir_bus_out[2] ;
 wire \CPU.ir_bus_out[3] ;
 wire \CPU.mar_addr[0] ;
 wire \CPU.mar_addr[1] ;
 wire \CPU.mar_addr[2] ;
 wire \CPU.mar_addr[3] ;
 wire \RAM_inst.memory[0][0] ;
 wire \RAM_inst.memory[0][1] ;
 wire \RAM_inst.memory[0][2] ;
 wire \RAM_inst.memory[0][3] ;
 wire \RAM_inst.memory[0][4] ;
 wire \RAM_inst.memory[0][5] ;
 wire \RAM_inst.memory[0][6] ;
 wire \RAM_inst.memory[0][7] ;
 wire \RAM_inst.memory[10][0] ;
 wire \RAM_inst.memory[10][1] ;
 wire \RAM_inst.memory[10][2] ;
 wire \RAM_inst.memory[10][3] ;
 wire \RAM_inst.memory[10][4] ;
 wire \RAM_inst.memory[10][5] ;
 wire \RAM_inst.memory[10][6] ;
 wire \RAM_inst.memory[10][7] ;
 wire \RAM_inst.memory[11][0] ;
 wire \RAM_inst.memory[11][1] ;
 wire \RAM_inst.memory[11][2] ;
 wire \RAM_inst.memory[11][3] ;
 wire \RAM_inst.memory[11][4] ;
 wire \RAM_inst.memory[11][5] ;
 wire \RAM_inst.memory[11][6] ;
 wire \RAM_inst.memory[11][7] ;
 wire \RAM_inst.memory[12][0] ;
 wire \RAM_inst.memory[12][1] ;
 wire \RAM_inst.memory[12][2] ;
 wire \RAM_inst.memory[12][3] ;
 wire \RAM_inst.memory[12][4] ;
 wire \RAM_inst.memory[12][5] ;
 wire \RAM_inst.memory[12][6] ;
 wire \RAM_inst.memory[12][7] ;
 wire \RAM_inst.memory[13][0] ;
 wire \RAM_inst.memory[13][1] ;
 wire \RAM_inst.memory[13][2] ;
 wire \RAM_inst.memory[13][3] ;
 wire \RAM_inst.memory[13][4] ;
 wire \RAM_inst.memory[13][5] ;
 wire \RAM_inst.memory[13][6] ;
 wire \RAM_inst.memory[13][7] ;
 wire \RAM_inst.memory[14][0] ;
 wire \RAM_inst.memory[14][1] ;
 wire \RAM_inst.memory[14][2] ;
 wire \RAM_inst.memory[14][3] ;
 wire \RAM_inst.memory[14][4] ;
 wire \RAM_inst.memory[14][5] ;
 wire \RAM_inst.memory[14][6] ;
 wire \RAM_inst.memory[14][7] ;
 wire \RAM_inst.memory[15][0] ;
 wire \RAM_inst.memory[15][1] ;
 wire \RAM_inst.memory[15][2] ;
 wire \RAM_inst.memory[15][3] ;
 wire \RAM_inst.memory[15][4] ;
 wire \RAM_inst.memory[15][5] ;
 wire \RAM_inst.memory[15][6] ;
 wire \RAM_inst.memory[15][7] ;
 wire \RAM_inst.memory[1][0] ;
 wire \RAM_inst.memory[1][1] ;
 wire \RAM_inst.memory[1][2] ;
 wire \RAM_inst.memory[1][3] ;
 wire \RAM_inst.memory[1][4] ;
 wire \RAM_inst.memory[1][5] ;
 wire \RAM_inst.memory[1][6] ;
 wire \RAM_inst.memory[1][7] ;
 wire \RAM_inst.memory[2][0] ;
 wire \RAM_inst.memory[2][1] ;
 wire \RAM_inst.memory[2][2] ;
 wire \RAM_inst.memory[2][3] ;
 wire \RAM_inst.memory[2][4] ;
 wire \RAM_inst.memory[2][5] ;
 wire \RAM_inst.memory[2][6] ;
 wire \RAM_inst.memory[2][7] ;
 wire \RAM_inst.memory[3][0] ;
 wire \RAM_inst.memory[3][1] ;
 wire \RAM_inst.memory[3][2] ;
 wire \RAM_inst.memory[3][3] ;
 wire \RAM_inst.memory[3][4] ;
 wire \RAM_inst.memory[3][5] ;
 wire \RAM_inst.memory[3][6] ;
 wire \RAM_inst.memory[3][7] ;
 wire \RAM_inst.memory[4][0] ;
 wire \RAM_inst.memory[4][1] ;
 wire \RAM_inst.memory[4][2] ;
 wire \RAM_inst.memory[4][3] ;
 wire \RAM_inst.memory[4][4] ;
 wire \RAM_inst.memory[4][5] ;
 wire \RAM_inst.memory[4][6] ;
 wire \RAM_inst.memory[4][7] ;
 wire \RAM_inst.memory[5][0] ;
 wire \RAM_inst.memory[5][1] ;
 wire \RAM_inst.memory[5][2] ;
 wire \RAM_inst.memory[5][3] ;
 wire \RAM_inst.memory[5][4] ;
 wire \RAM_inst.memory[5][5] ;
 wire \RAM_inst.memory[5][6] ;
 wire \RAM_inst.memory[5][7] ;
 wire \RAM_inst.memory[6][0] ;
 wire \RAM_inst.memory[6][1] ;
 wire \RAM_inst.memory[6][2] ;
 wire \RAM_inst.memory[6][3] ;
 wire \RAM_inst.memory[6][4] ;
 wire \RAM_inst.memory[6][5] ;
 wire \RAM_inst.memory[6][6] ;
 wire \RAM_inst.memory[6][7] ;
 wire \RAM_inst.memory[7][0] ;
 wire \RAM_inst.memory[7][1] ;
 wire \RAM_inst.memory[7][2] ;
 wire \RAM_inst.memory[7][3] ;
 wire \RAM_inst.memory[7][4] ;
 wire \RAM_inst.memory[7][5] ;
 wire \RAM_inst.memory[7][6] ;
 wire \RAM_inst.memory[7][7] ;
 wire \RAM_inst.memory[8][0] ;
 wire \RAM_inst.memory[8][1] ;
 wire \RAM_inst.memory[8][2] ;
 wire \RAM_inst.memory[8][3] ;
 wire \RAM_inst.memory[8][4] ;
 wire \RAM_inst.memory[8][5] ;
 wire \RAM_inst.memory[8][6] ;
 wire \RAM_inst.memory[8][7] ;
 wire \RAM_inst.memory[9][0] ;
 wire \RAM_inst.memory[9][1] ;
 wire \RAM_inst.memory[9][2] ;
 wire \RAM_inst.memory[9][3] ;
 wire \RAM_inst.memory[9][4] ;
 wire \RAM_inst.memory[9][5] ;
 wire \RAM_inst.memory[9][6] ;
 wire \RAM_inst.memory[9][7] ;
 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0598_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0603_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire _0628_;
 wire _0629_;
 wire _0630_;
 wire _0631_;
 wire _0632_;
 wire _0633_;
 wire _0634_;
 wire _0635_;
 wire _0636_;
 wire _0637_;
 wire _0638_;
 wire _0639_;
 wire _0640_;
 wire _0641_;
 wire _0642_;
 wire _0643_;
 wire _0644_;
 wire _0645_;
 wire _0646_;
 wire _0647_;
 wire _0648_;
 wire _0649_;
 wire _0650_;
 wire _0651_;
 wire _0652_;
 wire _0653_;
 wire _0654_;
 wire _0655_;
 wire _0656_;
 wire _0657_;
 wire _0658_;
 wire _0659_;
 wire _0660_;
 wire _0661_;
 wire _0662_;
 wire _0663_;
 wire _0664_;
 wire _0665_;
 wire _0666_;
 wire _0667_;
 wire _0668_;
 wire _0669_;
 wire _0670_;
 wire _0671_;
 wire _0672_;
 wire _0673_;
 wire _0674_;
 wire _0675_;
 wire _0676_;
 wire _0677_;
 wire _0678_;
 wire _0679_;
 wire _0680_;
 wire _0681_;
 wire _0682_;
 wire _0683_;
 wire _0684_;
 wire _0685_;
 wire _0686_;
 wire _0687_;
 wire _0688_;
 wire _0689_;
 wire _0690_;
 wire _0691_;
 wire _0692_;
 wire _0693_;
 wire _0694_;
 wire _0695_;
 wire _0696_;
 wire _0697_;
 wire _0698_;
 wire _0699_;
 wire _0700_;
 wire _0701_;
 wire _0702_;
 wire _0703_;
 wire _0704_;
 wire _0705_;
 wire _0706_;
 wire _0707_;
 wire _0708_;
 wire _0709_;
 wire _0710_;
 wire _0711_;
 wire _0712_;
 wire _0713_;
 wire _0714_;
 wire _0715_;
 wire _0716_;
 wire _0717_;
 wire _0718_;
 wire _0719_;
 wire _0720_;
 wire _0721_;
 wire _0722_;
 wire _0723_;
 wire _0724_;
 wire _0725_;
 wire _0726_;
 wire _0727_;
 wire _0728_;
 wire _0729_;
 wire _0730_;
 wire _0731_;
 wire _0732_;
 wire _0733_;
 wire _0734_;
 wire _0735_;
 wire _0736_;
 wire _0737_;
 wire _0738_;
 wire _0739_;
 wire _0740_;
 wire _0741_;
 wire _0742_;
 wire _0743_;
 wire _0744_;
 wire _0745_;
 wire _0746_;
 wire _0747_;
 wire _0748_;
 wire _0749_;
 wire _0750_;
 wire _0751_;
 wire _0752_;
 wire _0753_;
 wire _0754_;
 wire _0755_;
 wire _0756_;
 wire _0757_;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;

 sky130_fd_sc_hd__nand2_1 _0758_ (.A(\CPU.cu_inst.opcode[0] ),
    .B(\CPU.cu_inst.opcode[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0266_));
 sky130_fd_sc_hd__inv_2 _0759_ (.A(\CPU.cu_inst.opcode[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0267_));
 sky130_fd_sc_hd__buf_2 _0760_ (.A(\CPU.cu_inst.opcode[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0268_));
 sky130_fd_sc_hd__inv_2 _0761_ (.A(_0268_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0269_));
 sky130_fd_sc_hd__buf_2 _0762_ (.A(\CPU.cu_inst.stage[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0270_));
 sky130_fd_sc_hd__clkbuf_4 _0763_ (.A(\CPU.cu_inst.stage[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0271_));
 sky130_fd_sc_hd__buf_2 _0764_ (.A(\CPU.cu_inst.stage[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0272_));
 sky130_fd_sc_hd__and3b_2 _0765_ (.A_N(_0270_),
    .B(_0271_),
    .C(_0272_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0273_));
 sky130_fd_sc_hd__inv_2 _0766_ (.A(_0273_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0274_));
 sky130_fd_sc_hd__or3_1 _0767_ (.A(_0267_),
    .B(_0269_),
    .C(_0274_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0275_));
 sky130_fd_sc_hd__nor2_2 _0768_ (.A(_0266_),
    .B(_0275_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(net18));
 sky130_fd_sc_hd__and2b_1 _0769_ (.A_N(net13),
    .B(net11),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0276_));
 sky130_fd_sc_hd__clkbuf_4 _0770_ (.A(_0276_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0277_));
 sky130_fd_sc_hd__nand2_1 _0771_ (.A(net2),
    .B(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0278_));
 sky130_fd_sc_hd__nand2b_4 _0772_ (.A_N(net13),
    .B(net11),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0279_));
 sky130_fd_sc_hd__clkbuf_4 _0773_ (.A(_0279_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0280_));
 sky130_fd_sc_hd__a2bb2o_2 _0774_ (.A1_N(net34),
    .A2_N(_0278_),
    .B1(_0280_),
    .B2(\CPU.a_alu_in[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0281_));
 sky130_fd_sc_hd__buf_2 _0775_ (.A(_0281_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0282_));
 sky130_fd_sc_hd__buf_4 _0776_ (.A(_0279_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0283_));
 sky130_fd_sc_hd__and2b_1 _0777_ (.A_N(\CPU.cu_inst.opcode[1] ),
    .B(\CPU.cu_inst.opcode[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0284_));
 sky130_fd_sc_hd__and3_2 _0778_ (.A(\CPU.cu_inst.opcode[2] ),
    .B(_0268_),
    .C(_0284_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0285_));
 sky130_fd_sc_hd__and2b_1 _0779_ (.A_N(_0271_),
    .B(_0272_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0286_));
 sky130_fd_sc_hd__nor2_1 _0780_ (.A(\CPU.cu_inst.opcode[0] ),
    .B(\CPU.cu_inst.opcode[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0287_));
 sky130_fd_sc_hd__nand2_1 _0781_ (.A(\CPU.cu_inst.opcode[2] ),
    .B(_0287_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0288_));
 sky130_fd_sc_hd__nor2_1 _0782_ (.A(_0268_),
    .B(_0288_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0289_));
 sky130_fd_sc_hd__nor3b_4 _0783_ (.A(_0272_),
    .B(_0271_),
    .C_N(_0270_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0290_));
 sky130_fd_sc_hd__a32o_4 _0784_ (.A1(_0270_),
    .A2(_0285_),
    .A3(_0286_),
    .B1(_0289_),
    .B2(_0290_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0291_));
 sky130_fd_sc_hd__buf_4 _0785_ (.A(_0291_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0292_));
 sky130_fd_sc_hd__and4_1 _0786_ (.A(\CPU.mar_addr[1] ),
    .B(\CPU.mar_addr[0] ),
    .C(\CPU.mar_addr[2] ),
    .D(\CPU.mar_addr[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0293_));
 sky130_fd_sc_hd__clkbuf_4 _0787_ (.A(_0293_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0294_));
 sky130_fd_sc_hd__nand2_1 _0788_ (.A(net16),
    .B(net17),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0295_));
 sky130_fd_sc_hd__nand3_2 _0789_ (.A(net15),
    .B(net14),
    .C(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0296_));
 sky130_fd_sc_hd__nor2_1 _0790_ (.A(_0295_),
    .B(_0296_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0297_));
 sky130_fd_sc_hd__a31o_4 _0791_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0294_),
    .B1(_0297_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0298_));
 sky130_fd_sc_hd__mux2_1 _0792_ (.A0(\RAM_inst.memory[15][0] ),
    .A1(_0282_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0299_));
 sky130_fd_sc_hd__clkbuf_1 _0793_ (.A(_0299_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0000_));
 sky130_fd_sc_hd__nand2_1 _0794_ (.A(net3),
    .B(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0300_));
 sky130_fd_sc_hd__a2bb2o_2 _0795_ (.A1_N(net34),
    .A2_N(_0300_),
    .B1(_0280_),
    .B2(\CPU.a_alu_in[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0301_));
 sky130_fd_sc_hd__buf_2 _0796_ (.A(_0301_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0302_));
 sky130_fd_sc_hd__mux2_1 _0797_ (.A0(\RAM_inst.memory[15][1] ),
    .A1(_0302_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0303_));
 sky130_fd_sc_hd__clkbuf_1 _0798_ (.A(_0303_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0001_));
 sky130_fd_sc_hd__nand2_1 _0799_ (.A(net4),
    .B(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0304_));
 sky130_fd_sc_hd__a2bb2o_2 _0800_ (.A1_N(net34),
    .A2_N(_0304_),
    .B1(_0280_),
    .B2(\CPU.a_alu_in[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0305_));
 sky130_fd_sc_hd__buf_2 _0801_ (.A(_0305_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0306_));
 sky130_fd_sc_hd__mux2_1 _0802_ (.A0(\RAM_inst.memory[15][2] ),
    .A1(_0306_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0307_));
 sky130_fd_sc_hd__clkbuf_1 _0803_ (.A(_0307_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0002_));
 sky130_fd_sc_hd__nand2_1 _0804_ (.A(net5),
    .B(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0308_));
 sky130_fd_sc_hd__a2bb2o_2 _0805_ (.A1_N(net34),
    .A2_N(_0308_),
    .B1(_0280_),
    .B2(\CPU.a_alu_in[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0309_));
 sky130_fd_sc_hd__buf_2 _0806_ (.A(_0309_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0310_));
 sky130_fd_sc_hd__mux2_1 _0807_ (.A0(\RAM_inst.memory[15][3] ),
    .A1(_0310_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0311_));
 sky130_fd_sc_hd__clkbuf_1 _0808_ (.A(_0311_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0003_));
 sky130_fd_sc_hd__nand2_1 _0809_ (.A(net6),
    .B(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0312_));
 sky130_fd_sc_hd__a2bb2o_2 _0810_ (.A1_N(net34),
    .A2_N(_0312_),
    .B1(_0279_),
    .B2(\CPU.a_alu_in[4] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0313_));
 sky130_fd_sc_hd__buf_2 _0811_ (.A(_0313_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0314_));
 sky130_fd_sc_hd__mux2_1 _0812_ (.A0(\RAM_inst.memory[15][4] ),
    .A1(_0314_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0315_));
 sky130_fd_sc_hd__clkbuf_1 _0813_ (.A(_0315_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0004_));
 sky130_fd_sc_hd__nand2_1 _0814_ (.A(net7),
    .B(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0316_));
 sky130_fd_sc_hd__a2bb2o_2 _0815_ (.A1_N(net34),
    .A2_N(_0316_),
    .B1(_0279_),
    .B2(\CPU.a_alu_in[5] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0317_));
 sky130_fd_sc_hd__clkbuf_4 _0816_ (.A(_0317_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0318_));
 sky130_fd_sc_hd__mux2_1 _0817_ (.A0(\RAM_inst.memory[15][5] ),
    .A1(_0318_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0319_));
 sky130_fd_sc_hd__clkbuf_1 _0818_ (.A(_0319_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0005_));
 sky130_fd_sc_hd__nand2_1 _0819_ (.A(net8),
    .B(_0277_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0320_));
 sky130_fd_sc_hd__a2bb2o_2 _0820_ (.A1_N(net34),
    .A2_N(_0320_),
    .B1(_0279_),
    .B2(\CPU.a_alu_in[6] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0321_));
 sky130_fd_sc_hd__clkbuf_4 _0821_ (.A(_0321_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0322_));
 sky130_fd_sc_hd__mux2_1 _0822_ (.A0(\RAM_inst.memory[15][6] ),
    .A1(_0322_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0323_));
 sky130_fd_sc_hd__clkbuf_1 _0823_ (.A(_0323_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0006_));
 sky130_fd_sc_hd__inv_2 _0824_ (.A(\CPU.a_alu_in[7] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0324_));
 sky130_fd_sc_hd__or3b_1 _0825_ (.A(_0279_),
    .B(net19),
    .C_N(net9),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0325_));
 sky130_fd_sc_hd__o21ai_4 _0826_ (.A1(_0324_),
    .A2(_0277_),
    .B1(_0325_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0326_));
 sky130_fd_sc_hd__buf_2 _0827_ (.A(_0326_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0327_));
 sky130_fd_sc_hd__mux2_1 _0828_ (.A0(\RAM_inst.memory[15][7] ),
    .A1(_0327_),
    .S(_0298_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0328_));
 sky130_fd_sc_hd__clkbuf_1 _0829_ (.A(_0328_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0007_));
 sky130_fd_sc_hd__inv_2 _0830_ (.A(net10),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0329_));
 sky130_fd_sc_hd__and2_1 _0831_ (.A(net10),
    .B(net34),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0330_));
 sky130_fd_sc_hd__buf_2 _0832_ (.A(_0330_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0331_));
 sky130_fd_sc_hd__a22o_1 _0833_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[0] ),
    .B1(_0331_),
    .B2(net2),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0008_));
 sky130_fd_sc_hd__a22o_1 _0834_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[1] ),
    .B1(_0331_),
    .B2(net3),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0009_));
 sky130_fd_sc_hd__a22o_1 _0835_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[2] ),
    .B1(_0331_),
    .B2(net4),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0010_));
 sky130_fd_sc_hd__a22o_1 _0836_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[3] ),
    .B1(_0331_),
    .B2(net5),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0011_));
 sky130_fd_sc_hd__a22o_1 _0837_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[4] ),
    .B1(_0331_),
    .B2(net6),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0012_));
 sky130_fd_sc_hd__a22o_1 _0838_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[5] ),
    .B1(_0331_),
    .B2(net7),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0013_));
 sky130_fd_sc_hd__a22o_1 _0839_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[6] ),
    .B1(_0331_),
    .B2(net8),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0014_));
 sky130_fd_sc_hd__a22o_1 _0840_ (.A1(_0329_),
    .A2(\CPU.INP_inst.data_out[7] ),
    .B1(_0331_),
    .B2(net9),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0015_));
 sky130_fd_sc_hd__mux2_1 _0841_ (.A0(net34),
    .A1(_0329_),
    .S(\CPU.cu_inst.inp_wait ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0332_));
 sky130_fd_sc_hd__clkbuf_1 _0842_ (.A(_0332_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0016_));
 sky130_fd_sc_hd__or3b_1 _0843_ (.A(\CPU.cu_inst.halt ),
    .B(\CPU.cu_inst.running ),
    .C_N(net13),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0333_));
 sky130_fd_sc_hd__and2b_1 _0844_ (.A_N(\CPU.cu_inst.inp_wait ),
    .B(_0333_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0334_));
 sky130_fd_sc_hd__or2b_1 _0845_ (.A(\CPU.cu_inst.halt ),
    .B_N(\CPU.cu_inst.running ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0335_));
 sky130_fd_sc_hd__and2_1 _0846_ (.A(\CPU.cu_inst.inp_wait ),
    .B(_0329_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0336_));
 sky130_fd_sc_hd__a21oi_1 _0847_ (.A1(_0334_),
    .A2(_0335_),
    .B1(_0336_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0337_));
 sky130_fd_sc_hd__inv_2 _0848_ (.A(_0334_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0338_));
 sky130_fd_sc_hd__nor2_1 _0849_ (.A(\CPU.cu_inst.inp_wait ),
    .B(_0335_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0339_));
 sky130_fd_sc_hd__a21bo_1 _0850_ (.A1(_0273_),
    .A2(_0285_),
    .B1_N(_0339_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0340_));
 sky130_fd_sc_hd__o21a_1 _0851_ (.A1(net18),
    .A2(_0340_),
    .B1(_0337_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0341_));
 sky130_fd_sc_hd__mux2_1 _0852_ (.A0(\CPU.cu_inst.running ),
    .A1(_0338_),
    .S(_0341_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0342_));
 sky130_fd_sc_hd__clkbuf_1 _0853_ (.A(_0342_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0020_));
 sky130_fd_sc_hd__nand3b_2 _0854_ (.A_N(_0272_),
    .B(_0271_),
    .C(\CPU.cu_inst.stage[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0343_));
 sky130_fd_sc_hd__o2bb2a_1 _0855_ (.A1_N(_0270_),
    .A2_N(_0286_),
    .B1(_0343_),
    .B2(_0285_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0344_));
 sky130_fd_sc_hd__and4_1 _0856_ (.A(_0334_),
    .B(_0337_),
    .C(_0020_),
    .D(_0344_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0345_));
 sky130_fd_sc_hd__nand2_1 _0857_ (.A(_0337_),
    .B(_0020_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0346_));
 sky130_fd_sc_hd__mux2_1 _0858_ (.A0(_0345_),
    .A1(_0346_),
    .S(_0271_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0347_));
 sky130_fd_sc_hd__clkbuf_1 _0859_ (.A(_0347_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0017_));
 sky130_fd_sc_hd__and2b_1 _0860_ (.A_N(_0272_),
    .B(_0271_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0348_));
 sky130_fd_sc_hd__or2_1 _0861_ (.A(_0286_),
    .B(_0348_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0349_));
 sky130_fd_sc_hd__a22o_1 _0862_ (.A1(_0272_),
    .A2(_0346_),
    .B1(_0345_),
    .B2(_0349_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0018_));
 sky130_fd_sc_hd__a21bo_1 _0863_ (.A1(_0272_),
    .A2(_0271_),
    .B1_N(_0270_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0350_));
 sky130_fd_sc_hd__nand2_1 _0864_ (.A(_0274_),
    .B(_0350_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0351_));
 sky130_fd_sc_hd__a31o_1 _0865_ (.A1(_0333_),
    .A2(_0344_),
    .A3(_0351_),
    .B1(\CPU.cu_inst.inp_wait ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0352_));
 sky130_fd_sc_hd__mux2_1 _0866_ (.A0(_0352_),
    .A1(_0270_),
    .S(_0346_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0353_));
 sky130_fd_sc_hd__clkbuf_1 _0867_ (.A(_0353_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0019_));
 sky130_fd_sc_hd__a21o_1 _0868_ (.A1(net18),
    .A2(_0339_),
    .B1(\CPU.cu_inst.halt ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0021_));
 sky130_fd_sc_hd__clkbuf_4 _0869_ (.A(\CPU.mar_addr[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0354_));
 sky130_fd_sc_hd__nor3_2 _0870_ (.A(_0272_),
    .B(_0271_),
    .C(_0270_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0355_));
 sky130_fd_sc_hd__and2_2 _0871_ (.A(_0270_),
    .B(_0348_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0356_));
 sky130_fd_sc_hd__o211a_1 _0872_ (.A1(\CPU.cu_inst.opcode[2] ),
    .A2(_0266_),
    .B1(_0288_),
    .C1(_0268_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0357_));
 sky130_fd_sc_hd__a21oi_1 _0873_ (.A1(\CPU.cu_inst.opcode[1] ),
    .A2(_0267_),
    .B1(_0268_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0358_));
 sky130_fd_sc_hd__nor2_2 _0874_ (.A(_0357_),
    .B(_0358_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0359_));
 sky130_fd_sc_hd__and2b_1 _0875_ (.A_N(\CPU.cu_inst.opcode[0] ),
    .B(\CPU.cu_inst.opcode[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0360_));
 sky130_fd_sc_hd__o211a_2 _0876_ (.A1(_0284_),
    .A2(_0360_),
    .B1(_0267_),
    .C1(_0268_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0361_));
 sky130_fd_sc_hd__a22o_2 _0877_ (.A1(_0356_),
    .A2(_0359_),
    .B1(_0361_),
    .B2(_0290_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0362_));
 sky130_fd_sc_hd__inv_2 _0878_ (.A(\CPU.alu_inst.b[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0363_));
 sky130_fd_sc_hd__nor2_1 _0879_ (.A(_0363_),
    .B(\CPU.a_alu_in[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0364_));
 sky130_fd_sc_hd__nor3_1 _0880_ (.A(_0269_),
    .B(_0288_),
    .C(_0343_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0365_));
 sky130_fd_sc_hd__buf_2 _0881_ (.A(_0365_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0366_));
 sky130_fd_sc_hd__o21a_1 _0882_ (.A1(_0363_),
    .A2(_0366_),
    .B1(\CPU.a_alu_in[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0367_));
 sky130_fd_sc_hd__nand2_1 _0883_ (.A(\CPU.alu_inst.b[0] ),
    .B(\CPU.a_alu_in[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0368_));
 sky130_fd_sc_hd__a2bb2o_1 _0884_ (.A1_N(_0364_),
    .A2_N(_0367_),
    .B1(_0366_),
    .B2(_0368_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0369_));
 sky130_fd_sc_hd__buf_2 _0885_ (.A(\CPU.mar_addr[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0370_));
 sky130_fd_sc_hd__clkbuf_2 _0886_ (.A(\CPU.mar_addr[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0371_));
 sky130_fd_sc_hd__clkbuf_2 _0887_ (.A(\CPU.mar_addr[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0372_));
 sky130_fd_sc_hd__or4_4 _0888_ (.A(_0370_),
    .B(_0354_),
    .C(_0371_),
    .D(_0372_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0373_));
 sky130_fd_sc_hd__inv_2 _0889_ (.A(\CPU.mar_addr[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0374_));
 sky130_fd_sc_hd__and4_1 _0890_ (.A(\CPU.mar_addr[1] ),
    .B(_0374_),
    .C(\CPU.mar_addr[2] ),
    .D(\CPU.mar_addr[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0375_));
 sky130_fd_sc_hd__clkbuf_4 _0891_ (.A(_0375_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0376_));
 sky130_fd_sc_hd__and4bb_4 _0892_ (.A_N(_0354_),
    .B_N(_0371_),
    .C(_0372_),
    .D(_0370_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0377_));
 sky130_fd_sc_hd__nor2_1 _0893_ (.A(\CPU.mar_addr[2] ),
    .B(\CPU.mar_addr[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0378_));
 sky130_fd_sc_hd__and3_1 _0894_ (.A(_0370_),
    .B(_0374_),
    .C(_0378_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0379_));
 sky130_fd_sc_hd__clkbuf_4 _0895_ (.A(_0379_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0380_));
 sky130_fd_sc_hd__a22o_1 _0896_ (.A1(\RAM_inst.memory[10][0] ),
    .A2(_0377_),
    .B1(_0380_),
    .B2(\RAM_inst.memory[2][0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0381_));
 sky130_fd_sc_hd__and4b_1 _0897_ (.A_N(_0371_),
    .B(_0372_),
    .C(\CPU.mar_addr[1] ),
    .D(\CPU.mar_addr[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0382_));
 sky130_fd_sc_hd__clkbuf_4 _0898_ (.A(_0382_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0383_));
 sky130_fd_sc_hd__and3b_1 _0899_ (.A_N(\CPU.mar_addr[1] ),
    .B(_0354_),
    .C(_0378_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0384_));
 sky130_fd_sc_hd__clkbuf_4 _0900_ (.A(_0384_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0385_));
 sky130_fd_sc_hd__and4bb_4 _0901_ (.A_N(\CPU.mar_addr[0] ),
    .B_N(\CPU.mar_addr[3] ),
    .C(\CPU.mar_addr[2] ),
    .D(\CPU.mar_addr[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0386_));
 sky130_fd_sc_hd__and3b_1 _0902_ (.A_N(\CPU.mar_addr[1] ),
    .B(_0374_),
    .C(_0378_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0387_));
 sky130_fd_sc_hd__clkbuf_4 _0903_ (.A(_0387_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0388_));
 sky130_fd_sc_hd__a221o_1 _0904_ (.A1(\RAM_inst.memory[15][0] ),
    .A2(_0294_),
    .B1(_0386_),
    .B2(\RAM_inst.memory[6][0] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0389_));
 sky130_fd_sc_hd__a221o_1 _0905_ (.A1(\RAM_inst.memory[11][0] ),
    .A2(_0383_),
    .B1(_0385_),
    .B2(\RAM_inst.memory[1][0] ),
    .C1(_0389_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0390_));
 sky130_fd_sc_hd__a211o_1 _0906_ (.A1(\RAM_inst.memory[14][0] ),
    .A2(_0376_),
    .B1(_0381_),
    .C1(_0390_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0391_));
 sky130_fd_sc_hd__and4bb_4 _0907_ (.A_N(_0371_),
    .B_N(_0372_),
    .C(_0370_),
    .D(_0354_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0392_));
 sky130_fd_sc_hd__and4b_1 _0908_ (.A_N(_0370_),
    .B(_0354_),
    .C(_0371_),
    .D(_0372_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0393_));
 sky130_fd_sc_hd__clkbuf_4 _0909_ (.A(_0393_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0394_));
 sky130_fd_sc_hd__and4bb_4 _0910_ (.A_N(_0370_),
    .B_N(_0372_),
    .C(_0371_),
    .D(_0354_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0395_));
 sky130_fd_sc_hd__and4b_1 _0911_ (.A_N(_0372_),
    .B(_0371_),
    .C(_0354_),
    .D(_0370_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0396_));
 sky130_fd_sc_hd__clkbuf_4 _0912_ (.A(_0396_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0397_));
 sky130_fd_sc_hd__a22o_1 _0913_ (.A1(\RAM_inst.memory[5][0] ),
    .A2(_0395_),
    .B1(_0397_),
    .B2(\RAM_inst.memory[7][0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0398_));
 sky130_fd_sc_hd__a221o_1 _0914_ (.A1(\RAM_inst.memory[3][0] ),
    .A2(_0392_),
    .B1(_0394_),
    .B2(\RAM_inst.memory[13][0] ),
    .C1(_0398_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0399_));
 sky130_fd_sc_hd__or3b_2 _0915_ (.A(\CPU.mar_addr[1] ),
    .B(\CPU.mar_addr[2] ),
    .C_N(\CPU.mar_addr[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0400_));
 sky130_fd_sc_hd__nor2_4 _0916_ (.A(_0374_),
    .B(_0400_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0401_));
 sky130_fd_sc_hd__nor4b_2 _0917_ (.A(_0370_),
    .B(_0354_),
    .C(_0372_),
    .D_N(_0371_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0402_));
 sky130_fd_sc_hd__nor2_4 _0918_ (.A(_0354_),
    .B(_0400_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0403_));
 sky130_fd_sc_hd__and4b_1 _0919_ (.A_N(_0370_),
    .B(_0374_),
    .C(_0371_),
    .D(_0372_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0404_));
 sky130_fd_sc_hd__buf_2 _0920_ (.A(_0404_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0405_));
 sky130_fd_sc_hd__a22o_1 _0921_ (.A1(\RAM_inst.memory[8][0] ),
    .A2(_0403_),
    .B1(_0405_),
    .B2(\RAM_inst.memory[12][0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0406_));
 sky130_fd_sc_hd__a221o_1 _0922_ (.A1(\RAM_inst.memory[9][0] ),
    .A2(_0401_),
    .B1(net33),
    .B2(\RAM_inst.memory[4][0] ),
    .C1(_0406_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0407_));
 sky130_fd_sc_hd__or3_1 _0923_ (.A(_0391_),
    .B(_0399_),
    .C(_0407_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0408_));
 sky130_fd_sc_hd__a31o_1 _0924_ (.A1(_0267_),
    .A2(_0269_),
    .A3(_0284_),
    .B1(_0359_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0409_));
 sky130_fd_sc_hd__or3b_1 _0925_ (.A(_0272_),
    .B(_0270_),
    .C_N(_0271_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0410_));
 sky130_fd_sc_hd__clkbuf_4 _0926_ (.A(_0410_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0411_));
 sky130_fd_sc_hd__a21bo_2 _0927_ (.A1(_0290_),
    .A2(_0409_),
    .B1_N(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0412_));
 sky130_fd_sc_hd__o211a_1 _0928_ (.A1(\RAM_inst.memory[0][0] ),
    .A2(_0373_),
    .B1(_0408_),
    .C1(_0412_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0413_));
 sky130_fd_sc_hd__or2b_1 _0929_ (.A(_0275_),
    .B_N(_0360_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0414_));
 sky130_fd_sc_hd__clkbuf_4 _0930_ (.A(_0414_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0415_));
 sky130_fd_sc_hd__nand2b_2 _0931_ (.A_N(_0291_),
    .B(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0416_));
 sky130_fd_sc_hd__and2_2 _0932_ (.A(_0290_),
    .B(_0285_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0417_));
 sky130_fd_sc_hd__a221o_1 _0933_ (.A1(\CPU.a_alu_in[0] ),
    .A2(_0416_),
    .B1(_0417_),
    .B2(\CPU.INP_inst.data_out[0] ),
    .C1(_0362_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0418_));
 sky130_fd_sc_hd__o2bb2a_1 _0934_ (.A1_N(_0362_),
    .A2_N(_0369_),
    .B1(_0413_),
    .B2(_0418_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0419_));
 sky130_fd_sc_hd__nor2_1 _0935_ (.A(_0289_),
    .B(_0409_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0420_));
 sky130_fd_sc_hd__inv_2 _0936_ (.A(\CPU.cu_inst.zero_flag ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0421_));
 sky130_fd_sc_hd__or3b_1 _0937_ (.A(\CPU.cu_inst.opcode[2] ),
    .B(_0269_),
    .C_N(_0287_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0422_));
 sky130_fd_sc_hd__o21ba_1 _0938_ (.A1(_0421_),
    .A2(_0422_),
    .B1_N(_0361_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0423_));
 sky130_fd_sc_hd__nor2_1 _0939_ (.A(\CPU.cout ),
    .B(_0266_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0424_));
 sky130_fd_sc_hd__nand2_1 _0940_ (.A(\CPU.cu_inst.opcode[2] ),
    .B(_0269_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0425_));
 sky130_fd_sc_hd__or3_1 _0941_ (.A(_0287_),
    .B(_0424_),
    .C(_0425_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0426_));
 sky130_fd_sc_hd__a31o_1 _0942_ (.A1(_0420_),
    .A2(_0423_),
    .A3(_0426_),
    .B1(_0274_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0427_));
 sky130_fd_sc_hd__a21bo_1 _0943_ (.A1(_0285_),
    .A2(_0356_),
    .B1_N(_0427_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0428_));
 sky130_fd_sc_hd__mux2_1 _0944_ (.A0(_0419_),
    .A1(\CPU.ir_bus_out[0] ),
    .S(_0428_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0429_));
 sky130_fd_sc_hd__a21o_1 _0945_ (.A1(net28),
    .A2(_0355_),
    .B1(_0429_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0430_));
 sky130_fd_sc_hd__inv_2 _0946_ (.A(_0420_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0431_));
 sky130_fd_sc_hd__a221o_2 _0947_ (.A1(_0285_),
    .A2(_0356_),
    .B1(_0431_),
    .B2(_0273_),
    .C1(_0355_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0432_));
 sky130_fd_sc_hd__mux2_1 _0948_ (.A0(_0354_),
    .A1(_0430_),
    .S(_0432_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0433_));
 sky130_fd_sc_hd__clkbuf_1 _0949_ (.A(_0433_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0022_));
 sky130_fd_sc_hd__a22o_1 _0950_ (.A1(\RAM_inst.memory[14][1] ),
    .A2(_0376_),
    .B1(_0380_),
    .B2(\RAM_inst.memory[2][1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0434_));
 sky130_fd_sc_hd__a221o_1 _0951_ (.A1(\RAM_inst.memory[15][1] ),
    .A2(_0294_),
    .B1(_0377_),
    .B2(\RAM_inst.memory[10][1] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0435_));
 sky130_fd_sc_hd__a221o_1 _0952_ (.A1(\RAM_inst.memory[11][1] ),
    .A2(_0383_),
    .B1(_0394_),
    .B2(\RAM_inst.memory[13][1] ),
    .C1(_0435_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0436_));
 sky130_fd_sc_hd__a211o_1 _0953_ (.A1(\RAM_inst.memory[6][1] ),
    .A2(_0386_),
    .B1(_0434_),
    .C1(_0436_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0437_));
 sky130_fd_sc_hd__a22o_1 _0954_ (.A1(\RAM_inst.memory[3][1] ),
    .A2(_0392_),
    .B1(_0401_),
    .B2(\RAM_inst.memory[9][1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0438_));
 sky130_fd_sc_hd__a221o_1 _0955_ (.A1(\RAM_inst.memory[1][1] ),
    .A2(_0385_),
    .B1(_0403_),
    .B2(\RAM_inst.memory[8][1] ),
    .C1(_0438_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0439_));
 sky130_fd_sc_hd__a22o_1 _0956_ (.A1(\RAM_inst.memory[5][1] ),
    .A2(_0395_),
    .B1(_0405_),
    .B2(\RAM_inst.memory[12][1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0440_));
 sky130_fd_sc_hd__a221o_1 _0957_ (.A1(\RAM_inst.memory[7][1] ),
    .A2(_0397_),
    .B1(net33),
    .B2(\RAM_inst.memory[4][1] ),
    .C1(_0440_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0441_));
 sky130_fd_sc_hd__or3_1 _0958_ (.A(_0437_),
    .B(_0439_),
    .C(_0441_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0442_));
 sky130_fd_sc_hd__o211a_1 _0959_ (.A1(\RAM_inst.memory[0][1] ),
    .A2(_0373_),
    .B1(_0412_),
    .C1(_0442_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0443_));
 sky130_fd_sc_hd__a22oi_4 _0960_ (.A1(_0356_),
    .A2(_0359_),
    .B1(_0361_),
    .B2(_0290_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0444_));
 sky130_fd_sc_hd__or4bb_1 _0961_ (.A(\CPU.cu_inst.opcode[2] ),
    .B(_0268_),
    .C_N(\CPU.cu_inst.opcode[0] ),
    .D_N(\CPU.cu_inst.opcode[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0445_));
 sky130_fd_sc_hd__or4bb_1 _0962_ (.A(\CPU.cu_inst.opcode[0] ),
    .B(\CPU.cu_inst.opcode[2] ),
    .C_N(\CPU.cu_inst.opcode[3] ),
    .D_N(\CPU.cu_inst.opcode[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0446_));
 sky130_fd_sc_hd__or3b_2 _0963_ (.A(\CPU.cu_inst.stage[1] ),
    .B(\CPU.cu_inst.stage[0] ),
    .C_N(\CPU.cu_inst.stage[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0447_));
 sky130_fd_sc_hd__o221a_1 _0964_ (.A1(_0343_),
    .A2(_0445_),
    .B1(_0446_),
    .B2(_0447_),
    .C1(\CPU.alu_inst.b[0] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0448_));
 sky130_fd_sc_hd__xnor2_1 _0965_ (.A(\CPU.alu_inst.b[1] ),
    .B(_0448_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0449_));
 sky130_fd_sc_hd__xnor2_1 _0966_ (.A(\CPU.a_alu_in[1] ),
    .B(_0449_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0450_));
 sky130_fd_sc_hd__nand2_1 _0967_ (.A(_0364_),
    .B(_0450_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0451_));
 sky130_fd_sc_hd__and4b_1 _0968_ (.A_N(_0266_),
    .B(_0267_),
    .C(_0268_),
    .D(_0356_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0452_));
 sky130_fd_sc_hd__buf_2 _0969_ (.A(_0452_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0453_));
 sky130_fd_sc_hd__nor2_2 _0970_ (.A(_0365_),
    .B(_0453_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0454_));
 sky130_fd_sc_hd__or2_1 _0971_ (.A(_0364_),
    .B(_0450_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0455_));
 sky130_fd_sc_hd__o21a_1 _0972_ (.A1(\CPU.alu_inst.b[1] ),
    .A2(\CPU.a_alu_in[1] ),
    .B1(_0453_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0456_));
 sky130_fd_sc_hd__nand2_1 _0973_ (.A(\CPU.alu_inst.b[1] ),
    .B(\CPU.a_alu_in[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0457_));
 sky130_fd_sc_hd__mux2_1 _0974_ (.A0(_0366_),
    .A1(_0456_),
    .S(_0457_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0458_));
 sky130_fd_sc_hd__a31oi_1 _0975_ (.A1(_0451_),
    .A2(_0454_),
    .A3(_0455_),
    .B1(_0458_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0459_));
 sky130_fd_sc_hd__a2bb2o_1 _0976_ (.A1_N(_0444_),
    .A2_N(_0459_),
    .B1(_0416_),
    .B2(\CPU.a_alu_in[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0460_));
 sky130_fd_sc_hd__a211o_1 _0977_ (.A1(\CPU.INP_inst.data_out[1] ),
    .A2(_0417_),
    .B1(_0443_),
    .C1(_0460_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0461_));
 sky130_fd_sc_hd__a221o_2 _0978_ (.A1(net29),
    .A2(_0355_),
    .B1(_0428_),
    .B2(\CPU.ir_bus_out[1] ),
    .C1(_0461_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0462_));
 sky130_fd_sc_hd__mux2_1 _0979_ (.A0(_0370_),
    .A1(_0462_),
    .S(_0432_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0463_));
 sky130_fd_sc_hd__clkbuf_1 _0980_ (.A(_0463_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0023_));
 sky130_fd_sc_hd__xor2_1 _0981_ (.A(\CPU.alu_inst.b[2] ),
    .B(\CPU.a_alu_in[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0464_));
 sky130_fd_sc_hd__nand2_1 _0982_ (.A(\CPU.a_alu_in[1] ),
    .B(_0449_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0465_));
 sky130_fd_sc_hd__o22a_2 _0983_ (.A1(_0343_),
    .A2(_0445_),
    .B1(_0446_),
    .B2(_0447_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0466_));
 sky130_fd_sc_hd__o21a_1 _0984_ (.A1(\CPU.alu_inst.b[0] ),
    .A2(\CPU.alu_inst.b[1] ),
    .B1(_0466_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0467_));
 sky130_fd_sc_hd__xnor2_1 _0985_ (.A(\CPU.alu_inst.b[2] ),
    .B(_0467_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0468_));
 sky130_fd_sc_hd__xor2_1 _0986_ (.A(\CPU.a_alu_in[2] ),
    .B(_0468_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0469_));
 sky130_fd_sc_hd__a21bo_1 _0987_ (.A1(_0465_),
    .A2(_0455_),
    .B1_N(_0469_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0470_));
 sky130_fd_sc_hd__nand2_1 _0988_ (.A(_0465_),
    .B(_0455_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0471_));
 sky130_fd_sc_hd__o21a_1 _0989_ (.A1(_0469_),
    .A2(_0471_),
    .B1(_0454_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0472_));
 sky130_fd_sc_hd__a32o_1 _0990_ (.A1(\CPU.alu_inst.b[2] ),
    .A2(\CPU.a_alu_in[2] ),
    .A3(_0366_),
    .B1(_0470_),
    .B2(_0472_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0473_));
 sky130_fd_sc_hd__a21oi_2 _0991_ (.A1(_0453_),
    .A2(_0464_),
    .B1(_0473_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0474_));
 sky130_fd_sc_hd__a22o_1 _0992_ (.A1(\RAM_inst.memory[10][2] ),
    .A2(_0377_),
    .B1(_0386_),
    .B2(\RAM_inst.memory[6][2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0475_));
 sky130_fd_sc_hd__a221o_1 _0993_ (.A1(\RAM_inst.memory[14][2] ),
    .A2(_0376_),
    .B1(_0395_),
    .B2(\RAM_inst.memory[5][2] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0476_));
 sky130_fd_sc_hd__a221o_1 _0994_ (.A1(\RAM_inst.memory[15][2] ),
    .A2(_0294_),
    .B1(_0397_),
    .B2(\RAM_inst.memory[7][2] ),
    .C1(_0476_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0477_));
 sky130_fd_sc_hd__a211o_1 _0995_ (.A1(\RAM_inst.memory[2][2] ),
    .A2(_0380_),
    .B1(_0475_),
    .C1(_0477_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0478_));
 sky130_fd_sc_hd__a22o_1 _0996_ (.A1(\RAM_inst.memory[3][2] ),
    .A2(_0392_),
    .B1(_0394_),
    .B2(\RAM_inst.memory[13][2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0479_));
 sky130_fd_sc_hd__a221o_1 _0997_ (.A1(\RAM_inst.memory[11][2] ),
    .A2(_0383_),
    .B1(_0403_),
    .B2(\RAM_inst.memory[8][2] ),
    .C1(_0479_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0480_));
 sky130_fd_sc_hd__a22o_1 _0998_ (.A1(\RAM_inst.memory[12][2] ),
    .A2(_0405_),
    .B1(_0401_),
    .B2(\RAM_inst.memory[9][2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0481_));
 sky130_fd_sc_hd__a221o_1 _0999_ (.A1(\RAM_inst.memory[1][2] ),
    .A2(_0385_),
    .B1(net33),
    .B2(\RAM_inst.memory[4][2] ),
    .C1(_0481_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0482_));
 sky130_fd_sc_hd__or3_1 _1000_ (.A(_0478_),
    .B(_0480_),
    .C(_0482_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0483_));
 sky130_fd_sc_hd__o211a_1 _1001_ (.A1(\RAM_inst.memory[0][2] ),
    .A2(_0373_),
    .B1(_0412_),
    .C1(_0483_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0484_));
 sky130_fd_sc_hd__a22o_1 _1002_ (.A1(net30),
    .A2(_0355_),
    .B1(_0417_),
    .B2(\CPU.INP_inst.data_out[2] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0485_));
 sky130_fd_sc_hd__a211o_1 _1003_ (.A1(\CPU.a_alu_in[2] ),
    .A2(_0416_),
    .B1(_0484_),
    .C1(_0485_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0486_));
 sky130_fd_sc_hd__a21oi_1 _1004_ (.A1(\CPU.ir_bus_out[2] ),
    .A2(_0428_),
    .B1(_0486_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0487_));
 sky130_fd_sc_hd__o21ai_4 _1005_ (.A1(_0444_),
    .A2(_0474_),
    .B1(_0487_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0488_));
 sky130_fd_sc_hd__mux2_1 _1006_ (.A0(_0371_),
    .A1(_0488_),
    .S(_0432_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0489_));
 sky130_fd_sc_hd__clkbuf_1 _1007_ (.A(_0489_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0024_));
 sky130_fd_sc_hd__nand2_1 _1008_ (.A(\CPU.a_alu_in[2] ),
    .B(_0468_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0490_));
 sky130_fd_sc_hd__o31a_1 _1009_ (.A1(\CPU.alu_inst.b[0] ),
    .A2(\CPU.alu_inst.b[1] ),
    .A3(\CPU.alu_inst.b[2] ),
    .B1(_0466_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0491_));
 sky130_fd_sc_hd__xnor2_1 _1010_ (.A(\CPU.alu_inst.b[3] ),
    .B(_0491_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0492_));
 sky130_fd_sc_hd__nand2_1 _1011_ (.A(\CPU.a_alu_in[3] ),
    .B(_0492_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0493_));
 sky130_fd_sc_hd__or2_1 _1012_ (.A(\CPU.a_alu_in[3] ),
    .B(_0492_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0494_));
 sky130_fd_sc_hd__and2_1 _1013_ (.A(_0493_),
    .B(_0494_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0495_));
 sky130_fd_sc_hd__a21bo_1 _1014_ (.A1(_0490_),
    .A2(_0470_),
    .B1_N(_0495_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0496_));
 sky130_fd_sc_hd__nand2_1 _1015_ (.A(_0490_),
    .B(_0470_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0497_));
 sky130_fd_sc_hd__or2_1 _1016_ (.A(_0497_),
    .B(_0495_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0498_));
 sky130_fd_sc_hd__or2_1 _1017_ (.A(\CPU.alu_inst.b[3] ),
    .B(\CPU.a_alu_in[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0499_));
 sky130_fd_sc_hd__nand2_1 _1018_ (.A(\CPU.alu_inst.b[3] ),
    .B(\CPU.a_alu_in[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0500_));
 sky130_fd_sc_hd__and3_1 _1019_ (.A(_0453_),
    .B(_0499_),
    .C(_0500_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0501_));
 sky130_fd_sc_hd__a31o_1 _1020_ (.A1(\CPU.alu_inst.b[3] ),
    .A2(\CPU.a_alu_in[3] ),
    .A3(_0366_),
    .B1(_0501_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0502_));
 sky130_fd_sc_hd__a31o_1 _1021_ (.A1(_0454_),
    .A2(_0496_),
    .A3(_0498_),
    .B1(_0502_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0503_));
 sky130_fd_sc_hd__a22o_1 _1022_ (.A1(\RAM_inst.memory[2][3] ),
    .A2(_0380_),
    .B1(_0386_),
    .B2(\RAM_inst.memory[6][3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0504_));
 sky130_fd_sc_hd__a221o_1 _1023_ (.A1(\RAM_inst.memory[14][3] ),
    .A2(_0376_),
    .B1(_0403_),
    .B2(\RAM_inst.memory[8][3] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0505_));
 sky130_fd_sc_hd__a221o_1 _1024_ (.A1(\RAM_inst.memory[1][3] ),
    .A2(_0385_),
    .B1(_0392_),
    .B2(\RAM_inst.memory[3][3] ),
    .C1(_0505_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0506_));
 sky130_fd_sc_hd__a211o_1 _1025_ (.A1(\RAM_inst.memory[10][3] ),
    .A2(_0377_),
    .B1(_0504_),
    .C1(_0506_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0507_));
 sky130_fd_sc_hd__a22o_1 _1026_ (.A1(\RAM_inst.memory[11][3] ),
    .A2(_0383_),
    .B1(_0394_),
    .B2(\RAM_inst.memory[13][3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0508_));
 sky130_fd_sc_hd__a221o_1 _1027_ (.A1(\RAM_inst.memory[15][3] ),
    .A2(_0294_),
    .B1(_0405_),
    .B2(\RAM_inst.memory[12][3] ),
    .C1(_0508_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0509_));
 sky130_fd_sc_hd__a22o_1 _1028_ (.A1(\RAM_inst.memory[5][3] ),
    .A2(_0395_),
    .B1(_0401_),
    .B2(\RAM_inst.memory[9][3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0510_));
 sky130_fd_sc_hd__a221o_1 _1029_ (.A1(\RAM_inst.memory[7][3] ),
    .A2(_0397_),
    .B1(net33),
    .B2(\RAM_inst.memory[4][3] ),
    .C1(_0510_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0511_));
 sky130_fd_sc_hd__or3_1 _1030_ (.A(_0507_),
    .B(_0509_),
    .C(_0511_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0512_));
 sky130_fd_sc_hd__or2_1 _1031_ (.A(\RAM_inst.memory[0][3] ),
    .B(_0373_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0513_));
 sky130_fd_sc_hd__a32o_1 _1032_ (.A1(_0412_),
    .A2(_0512_),
    .A3(_0513_),
    .B1(_0417_),
    .B2(\CPU.INP_inst.data_out[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0514_));
 sky130_fd_sc_hd__mux2_1 _1033_ (.A0(_0514_),
    .A1(\CPU.a_alu_in[3] ),
    .S(_0416_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0515_));
 sky130_fd_sc_hd__a221o_1 _1034_ (.A1(net31),
    .A2(_0355_),
    .B1(_0428_),
    .B2(\CPU.ir_bus_out[3] ),
    .C1(_0515_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0516_));
 sky130_fd_sc_hd__a21o_2 _1035_ (.A1(_0362_),
    .A2(_0503_),
    .B1(_0516_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0517_));
 sky130_fd_sc_hd__mux2_1 _1036_ (.A0(_0372_),
    .A1(_0517_),
    .S(_0432_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0518_));
 sky130_fd_sc_hd__clkbuf_1 _1037_ (.A(_0518_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0025_));
 sky130_fd_sc_hd__a31o_1 _1038_ (.A1(_0273_),
    .A2(_0285_),
    .A3(_0339_),
    .B1(_0336_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0026_));
 sky130_fd_sc_hd__or4_1 _1039_ (.A(\CPU.alu_inst.b[0] ),
    .B(\CPU.alu_inst.b[1] ),
    .C(\CPU.alu_inst.b[2] ),
    .D(\CPU.alu_inst.b[3] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0519_));
 sky130_fd_sc_hd__or3_1 _1040_ (.A(\CPU.alu_inst.b[4] ),
    .B(\CPU.alu_inst.b[5] ),
    .C(_0519_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0520_));
 sky130_fd_sc_hd__o31a_1 _1041_ (.A1(\CPU.alu_inst.b[6] ),
    .A2(\CPU.alu_inst.b[7] ),
    .A3(_0520_),
    .B1(_0466_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0521_));
 sky130_fd_sc_hd__o21ai_1 _1042_ (.A1(\CPU.alu_inst.b[6] ),
    .A2(_0520_),
    .B1(_0466_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0522_));
 sky130_fd_sc_hd__xnor2_1 _1043_ (.A(\CPU.alu_inst.b[7] ),
    .B(_0522_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0523_));
 sky130_fd_sc_hd__nand2_1 _1044_ (.A(_0466_),
    .B(_0520_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0524_));
 sky130_fd_sc_hd__xor2_1 _1045_ (.A(\CPU.alu_inst.b[6] ),
    .B(_0524_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0525_));
 sky130_fd_sc_hd__nand2_1 _1046_ (.A(\CPU.a_alu_in[6] ),
    .B(_0525_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0526_));
 sky130_fd_sc_hd__nand2_1 _1047_ (.A(_0466_),
    .B(_0519_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0527_));
 sky130_fd_sc_hd__xor2_1 _1048_ (.A(\CPU.alu_inst.b[4] ),
    .B(_0527_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0528_));
 sky130_fd_sc_hd__nand2_1 _1049_ (.A(\CPU.a_alu_in[4] ),
    .B(_0528_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0529_));
 sky130_fd_sc_hd__o21a_1 _1050_ (.A1(\CPU.alu_inst.b[4] ),
    .A2(_0519_),
    .B1(_0466_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0530_));
 sky130_fd_sc_hd__xnor2_1 _1051_ (.A(\CPU.alu_inst.b[5] ),
    .B(_0530_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0531_));
 sky130_fd_sc_hd__nand2_1 _1052_ (.A(\CPU.a_alu_in[5] ),
    .B(_0531_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0532_));
 sky130_fd_sc_hd__nand2_1 _1053_ (.A(_0529_),
    .B(_0532_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0533_));
 sky130_fd_sc_hd__inv_2 _1054_ (.A(_0533_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0534_));
 sky130_fd_sc_hd__or2_1 _1055_ (.A(\CPU.a_alu_in[4] ),
    .B(_0528_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0535_));
 sky130_fd_sc_hd__and2_1 _1056_ (.A(_0529_),
    .B(_0535_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0536_));
 sky130_fd_sc_hd__inv_2 _1057_ (.A(_0536_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0537_));
 sky130_fd_sc_hd__a21o_1 _1058_ (.A1(_0493_),
    .A2(_0496_),
    .B1(_0537_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0538_));
 sky130_fd_sc_hd__or2_1 _1059_ (.A(\CPU.a_alu_in[6] ),
    .B(_0525_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0539_));
 sky130_fd_sc_hd__and2_1 _1060_ (.A(_0526_),
    .B(_0539_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0540_));
 sky130_fd_sc_hd__inv_2 _1061_ (.A(_0540_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0541_));
 sky130_fd_sc_hd__or2_1 _1062_ (.A(\CPU.a_alu_in[5] ),
    .B(_0531_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0542_));
 sky130_fd_sc_hd__inv_2 _1063_ (.A(_0542_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0543_));
 sky130_fd_sc_hd__a211o_1 _1064_ (.A1(_0534_),
    .A2(_0538_),
    .B1(_0541_),
    .C1(_0543_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0544_));
 sky130_fd_sc_hd__xnor2_1 _1065_ (.A(\CPU.a_alu_in[7] ),
    .B(_0523_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0545_));
 sky130_fd_sc_hd__a21boi_1 _1066_ (.A1(_0526_),
    .A2(_0544_),
    .B1_N(_0545_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0546_));
 sky130_fd_sc_hd__o21ba_1 _1067_ (.A1(_0324_),
    .A2(_0523_),
    .B1_N(_0546_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0547_));
 sky130_fd_sc_hd__nand2_1 _1068_ (.A(_0521_),
    .B(_0547_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0548_));
 sky130_fd_sc_hd__o211a_1 _1069_ (.A1(_0521_),
    .A2(_0547_),
    .B1(_0362_),
    .C1(_0454_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0549_));
 sky130_fd_sc_hd__a22o_1 _1070_ (.A1(\CPU.cout ),
    .A2(_0444_),
    .B1(_0548_),
    .B2(_0549_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0027_));
 sky130_fd_sc_hd__mux2_1 _1071_ (.A0(_0273_),
    .A1(_0290_),
    .S(_0425_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0550_));
 sky130_fd_sc_hd__nor2_1 _1072_ (.A(_0447_),
    .B(_0446_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0551_));
 sky130_fd_sc_hd__a221o_4 _1073_ (.A1(_0356_),
    .A2(_0359_),
    .B1(_0550_),
    .B2(_0284_),
    .C1(_0551_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0552_));
 sky130_fd_sc_hd__mux2_1 _1074_ (.A0(\CPU.a_alu_in[0] ),
    .A1(_0430_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0553_));
 sky130_fd_sc_hd__clkbuf_1 _1075_ (.A(_0553_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0028_));
 sky130_fd_sc_hd__mux2_1 _1076_ (.A0(\CPU.a_alu_in[1] ),
    .A1(_0462_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0554_));
 sky130_fd_sc_hd__clkbuf_1 _1077_ (.A(_0554_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0029_));
 sky130_fd_sc_hd__mux2_1 _1078_ (.A0(\CPU.a_alu_in[2] ),
    .A1(_0488_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0555_));
 sky130_fd_sc_hd__clkbuf_1 _1079_ (.A(_0555_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0030_));
 sky130_fd_sc_hd__mux2_1 _1080_ (.A0(\CPU.a_alu_in[3] ),
    .A1(_0517_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0556_));
 sky130_fd_sc_hd__clkbuf_1 _1081_ (.A(_0556_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0031_));
 sky130_fd_sc_hd__a22o_1 _1082_ (.A1(\RAM_inst.memory[10][4] ),
    .A2(_0377_),
    .B1(_0380_),
    .B2(\RAM_inst.memory[2][4] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0557_));
 sky130_fd_sc_hd__a221o_1 _1083_ (.A1(\RAM_inst.memory[14][4] ),
    .A2(_0376_),
    .B1(_0401_),
    .B2(\RAM_inst.memory[9][4] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0558_));
 sky130_fd_sc_hd__a221o_1 _1084_ (.A1(\RAM_inst.memory[11][4] ),
    .A2(_0383_),
    .B1(_0405_),
    .B2(\RAM_inst.memory[12][4] ),
    .C1(_0558_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0559_));
 sky130_fd_sc_hd__a211o_1 _1085_ (.A1(\RAM_inst.memory[6][4] ),
    .A2(_0386_),
    .B1(_0557_),
    .C1(_0559_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0560_));
 sky130_fd_sc_hd__a22o_1 _1086_ (.A1(\RAM_inst.memory[15][4] ),
    .A2(_0294_),
    .B1(_0397_),
    .B2(\RAM_inst.memory[7][4] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0561_));
 sky130_fd_sc_hd__a221o_1 _1087_ (.A1(\RAM_inst.memory[1][4] ),
    .A2(_0385_),
    .B1(_0403_),
    .B2(\RAM_inst.memory[8][4] ),
    .C1(_0561_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0562_));
 sky130_fd_sc_hd__a22o_1 _1088_ (.A1(\RAM_inst.memory[5][4] ),
    .A2(_0395_),
    .B1(_0394_),
    .B2(\RAM_inst.memory[13][4] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0563_));
 sky130_fd_sc_hd__a221o_1 _1089_ (.A1(\RAM_inst.memory[3][4] ),
    .A2(_0392_),
    .B1(net32),
    .B2(\RAM_inst.memory[4][4] ),
    .C1(_0563_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0564_));
 sky130_fd_sc_hd__or3_1 _1090_ (.A(_0560_),
    .B(_0562_),
    .C(_0564_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0565_));
 sky130_fd_sc_hd__or2_1 _1091_ (.A(\RAM_inst.memory[0][4] ),
    .B(_0373_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0566_));
 sky130_fd_sc_hd__a32o_1 _1092_ (.A1(_0412_),
    .A2(_0565_),
    .A3(_0566_),
    .B1(_0417_),
    .B2(\CPU.INP_inst.data_out[4] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0567_));
 sky130_fd_sc_hd__mux2_1 _1093_ (.A0(_0567_),
    .A1(\CPU.a_alu_in[4] ),
    .S(_0416_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0568_));
 sky130_fd_sc_hd__nand3_1 _1094_ (.A(_0493_),
    .B(_0496_),
    .C(_0537_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0569_));
 sky130_fd_sc_hd__nand2_1 _1095_ (.A(\CPU.alu_inst.b[4] ),
    .B(\CPU.a_alu_in[4] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0570_));
 sky130_fd_sc_hd__or2_1 _1096_ (.A(\CPU.alu_inst.b[4] ),
    .B(\CPU.a_alu_in[4] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0571_));
 sky130_fd_sc_hd__and3_1 _1097_ (.A(_0453_),
    .B(_0570_),
    .C(_0571_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0572_));
 sky130_fd_sc_hd__a31o_1 _1098_ (.A1(\CPU.alu_inst.b[4] ),
    .A2(\CPU.a_alu_in[4] ),
    .A3(_0366_),
    .B1(_0572_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0573_));
 sky130_fd_sc_hd__a31o_1 _1099_ (.A1(_0454_),
    .A2(_0538_),
    .A3(_0569_),
    .B1(_0573_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0574_));
 sky130_fd_sc_hd__mux2_1 _1100_ (.A0(_0568_),
    .A1(_0574_),
    .S(_0362_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0575_));
 sky130_fd_sc_hd__mux2_1 _1101_ (.A0(\CPU.a_alu_in[4] ),
    .A1(_0575_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0576_));
 sky130_fd_sc_hd__clkbuf_1 _1102_ (.A(_0576_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0032_));
 sky130_fd_sc_hd__nand2_1 _1103_ (.A(_0542_),
    .B(_0532_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0577_));
 sky130_fd_sc_hd__a21oi_1 _1104_ (.A1(_0529_),
    .A2(_0538_),
    .B1(_0577_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0578_));
 sky130_fd_sc_hd__or2_1 _1105_ (.A(_0366_),
    .B(_0453_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0579_));
 sky130_fd_sc_hd__a31o_1 _1106_ (.A1(_0529_),
    .A2(_0538_),
    .A3(_0577_),
    .B1(_0579_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0580_));
 sky130_fd_sc_hd__nor2_1 _1107_ (.A(_0578_),
    .B(_0580_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0581_));
 sky130_fd_sc_hd__or2_1 _1108_ (.A(\CPU.alu_inst.b[5] ),
    .B(\CPU.a_alu_in[5] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0582_));
 sky130_fd_sc_hd__nand2_1 _1109_ (.A(\CPU.alu_inst.b[5] ),
    .B(\CPU.a_alu_in[5] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0583_));
 sky130_fd_sc_hd__and3_1 _1110_ (.A(_0453_),
    .B(_0582_),
    .C(_0583_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0584_));
 sky130_fd_sc_hd__a311o_1 _1111_ (.A1(\CPU.alu_inst.b[5] ),
    .A2(\CPU.a_alu_in[5] ),
    .A3(_0366_),
    .B1(_0581_),
    .C1(_0584_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0585_));
 sky130_fd_sc_hd__a22o_1 _1112_ (.A1(\RAM_inst.memory[2][5] ),
    .A2(_0380_),
    .B1(_0386_),
    .B2(\RAM_inst.memory[6][5] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0586_));
 sky130_fd_sc_hd__a221o_1 _1113_ (.A1(\RAM_inst.memory[10][5] ),
    .A2(_0377_),
    .B1(_0383_),
    .B2(\RAM_inst.memory[11][5] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0587_));
 sky130_fd_sc_hd__a221o_1 _1114_ (.A1(\RAM_inst.memory[5][5] ),
    .A2(_0395_),
    .B1(_0397_),
    .B2(\RAM_inst.memory[7][5] ),
    .C1(_0587_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0588_));
 sky130_fd_sc_hd__a211o_1 _1115_ (.A1(\RAM_inst.memory[14][5] ),
    .A2(_0376_),
    .B1(_0586_),
    .C1(_0588_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0589_));
 sky130_fd_sc_hd__a22o_1 _1116_ (.A1(\RAM_inst.memory[13][5] ),
    .A2(_0394_),
    .B1(net32),
    .B2(\RAM_inst.memory[4][5] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0590_));
 sky130_fd_sc_hd__a221o_1 _1117_ (.A1(\RAM_inst.memory[15][5] ),
    .A2(_0294_),
    .B1(_0385_),
    .B2(\RAM_inst.memory[1][5] ),
    .C1(_0590_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0591_));
 sky130_fd_sc_hd__a22o_1 _1118_ (.A1(\RAM_inst.memory[12][5] ),
    .A2(_0405_),
    .B1(_0401_),
    .B2(\RAM_inst.memory[9][5] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0592_));
 sky130_fd_sc_hd__a221o_1 _1119_ (.A1(\RAM_inst.memory[3][5] ),
    .A2(_0392_),
    .B1(_0403_),
    .B2(\RAM_inst.memory[8][5] ),
    .C1(_0592_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0593_));
 sky130_fd_sc_hd__or3_1 _1120_ (.A(_0589_),
    .B(_0591_),
    .C(_0593_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0594_));
 sky130_fd_sc_hd__o211a_1 _1121_ (.A1(\RAM_inst.memory[0][5] ),
    .A2(_0373_),
    .B1(_0412_),
    .C1(_0594_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0595_));
 sky130_fd_sc_hd__a221o_1 _1122_ (.A1(\CPU.a_alu_in[5] ),
    .A2(_0416_),
    .B1(_0417_),
    .B2(\CPU.INP_inst.data_out[5] ),
    .C1(_0362_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0596_));
 sky130_fd_sc_hd__o22a_1 _1123_ (.A1(_0444_),
    .A2(_0585_),
    .B1(_0595_),
    .B2(_0596_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0597_));
 sky130_fd_sc_hd__mux2_1 _1124_ (.A0(\CPU.a_alu_in[5] ),
    .A1(_0597_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0598_));
 sky130_fd_sc_hd__clkbuf_1 _1125_ (.A(_0598_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0033_));
 sky130_fd_sc_hd__a21o_1 _1126_ (.A1(_0534_),
    .A2(_0538_),
    .B1(_0543_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0599_));
 sky130_fd_sc_hd__nand2_1 _1127_ (.A(_0454_),
    .B(_0544_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0600_));
 sky130_fd_sc_hd__a21oi_1 _1128_ (.A1(_0541_),
    .A2(_0599_),
    .B1(_0600_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0601_));
 sky130_fd_sc_hd__or2_1 _1129_ (.A(\CPU.alu_inst.b[6] ),
    .B(\CPU.a_alu_in[6] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0602_));
 sky130_fd_sc_hd__nand2_1 _1130_ (.A(\CPU.alu_inst.b[6] ),
    .B(\CPU.a_alu_in[6] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0603_));
 sky130_fd_sc_hd__and3_1 _1131_ (.A(_0453_),
    .B(_0602_),
    .C(_0603_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0604_));
 sky130_fd_sc_hd__a31o_1 _1132_ (.A1(\CPU.alu_inst.b[6] ),
    .A2(\CPU.a_alu_in[6] ),
    .A3(_0366_),
    .B1(_0604_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0605_));
 sky130_fd_sc_hd__a22o_1 _1133_ (.A1(\RAM_inst.memory[2][6] ),
    .A2(_0380_),
    .B1(_0386_),
    .B2(\RAM_inst.memory[6][6] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0606_));
 sky130_fd_sc_hd__a221o_1 _1134_ (.A1(\RAM_inst.memory[10][6] ),
    .A2(_0377_),
    .B1(_0383_),
    .B2(\RAM_inst.memory[11][6] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0607_));
 sky130_fd_sc_hd__a221o_1 _1135_ (.A1(\RAM_inst.memory[5][6] ),
    .A2(_0395_),
    .B1(_0397_),
    .B2(\RAM_inst.memory[7][6] ),
    .C1(_0607_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0608_));
 sky130_fd_sc_hd__a211o_1 _1136_ (.A1(\RAM_inst.memory[14][6] ),
    .A2(_0376_),
    .B1(_0606_),
    .C1(_0608_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0609_));
 sky130_fd_sc_hd__a22o_1 _1137_ (.A1(\RAM_inst.memory[13][6] ),
    .A2(_0394_),
    .B1(net32),
    .B2(\RAM_inst.memory[4][6] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0610_));
 sky130_fd_sc_hd__a221o_1 _1138_ (.A1(\RAM_inst.memory[15][6] ),
    .A2(_0294_),
    .B1(_0385_),
    .B2(\RAM_inst.memory[1][6] ),
    .C1(_0610_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0611_));
 sky130_fd_sc_hd__a22o_1 _1139_ (.A1(\RAM_inst.memory[12][6] ),
    .A2(_0405_),
    .B1(_0401_),
    .B2(\RAM_inst.memory[9][6] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0612_));
 sky130_fd_sc_hd__a221o_1 _1140_ (.A1(\RAM_inst.memory[3][6] ),
    .A2(_0392_),
    .B1(_0403_),
    .B2(\RAM_inst.memory[8][6] ),
    .C1(_0612_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0613_));
 sky130_fd_sc_hd__or3_1 _1141_ (.A(_0609_),
    .B(_0611_),
    .C(_0613_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0614_));
 sky130_fd_sc_hd__o211a_1 _1142_ (.A1(\RAM_inst.memory[0][6] ),
    .A2(_0373_),
    .B1(_0412_),
    .C1(_0614_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0615_));
 sky130_fd_sc_hd__a221o_1 _1143_ (.A1(\CPU.a_alu_in[6] ),
    .A2(_0416_),
    .B1(_0417_),
    .B2(\CPU.INP_inst.data_out[6] ),
    .C1(_0362_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0616_));
 sky130_fd_sc_hd__or2_1 _1144_ (.A(_0615_),
    .B(_0616_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0617_));
 sky130_fd_sc_hd__o31a_1 _1145_ (.A1(_0444_),
    .A2(_0601_),
    .A3(_0605_),
    .B1(_0617_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0618_));
 sky130_fd_sc_hd__mux2_1 _1146_ (.A0(\CPU.a_alu_in[6] ),
    .A1(_0618_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0619_));
 sky130_fd_sc_hd__clkbuf_1 _1147_ (.A(_0619_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0034_));
 sky130_fd_sc_hd__and3b_1 _1148_ (.A_N(_0545_),
    .B(_0526_),
    .C(_0544_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0620_));
 sky130_fd_sc_hd__nor3_1 _1149_ (.A(_0579_),
    .B(_0546_),
    .C(_0620_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0621_));
 sky130_fd_sc_hd__or2_1 _1150_ (.A(\CPU.alu_inst.b[7] ),
    .B(\CPU.a_alu_in[7] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0622_));
 sky130_fd_sc_hd__nand2_1 _1151_ (.A(\CPU.alu_inst.b[7] ),
    .B(\CPU.a_alu_in[7] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0623_));
 sky130_fd_sc_hd__and3_1 _1152_ (.A(_0453_),
    .B(_0622_),
    .C(_0623_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0624_));
 sky130_fd_sc_hd__a31o_1 _1153_ (.A1(\CPU.alu_inst.b[7] ),
    .A2(\CPU.a_alu_in[7] ),
    .A3(_0366_),
    .B1(_0624_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0625_));
 sky130_fd_sc_hd__a22o_1 _1154_ (.A1(\RAM_inst.memory[2][7] ),
    .A2(_0380_),
    .B1(_0386_),
    .B2(\RAM_inst.memory[6][7] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0626_));
 sky130_fd_sc_hd__a221o_1 _1155_ (.A1(\RAM_inst.memory[10][7] ),
    .A2(_0377_),
    .B1(_0383_),
    .B2(\RAM_inst.memory[11][7] ),
    .C1(_0388_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0627_));
 sky130_fd_sc_hd__a221o_1 _1156_ (.A1(\RAM_inst.memory[5][7] ),
    .A2(_0395_),
    .B1(_0397_),
    .B2(\RAM_inst.memory[7][7] ),
    .C1(_0627_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0628_));
 sky130_fd_sc_hd__a211o_1 _1157_ (.A1(\RAM_inst.memory[14][7] ),
    .A2(_0376_),
    .B1(_0626_),
    .C1(_0628_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0629_));
 sky130_fd_sc_hd__a22o_1 _1158_ (.A1(\RAM_inst.memory[13][7] ),
    .A2(_0394_),
    .B1(net32),
    .B2(\RAM_inst.memory[4][7] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0630_));
 sky130_fd_sc_hd__a221o_1 _1159_ (.A1(\RAM_inst.memory[15][7] ),
    .A2(_0294_),
    .B1(_0385_),
    .B2(\RAM_inst.memory[1][7] ),
    .C1(_0630_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0631_));
 sky130_fd_sc_hd__a22o_1 _1160_ (.A1(\RAM_inst.memory[12][7] ),
    .A2(_0405_),
    .B1(_0401_),
    .B2(\RAM_inst.memory[9][7] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0632_));
 sky130_fd_sc_hd__a221o_1 _1161_ (.A1(\RAM_inst.memory[3][7] ),
    .A2(_0392_),
    .B1(_0403_),
    .B2(\RAM_inst.memory[8][7] ),
    .C1(_0632_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0633_));
 sky130_fd_sc_hd__or3_1 _1162_ (.A(_0629_),
    .B(_0631_),
    .C(_0633_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0634_));
 sky130_fd_sc_hd__o211a_1 _1163_ (.A1(\RAM_inst.memory[0][7] ),
    .A2(_0373_),
    .B1(_0412_),
    .C1(_0634_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0635_));
 sky130_fd_sc_hd__a221o_1 _1164_ (.A1(\CPU.a_alu_in[7] ),
    .A2(_0416_),
    .B1(_0417_),
    .B2(\CPU.INP_inst.data_out[7] ),
    .C1(_0362_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0636_));
 sky130_fd_sc_hd__or2_1 _1165_ (.A(_0635_),
    .B(_0636_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0637_));
 sky130_fd_sc_hd__o31a_1 _1166_ (.A1(_0444_),
    .A2(_0621_),
    .A3(_0625_),
    .B1(_0637_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0638_));
 sky130_fd_sc_hd__mux2_1 _1167_ (.A0(\CPU.a_alu_in[7] ),
    .A1(_0638_),
    .S(_0552_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0639_));
 sky130_fd_sc_hd__clkbuf_1 _1168_ (.A(_0639_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0035_));
 sky130_fd_sc_hd__or3b_1 _1169_ (.A(_0268_),
    .B(_0267_),
    .C_N(\CPU.cu_inst.opcode[1] ),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0640_));
 sky130_fd_sc_hd__a21oi_2 _1170_ (.A1(_0422_),
    .A2(_0640_),
    .B1(_0427_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0641_));
 sky130_fd_sc_hd__inv_2 _1171_ (.A(net28),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0642_));
 sky130_fd_sc_hd__or3b_1 _1172_ (.A(_0271_),
    .B(_0270_),
    .C_N(_0272_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0643_));
 sky130_fd_sc_hd__nor2_1 _1173_ (.A(_0642_),
    .B(_0643_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0644_));
 sky130_fd_sc_hd__and2_1 _1174_ (.A(_0642_),
    .B(_0643_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0645_));
 sky130_fd_sc_hd__or3_1 _1175_ (.A(_0641_),
    .B(_0644_),
    .C(_0645_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0646_));
 sky130_fd_sc_hd__a21bo_1 _1176_ (.A1(_0430_),
    .A2(_0641_),
    .B1_N(_0646_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0036_));
 sky130_fd_sc_hd__or2_1 _1177_ (.A(net29),
    .B(_0644_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0647_));
 sky130_fd_sc_hd__a21oi_1 _1178_ (.A1(net29),
    .A2(_0644_),
    .B1(_0641_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0648_));
 sky130_fd_sc_hd__a22o_1 _1179_ (.A1(_0462_),
    .A2(_0641_),
    .B1(_0647_),
    .B2(_0648_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0037_));
 sky130_fd_sc_hd__and3_1 _1180_ (.A(net29),
    .B(net30),
    .C(_0644_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0649_));
 sky130_fd_sc_hd__a21oi_1 _1181_ (.A1(net29),
    .A2(_0644_),
    .B1(net30),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0650_));
 sky130_fd_sc_hd__or3_1 _1182_ (.A(_0641_),
    .B(_0649_),
    .C(_0650_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0651_));
 sky130_fd_sc_hd__a21bo_1 _1183_ (.A1(_0488_),
    .A2(_0641_),
    .B1_N(_0651_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0038_));
 sky130_fd_sc_hd__xor2_1 _1184_ (.A(net31),
    .B(_0649_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0652_));
 sky130_fd_sc_hd__mux2_1 _1185_ (.A0(_0652_),
    .A1(_0517_),
    .S(_0641_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0653_));
 sky130_fd_sc_hd__clkbuf_1 _1186_ (.A(_0653_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0039_));
 sky130_fd_sc_hd__or2_1 _1187_ (.A(_0601_),
    .B(_0605_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0654_));
 sky130_fd_sc_hd__or2_1 _1188_ (.A(_0621_),
    .B(_0625_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0655_));
 sky130_fd_sc_hd__and4_1 _1189_ (.A(_0362_),
    .B(_0369_),
    .C(_0459_),
    .D(_0474_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0656_));
 sky130_fd_sc_hd__or4b_1 _1190_ (.A(_0503_),
    .B(_0574_),
    .C(_0585_),
    .D_N(_0656_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0657_));
 sky130_fd_sc_hd__o32ai_1 _1191_ (.A1(_0654_),
    .A2(_0655_),
    .A3(_0657_),
    .B1(_0362_),
    .B2(_0421_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0040_));
 sky130_fd_sc_hd__mux2_1 _1192_ (.A0(_0430_),
    .A1(\CPU.ir_bus_out[0] ),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0658_));
 sky130_fd_sc_hd__clkbuf_1 _1193_ (.A(_0658_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0041_));
 sky130_fd_sc_hd__mux2_1 _1194_ (.A0(_0462_),
    .A1(\CPU.ir_bus_out[1] ),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0659_));
 sky130_fd_sc_hd__clkbuf_1 _1195_ (.A(_0659_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0042_));
 sky130_fd_sc_hd__mux2_1 _1196_ (.A0(_0488_),
    .A1(\CPU.ir_bus_out[2] ),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0660_));
 sky130_fd_sc_hd__clkbuf_1 _1197_ (.A(_0660_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0043_));
 sky130_fd_sc_hd__mux2_1 _1198_ (.A0(_0517_),
    .A1(\CPU.ir_bus_out[3] ),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0661_));
 sky130_fd_sc_hd__clkbuf_1 _1199_ (.A(_0661_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0044_));
 sky130_fd_sc_hd__mux2_1 _1200_ (.A0(_0575_),
    .A1(\CPU.cu_inst.opcode[0] ),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0662_));
 sky130_fd_sc_hd__clkbuf_1 _1201_ (.A(_0662_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0045_));
 sky130_fd_sc_hd__mux2_1 _1202_ (.A0(_0597_),
    .A1(\CPU.cu_inst.opcode[1] ),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0663_));
 sky130_fd_sc_hd__clkbuf_1 _1203_ (.A(_0663_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0046_));
 sky130_fd_sc_hd__mux2_1 _1204_ (.A0(_0618_),
    .A1(\CPU.cu_inst.opcode[2] ),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0664_));
 sky130_fd_sc_hd__clkbuf_1 _1205_ (.A(_0664_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0047_));
 sky130_fd_sc_hd__mux2_1 _1206_ (.A0(_0638_),
    .A1(_0268_),
    .S(_0411_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0665_));
 sky130_fd_sc_hd__clkbuf_1 _1207_ (.A(_0665_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0048_));
 sky130_fd_sc_hd__mux2_1 _1208_ (.A0(_0430_),
    .A1(net20),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0666_));
 sky130_fd_sc_hd__clkbuf_1 _1209_ (.A(_0666_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0049_));
 sky130_fd_sc_hd__mux2_1 _1210_ (.A0(_0462_),
    .A1(net21),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0667_));
 sky130_fd_sc_hd__clkbuf_1 _1211_ (.A(_0667_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0050_));
 sky130_fd_sc_hd__mux2_1 _1212_ (.A0(_0488_),
    .A1(net22),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0668_));
 sky130_fd_sc_hd__clkbuf_1 _1213_ (.A(_0668_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0051_));
 sky130_fd_sc_hd__mux2_1 _1214_ (.A0(_0517_),
    .A1(net23),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0669_));
 sky130_fd_sc_hd__clkbuf_1 _1215_ (.A(_0669_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0052_));
 sky130_fd_sc_hd__mux2_1 _1216_ (.A0(_0575_),
    .A1(net24),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0670_));
 sky130_fd_sc_hd__clkbuf_1 _1217_ (.A(_0670_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0053_));
 sky130_fd_sc_hd__mux2_1 _1218_ (.A0(_0597_),
    .A1(net25),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0671_));
 sky130_fd_sc_hd__clkbuf_1 _1219_ (.A(_0671_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0054_));
 sky130_fd_sc_hd__mux2_1 _1220_ (.A0(_0618_),
    .A1(net26),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0672_));
 sky130_fd_sc_hd__clkbuf_1 _1221_ (.A(_0672_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0055_));
 sky130_fd_sc_hd__mux2_1 _1222_ (.A0(_0638_),
    .A1(net27),
    .S(_0415_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0673_));
 sky130_fd_sc_hd__clkbuf_1 _1223_ (.A(_0673_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0056_));
 sky130_fd_sc_hd__or3b_2 _1224_ (.A(net14),
    .B(_0279_),
    .C_N(net15),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0674_));
 sky130_fd_sc_hd__nor2_1 _1225_ (.A(_0295_),
    .B(_0674_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0675_));
 sky130_fd_sc_hd__a31o_4 _1226_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0376_),
    .B1(_0675_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0676_));
 sky130_fd_sc_hd__mux2_1 _1227_ (.A0(\RAM_inst.memory[14][0] ),
    .A1(_0282_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0677_));
 sky130_fd_sc_hd__clkbuf_1 _1228_ (.A(_0677_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0057_));
 sky130_fd_sc_hd__mux2_1 _1229_ (.A0(\RAM_inst.memory[14][1] ),
    .A1(_0302_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0678_));
 sky130_fd_sc_hd__clkbuf_1 _1230_ (.A(_0678_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0058_));
 sky130_fd_sc_hd__mux2_1 _1231_ (.A0(\RAM_inst.memory[14][2] ),
    .A1(_0306_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0679_));
 sky130_fd_sc_hd__clkbuf_1 _1232_ (.A(_0679_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0059_));
 sky130_fd_sc_hd__mux2_1 _1233_ (.A0(\RAM_inst.memory[14][3] ),
    .A1(_0310_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0680_));
 sky130_fd_sc_hd__clkbuf_1 _1234_ (.A(_0680_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0060_));
 sky130_fd_sc_hd__mux2_1 _1235_ (.A0(\RAM_inst.memory[14][4] ),
    .A1(_0314_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0681_));
 sky130_fd_sc_hd__clkbuf_1 _1236_ (.A(_0681_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0061_));
 sky130_fd_sc_hd__mux2_1 _1237_ (.A0(\RAM_inst.memory[14][5] ),
    .A1(_0318_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0682_));
 sky130_fd_sc_hd__clkbuf_1 _1238_ (.A(_0682_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0062_));
 sky130_fd_sc_hd__mux2_1 _1239_ (.A0(\RAM_inst.memory[14][6] ),
    .A1(_0322_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0683_));
 sky130_fd_sc_hd__clkbuf_1 _1240_ (.A(_0683_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0063_));
 sky130_fd_sc_hd__mux2_1 _1241_ (.A0(\RAM_inst.memory[14][7] ),
    .A1(_0327_),
    .S(_0676_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0684_));
 sky130_fd_sc_hd__clkbuf_1 _1242_ (.A(_0684_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0064_));
 sky130_fd_sc_hd__or3b_2 _1243_ (.A(_0279_),
    .B(net15),
    .C_N(net14),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0685_));
 sky130_fd_sc_hd__nor2_1 _1244_ (.A(_0295_),
    .B(_0685_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0686_));
 sky130_fd_sc_hd__a31o_4 _1245_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0394_),
    .B1(_0686_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0687_));
 sky130_fd_sc_hd__mux2_1 _1246_ (.A0(\RAM_inst.memory[13][0] ),
    .A1(_0282_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0688_));
 sky130_fd_sc_hd__clkbuf_1 _1247_ (.A(_0688_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0065_));
 sky130_fd_sc_hd__mux2_1 _1248_ (.A0(\RAM_inst.memory[13][1] ),
    .A1(_0302_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0689_));
 sky130_fd_sc_hd__clkbuf_1 _1249_ (.A(_0689_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0066_));
 sky130_fd_sc_hd__mux2_1 _1250_ (.A0(\RAM_inst.memory[13][2] ),
    .A1(_0306_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0690_));
 sky130_fd_sc_hd__clkbuf_1 _1251_ (.A(_0690_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0067_));
 sky130_fd_sc_hd__mux2_1 _1252_ (.A0(\RAM_inst.memory[13][3] ),
    .A1(_0310_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0691_));
 sky130_fd_sc_hd__clkbuf_1 _1253_ (.A(_0691_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0068_));
 sky130_fd_sc_hd__mux2_1 _1254_ (.A0(\RAM_inst.memory[13][4] ),
    .A1(_0314_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0692_));
 sky130_fd_sc_hd__clkbuf_1 _1255_ (.A(_0692_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0069_));
 sky130_fd_sc_hd__mux2_1 _1256_ (.A0(\RAM_inst.memory[13][5] ),
    .A1(_0318_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0693_));
 sky130_fd_sc_hd__clkbuf_1 _1257_ (.A(_0693_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0070_));
 sky130_fd_sc_hd__mux2_1 _1258_ (.A0(\RAM_inst.memory[13][6] ),
    .A1(_0322_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0694_));
 sky130_fd_sc_hd__clkbuf_1 _1259_ (.A(_0694_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0071_));
 sky130_fd_sc_hd__mux2_1 _1260_ (.A0(\RAM_inst.memory[13][7] ),
    .A1(_0327_),
    .S(_0687_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0695_));
 sky130_fd_sc_hd__clkbuf_1 _1261_ (.A(_0695_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0072_));
 sky130_fd_sc_hd__or3_2 _1262_ (.A(net15),
    .B(net14),
    .C(_0279_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0696_));
 sky130_fd_sc_hd__nor2_1 _1263_ (.A(_0295_),
    .B(_0696_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0697_));
 sky130_fd_sc_hd__a31o_4 _1264_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0405_),
    .B1(_0697_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0698_));
 sky130_fd_sc_hd__mux2_1 _1265_ (.A0(\RAM_inst.memory[12][0] ),
    .A1(_0282_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0699_));
 sky130_fd_sc_hd__clkbuf_1 _1266_ (.A(_0699_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0073_));
 sky130_fd_sc_hd__mux2_1 _1267_ (.A0(\RAM_inst.memory[12][1] ),
    .A1(_0302_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0700_));
 sky130_fd_sc_hd__clkbuf_1 _1268_ (.A(_0700_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0074_));
 sky130_fd_sc_hd__mux2_1 _1269_ (.A0(\RAM_inst.memory[12][2] ),
    .A1(_0306_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0701_));
 sky130_fd_sc_hd__clkbuf_1 _1270_ (.A(_0701_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0075_));
 sky130_fd_sc_hd__mux2_1 _1271_ (.A0(\RAM_inst.memory[12][3] ),
    .A1(_0310_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0702_));
 sky130_fd_sc_hd__clkbuf_1 _1272_ (.A(_0702_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0076_));
 sky130_fd_sc_hd__mux2_1 _1273_ (.A0(\RAM_inst.memory[12][4] ),
    .A1(_0314_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0703_));
 sky130_fd_sc_hd__clkbuf_1 _1274_ (.A(_0703_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0077_));
 sky130_fd_sc_hd__mux2_1 _1275_ (.A0(\RAM_inst.memory[12][5] ),
    .A1(_0318_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0704_));
 sky130_fd_sc_hd__clkbuf_1 _1276_ (.A(_0704_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0078_));
 sky130_fd_sc_hd__mux2_1 _1277_ (.A0(\RAM_inst.memory[12][6] ),
    .A1(_0322_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0705_));
 sky130_fd_sc_hd__clkbuf_1 _1278_ (.A(_0705_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0079_));
 sky130_fd_sc_hd__mux2_1 _1279_ (.A0(\RAM_inst.memory[12][7] ),
    .A1(_0327_),
    .S(_0698_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0706_));
 sky130_fd_sc_hd__clkbuf_1 _1280_ (.A(_0706_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0080_));
 sky130_fd_sc_hd__or2b_1 _1281_ (.A(net16),
    .B_N(net17),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0707_));
 sky130_fd_sc_hd__nor2_1 _1282_ (.A(_0296_),
    .B(_0707_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0708_));
 sky130_fd_sc_hd__a31o_4 _1283_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0383_),
    .B1(_0708_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0709_));
 sky130_fd_sc_hd__mux2_1 _1284_ (.A0(\RAM_inst.memory[11][0] ),
    .A1(_0282_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0710_));
 sky130_fd_sc_hd__clkbuf_1 _1285_ (.A(_0710_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0081_));
 sky130_fd_sc_hd__mux2_1 _1286_ (.A0(\RAM_inst.memory[11][1] ),
    .A1(_0302_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0711_));
 sky130_fd_sc_hd__clkbuf_1 _1287_ (.A(_0711_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0082_));
 sky130_fd_sc_hd__mux2_1 _1288_ (.A0(\RAM_inst.memory[11][2] ),
    .A1(_0306_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0712_));
 sky130_fd_sc_hd__clkbuf_1 _1289_ (.A(_0712_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0083_));
 sky130_fd_sc_hd__mux2_1 _1290_ (.A0(\RAM_inst.memory[11][3] ),
    .A1(_0310_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0713_));
 sky130_fd_sc_hd__clkbuf_1 _1291_ (.A(_0713_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0084_));
 sky130_fd_sc_hd__mux2_1 _1292_ (.A0(\RAM_inst.memory[11][4] ),
    .A1(_0314_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0714_));
 sky130_fd_sc_hd__clkbuf_1 _1293_ (.A(_0714_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0085_));
 sky130_fd_sc_hd__mux2_1 _1294_ (.A0(\RAM_inst.memory[11][5] ),
    .A1(_0318_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0715_));
 sky130_fd_sc_hd__clkbuf_1 _1295_ (.A(_0715_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0086_));
 sky130_fd_sc_hd__mux2_1 _1296_ (.A0(\RAM_inst.memory[11][6] ),
    .A1(_0322_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0716_));
 sky130_fd_sc_hd__clkbuf_1 _1297_ (.A(_0716_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0087_));
 sky130_fd_sc_hd__mux2_1 _1298_ (.A0(\RAM_inst.memory[11][7] ),
    .A1(_0327_),
    .S(_0709_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0717_));
 sky130_fd_sc_hd__clkbuf_1 _1299_ (.A(_0717_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0088_));
 sky130_fd_sc_hd__nor2_1 _1300_ (.A(_0674_),
    .B(_0707_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0718_));
 sky130_fd_sc_hd__a31o_4 _1301_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0377_),
    .B1(_0718_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0719_));
 sky130_fd_sc_hd__mux2_1 _1302_ (.A0(\RAM_inst.memory[10][0] ),
    .A1(_0282_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0720_));
 sky130_fd_sc_hd__clkbuf_1 _1303_ (.A(_0720_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0089_));
 sky130_fd_sc_hd__mux2_1 _1304_ (.A0(\RAM_inst.memory[10][1] ),
    .A1(_0302_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0721_));
 sky130_fd_sc_hd__clkbuf_1 _1305_ (.A(_0721_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0090_));
 sky130_fd_sc_hd__mux2_1 _1306_ (.A0(\RAM_inst.memory[10][2] ),
    .A1(_0306_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0722_));
 sky130_fd_sc_hd__clkbuf_1 _1307_ (.A(_0722_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0091_));
 sky130_fd_sc_hd__mux2_1 _1308_ (.A0(\RAM_inst.memory[10][3] ),
    .A1(_0310_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0723_));
 sky130_fd_sc_hd__clkbuf_1 _1309_ (.A(_0723_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0092_));
 sky130_fd_sc_hd__mux2_1 _1310_ (.A0(\RAM_inst.memory[10][4] ),
    .A1(_0314_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0724_));
 sky130_fd_sc_hd__clkbuf_1 _1311_ (.A(_0724_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0093_));
 sky130_fd_sc_hd__mux2_1 _1312_ (.A0(\RAM_inst.memory[10][5] ),
    .A1(_0318_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0725_));
 sky130_fd_sc_hd__clkbuf_1 _1313_ (.A(_0725_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0094_));
 sky130_fd_sc_hd__mux2_1 _1314_ (.A0(\RAM_inst.memory[10][6] ),
    .A1(_0322_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0726_));
 sky130_fd_sc_hd__clkbuf_1 _1315_ (.A(_0726_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0095_));
 sky130_fd_sc_hd__mux2_1 _1316_ (.A0(\RAM_inst.memory[10][7] ),
    .A1(_0327_),
    .S(_0719_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0727_));
 sky130_fd_sc_hd__clkbuf_1 _1317_ (.A(_0727_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0096_));
 sky130_fd_sc_hd__nor2_1 _1318_ (.A(_0685_),
    .B(_0707_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0728_));
 sky130_fd_sc_hd__a31o_4 _1319_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0401_),
    .B1(_0728_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0729_));
 sky130_fd_sc_hd__mux2_1 _1320_ (.A0(\RAM_inst.memory[9][0] ),
    .A1(_0282_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0730_));
 sky130_fd_sc_hd__clkbuf_1 _1321_ (.A(_0730_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0097_));
 sky130_fd_sc_hd__mux2_1 _1322_ (.A0(\RAM_inst.memory[9][1] ),
    .A1(_0302_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0731_));
 sky130_fd_sc_hd__clkbuf_1 _1323_ (.A(_0731_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0098_));
 sky130_fd_sc_hd__mux2_1 _1324_ (.A0(\RAM_inst.memory[9][2] ),
    .A1(_0306_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0732_));
 sky130_fd_sc_hd__clkbuf_1 _1325_ (.A(_0732_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0099_));
 sky130_fd_sc_hd__mux2_1 _1326_ (.A0(\RAM_inst.memory[9][3] ),
    .A1(_0310_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0733_));
 sky130_fd_sc_hd__clkbuf_1 _1327_ (.A(_0733_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0100_));
 sky130_fd_sc_hd__mux2_1 _1328_ (.A0(\RAM_inst.memory[9][4] ),
    .A1(_0314_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0734_));
 sky130_fd_sc_hd__clkbuf_1 _1329_ (.A(_0734_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0101_));
 sky130_fd_sc_hd__mux2_1 _1330_ (.A0(\RAM_inst.memory[9][5] ),
    .A1(_0318_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0735_));
 sky130_fd_sc_hd__clkbuf_1 _1331_ (.A(_0735_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0102_));
 sky130_fd_sc_hd__mux2_1 _1332_ (.A0(\RAM_inst.memory[9][6] ),
    .A1(_0322_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0736_));
 sky130_fd_sc_hd__clkbuf_1 _1333_ (.A(_0736_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0103_));
 sky130_fd_sc_hd__mux2_1 _1334_ (.A0(\RAM_inst.memory[9][7] ),
    .A1(_0327_),
    .S(_0729_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0737_));
 sky130_fd_sc_hd__clkbuf_1 _1335_ (.A(_0737_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0104_));
 sky130_fd_sc_hd__nor2_1 _1336_ (.A(_0696_),
    .B(_0707_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0738_));
 sky130_fd_sc_hd__a31o_4 _1337_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0403_),
    .B1(_0738_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0739_));
 sky130_fd_sc_hd__mux2_1 _1338_ (.A0(\RAM_inst.memory[8][0] ),
    .A1(_0282_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0740_));
 sky130_fd_sc_hd__clkbuf_1 _1339_ (.A(_0740_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0105_));
 sky130_fd_sc_hd__mux2_1 _1340_ (.A0(\RAM_inst.memory[8][1] ),
    .A1(_0302_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0741_));
 sky130_fd_sc_hd__clkbuf_1 _1341_ (.A(_0741_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0106_));
 sky130_fd_sc_hd__mux2_1 _1342_ (.A0(\RAM_inst.memory[8][2] ),
    .A1(_0306_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0742_));
 sky130_fd_sc_hd__clkbuf_1 _1343_ (.A(_0742_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0107_));
 sky130_fd_sc_hd__mux2_1 _1344_ (.A0(\RAM_inst.memory[8][3] ),
    .A1(_0310_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0743_));
 sky130_fd_sc_hd__clkbuf_1 _1345_ (.A(_0743_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0108_));
 sky130_fd_sc_hd__mux2_1 _1346_ (.A0(\RAM_inst.memory[8][4] ),
    .A1(_0314_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0744_));
 sky130_fd_sc_hd__clkbuf_1 _1347_ (.A(_0744_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0109_));
 sky130_fd_sc_hd__mux2_1 _1348_ (.A0(\RAM_inst.memory[8][5] ),
    .A1(_0318_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0745_));
 sky130_fd_sc_hd__clkbuf_1 _1349_ (.A(_0745_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0110_));
 sky130_fd_sc_hd__mux2_1 _1350_ (.A0(\RAM_inst.memory[8][6] ),
    .A1(_0322_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0746_));
 sky130_fd_sc_hd__clkbuf_1 _1351_ (.A(_0746_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0111_));
 sky130_fd_sc_hd__mux2_1 _1352_ (.A0(\RAM_inst.memory[8][7] ),
    .A1(_0327_),
    .S(_0739_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0747_));
 sky130_fd_sc_hd__clkbuf_1 _1353_ (.A(_0747_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0112_));
 sky130_fd_sc_hd__or2b_1 _1354_ (.A(net17),
    .B_N(net16),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0748_));
 sky130_fd_sc_hd__nor2_1 _1355_ (.A(_0296_),
    .B(_0748_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0749_));
 sky130_fd_sc_hd__a31o_4 _1356_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0397_),
    .B1(_0749_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0750_));
 sky130_fd_sc_hd__mux2_1 _1357_ (.A0(\RAM_inst.memory[7][0] ),
    .A1(_0282_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0751_));
 sky130_fd_sc_hd__clkbuf_1 _1358_ (.A(_0751_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0113_));
 sky130_fd_sc_hd__mux2_1 _1359_ (.A0(\RAM_inst.memory[7][1] ),
    .A1(_0302_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0752_));
 sky130_fd_sc_hd__clkbuf_1 _1360_ (.A(_0752_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0114_));
 sky130_fd_sc_hd__mux2_1 _1361_ (.A0(\RAM_inst.memory[7][2] ),
    .A1(_0306_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0753_));
 sky130_fd_sc_hd__clkbuf_1 _1362_ (.A(_0753_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0115_));
 sky130_fd_sc_hd__mux2_1 _1363_ (.A0(\RAM_inst.memory[7][3] ),
    .A1(_0310_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0754_));
 sky130_fd_sc_hd__clkbuf_1 _1364_ (.A(_0754_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0116_));
 sky130_fd_sc_hd__mux2_1 _1365_ (.A0(\RAM_inst.memory[7][4] ),
    .A1(_0314_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0755_));
 sky130_fd_sc_hd__clkbuf_1 _1366_ (.A(_0755_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0117_));
 sky130_fd_sc_hd__mux2_1 _1367_ (.A0(\RAM_inst.memory[7][5] ),
    .A1(_0318_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0756_));
 sky130_fd_sc_hd__clkbuf_1 _1368_ (.A(_0756_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0118_));
 sky130_fd_sc_hd__mux2_1 _1369_ (.A0(\RAM_inst.memory[7][6] ),
    .A1(_0322_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0757_));
 sky130_fd_sc_hd__clkbuf_1 _1370_ (.A(_0757_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0119_));
 sky130_fd_sc_hd__mux2_1 _1371_ (.A0(\RAM_inst.memory[7][7] ),
    .A1(_0327_),
    .S(_0750_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0185_));
 sky130_fd_sc_hd__clkbuf_1 _1372_ (.A(_0185_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0120_));
 sky130_fd_sc_hd__nor2_1 _1373_ (.A(_0674_),
    .B(_0748_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0186_));
 sky130_fd_sc_hd__a31o_4 _1374_ (.A1(_0283_),
    .A2(_0292_),
    .A3(_0386_),
    .B1(_0186_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0187_));
 sky130_fd_sc_hd__mux2_1 _1375_ (.A0(\RAM_inst.memory[6][0] ),
    .A1(_0282_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0188_));
 sky130_fd_sc_hd__clkbuf_1 _1376_ (.A(_0188_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0121_));
 sky130_fd_sc_hd__mux2_1 _1377_ (.A0(\RAM_inst.memory[6][1] ),
    .A1(_0302_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0189_));
 sky130_fd_sc_hd__clkbuf_1 _1378_ (.A(_0189_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0122_));
 sky130_fd_sc_hd__mux2_1 _1379_ (.A0(\RAM_inst.memory[6][2] ),
    .A1(_0306_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0190_));
 sky130_fd_sc_hd__clkbuf_1 _1380_ (.A(_0190_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0123_));
 sky130_fd_sc_hd__mux2_1 _1381_ (.A0(\RAM_inst.memory[6][3] ),
    .A1(_0310_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0191_));
 sky130_fd_sc_hd__clkbuf_1 _1382_ (.A(_0191_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0124_));
 sky130_fd_sc_hd__mux2_1 _1383_ (.A0(\RAM_inst.memory[6][4] ),
    .A1(_0314_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0192_));
 sky130_fd_sc_hd__clkbuf_1 _1384_ (.A(_0192_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0125_));
 sky130_fd_sc_hd__mux2_1 _1385_ (.A0(\RAM_inst.memory[6][5] ),
    .A1(_0318_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0193_));
 sky130_fd_sc_hd__clkbuf_1 _1386_ (.A(_0193_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0126_));
 sky130_fd_sc_hd__mux2_1 _1387_ (.A0(\RAM_inst.memory[6][6] ),
    .A1(_0322_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0194_));
 sky130_fd_sc_hd__clkbuf_1 _1388_ (.A(_0194_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0127_));
 sky130_fd_sc_hd__mux2_1 _1389_ (.A0(\RAM_inst.memory[6][7] ),
    .A1(_0327_),
    .S(_0187_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0195_));
 sky130_fd_sc_hd__clkbuf_1 _1390_ (.A(_0195_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0128_));
 sky130_fd_sc_hd__nor2_1 _1391_ (.A(_0685_),
    .B(_0748_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0196_));
 sky130_fd_sc_hd__a31o_4 _1392_ (.A1(_0280_),
    .A2(_0291_),
    .A3(_0395_),
    .B1(_0196_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0197_));
 sky130_fd_sc_hd__mux2_1 _1393_ (.A0(\RAM_inst.memory[5][0] ),
    .A1(_0281_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0198_));
 sky130_fd_sc_hd__clkbuf_1 _1394_ (.A(_0198_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0129_));
 sky130_fd_sc_hd__mux2_1 _1395_ (.A0(\RAM_inst.memory[5][1] ),
    .A1(_0301_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0199_));
 sky130_fd_sc_hd__clkbuf_1 _1396_ (.A(_0199_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0130_));
 sky130_fd_sc_hd__mux2_1 _1397_ (.A0(\RAM_inst.memory[5][2] ),
    .A1(_0305_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0200_));
 sky130_fd_sc_hd__clkbuf_1 _1398_ (.A(_0200_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0131_));
 sky130_fd_sc_hd__mux2_1 _1399_ (.A0(\RAM_inst.memory[5][3] ),
    .A1(_0309_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0201_));
 sky130_fd_sc_hd__clkbuf_1 _1400_ (.A(_0201_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0132_));
 sky130_fd_sc_hd__mux2_1 _1401_ (.A0(\RAM_inst.memory[5][4] ),
    .A1(_0313_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0202_));
 sky130_fd_sc_hd__clkbuf_1 _1402_ (.A(_0202_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0133_));
 sky130_fd_sc_hd__mux2_1 _1403_ (.A0(\RAM_inst.memory[5][5] ),
    .A1(_0317_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0203_));
 sky130_fd_sc_hd__clkbuf_1 _1404_ (.A(_0203_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0134_));
 sky130_fd_sc_hd__mux2_1 _1405_ (.A0(\RAM_inst.memory[5][6] ),
    .A1(_0321_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0204_));
 sky130_fd_sc_hd__clkbuf_1 _1406_ (.A(_0204_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0135_));
 sky130_fd_sc_hd__mux2_1 _1407_ (.A0(\RAM_inst.memory[5][7] ),
    .A1(_0326_),
    .S(_0197_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0205_));
 sky130_fd_sc_hd__clkbuf_1 _1408_ (.A(_0205_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0136_));
 sky130_fd_sc_hd__nor2_1 _1409_ (.A(_0696_),
    .B(_0748_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0206_));
 sky130_fd_sc_hd__a31o_4 _1410_ (.A1(_0280_),
    .A2(_0291_),
    .A3(_0402_),
    .B1(_0206_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0207_));
 sky130_fd_sc_hd__mux2_1 _1411_ (.A0(\RAM_inst.memory[4][0] ),
    .A1(_0281_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0208_));
 sky130_fd_sc_hd__clkbuf_1 _1412_ (.A(_0208_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0137_));
 sky130_fd_sc_hd__mux2_1 _1413_ (.A0(\RAM_inst.memory[4][1] ),
    .A1(_0301_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0209_));
 sky130_fd_sc_hd__clkbuf_1 _1414_ (.A(_0209_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0138_));
 sky130_fd_sc_hd__mux2_1 _1415_ (.A0(\RAM_inst.memory[4][2] ),
    .A1(_0305_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0210_));
 sky130_fd_sc_hd__clkbuf_1 _1416_ (.A(_0210_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0139_));
 sky130_fd_sc_hd__mux2_1 _1417_ (.A0(\RAM_inst.memory[4][3] ),
    .A1(_0309_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0211_));
 sky130_fd_sc_hd__clkbuf_1 _1418_ (.A(_0211_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0140_));
 sky130_fd_sc_hd__mux2_1 _1419_ (.A0(\RAM_inst.memory[4][4] ),
    .A1(_0313_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0212_));
 sky130_fd_sc_hd__clkbuf_1 _1420_ (.A(_0212_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0141_));
 sky130_fd_sc_hd__mux2_1 _1421_ (.A0(\RAM_inst.memory[4][5] ),
    .A1(_0317_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0213_));
 sky130_fd_sc_hd__clkbuf_1 _1422_ (.A(_0213_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0142_));
 sky130_fd_sc_hd__mux2_1 _1423_ (.A0(\RAM_inst.memory[4][6] ),
    .A1(_0321_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0214_));
 sky130_fd_sc_hd__clkbuf_1 _1424_ (.A(_0214_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0143_));
 sky130_fd_sc_hd__mux2_1 _1425_ (.A0(\RAM_inst.memory[4][7] ),
    .A1(_0326_),
    .S(_0207_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0215_));
 sky130_fd_sc_hd__clkbuf_1 _1426_ (.A(_0215_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0144_));
 sky130_fd_sc_hd__or2_1 _1427_ (.A(net16),
    .B(net17),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0216_));
 sky130_fd_sc_hd__nor2_1 _1428_ (.A(_0296_),
    .B(_0216_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0217_));
 sky130_fd_sc_hd__a31o_4 _1429_ (.A1(_0280_),
    .A2(_0291_),
    .A3(_0392_),
    .B1(_0217_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0218_));
 sky130_fd_sc_hd__mux2_1 _1430_ (.A0(\RAM_inst.memory[3][0] ),
    .A1(_0281_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0219_));
 sky130_fd_sc_hd__clkbuf_1 _1431_ (.A(_0219_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0145_));
 sky130_fd_sc_hd__mux2_1 _1432_ (.A0(\RAM_inst.memory[3][1] ),
    .A1(_0301_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0220_));
 sky130_fd_sc_hd__clkbuf_1 _1433_ (.A(_0220_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0146_));
 sky130_fd_sc_hd__mux2_1 _1434_ (.A0(\RAM_inst.memory[3][2] ),
    .A1(_0305_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0221_));
 sky130_fd_sc_hd__clkbuf_1 _1435_ (.A(_0221_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0147_));
 sky130_fd_sc_hd__mux2_1 _1436_ (.A0(\RAM_inst.memory[3][3] ),
    .A1(_0309_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0222_));
 sky130_fd_sc_hd__clkbuf_1 _1437_ (.A(_0222_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0148_));
 sky130_fd_sc_hd__mux2_1 _1438_ (.A0(\RAM_inst.memory[3][4] ),
    .A1(_0313_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0223_));
 sky130_fd_sc_hd__clkbuf_1 _1439_ (.A(_0223_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0149_));
 sky130_fd_sc_hd__mux2_1 _1440_ (.A0(\RAM_inst.memory[3][5] ),
    .A1(_0317_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0224_));
 sky130_fd_sc_hd__clkbuf_1 _1441_ (.A(_0224_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0150_));
 sky130_fd_sc_hd__mux2_1 _1442_ (.A0(\RAM_inst.memory[3][6] ),
    .A1(_0321_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0225_));
 sky130_fd_sc_hd__clkbuf_1 _1443_ (.A(_0225_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0151_));
 sky130_fd_sc_hd__mux2_1 _1444_ (.A0(\RAM_inst.memory[3][7] ),
    .A1(_0326_),
    .S(_0218_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0226_));
 sky130_fd_sc_hd__clkbuf_1 _1445_ (.A(_0226_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0152_));
 sky130_fd_sc_hd__nor2_1 _1446_ (.A(_0674_),
    .B(_0216_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0227_));
 sky130_fd_sc_hd__a31o_4 _1447_ (.A1(_0280_),
    .A2(_0291_),
    .A3(_0380_),
    .B1(_0227_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0228_));
 sky130_fd_sc_hd__mux2_1 _1448_ (.A0(\RAM_inst.memory[2][0] ),
    .A1(_0281_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0229_));
 sky130_fd_sc_hd__clkbuf_1 _1449_ (.A(_0229_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0153_));
 sky130_fd_sc_hd__mux2_1 _1450_ (.A0(\RAM_inst.memory[2][1] ),
    .A1(_0301_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0230_));
 sky130_fd_sc_hd__clkbuf_1 _1451_ (.A(_0230_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0154_));
 sky130_fd_sc_hd__mux2_1 _1452_ (.A0(\RAM_inst.memory[2][2] ),
    .A1(_0305_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0231_));
 sky130_fd_sc_hd__clkbuf_1 _1453_ (.A(_0231_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0155_));
 sky130_fd_sc_hd__mux2_1 _1454_ (.A0(\RAM_inst.memory[2][3] ),
    .A1(_0309_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0232_));
 sky130_fd_sc_hd__clkbuf_1 _1455_ (.A(_0232_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0156_));
 sky130_fd_sc_hd__mux2_1 _1456_ (.A0(\RAM_inst.memory[2][4] ),
    .A1(_0313_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0233_));
 sky130_fd_sc_hd__clkbuf_1 _1457_ (.A(_0233_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0157_));
 sky130_fd_sc_hd__mux2_1 _1458_ (.A0(\RAM_inst.memory[2][5] ),
    .A1(_0317_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0234_));
 sky130_fd_sc_hd__clkbuf_1 _1459_ (.A(_0234_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0158_));
 sky130_fd_sc_hd__mux2_1 _1460_ (.A0(\RAM_inst.memory[2][6] ),
    .A1(_0321_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0235_));
 sky130_fd_sc_hd__clkbuf_1 _1461_ (.A(_0235_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0159_));
 sky130_fd_sc_hd__mux2_1 _1462_ (.A0(\RAM_inst.memory[2][7] ),
    .A1(_0326_),
    .S(_0228_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0236_));
 sky130_fd_sc_hd__clkbuf_1 _1463_ (.A(_0236_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0160_));
 sky130_fd_sc_hd__nor2_1 _1464_ (.A(_0685_),
    .B(_0216_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0237_));
 sky130_fd_sc_hd__a31o_4 _1465_ (.A1(_0280_),
    .A2(_0291_),
    .A3(_0385_),
    .B1(_0237_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0238_));
 sky130_fd_sc_hd__mux2_1 _1466_ (.A0(\RAM_inst.memory[1][0] ),
    .A1(_0281_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0239_));
 sky130_fd_sc_hd__clkbuf_1 _1467_ (.A(_0239_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0161_));
 sky130_fd_sc_hd__mux2_1 _1468_ (.A0(\RAM_inst.memory[1][1] ),
    .A1(_0301_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0240_));
 sky130_fd_sc_hd__clkbuf_1 _1469_ (.A(_0240_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0162_));
 sky130_fd_sc_hd__mux2_1 _1470_ (.A0(\RAM_inst.memory[1][2] ),
    .A1(_0305_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0241_));
 sky130_fd_sc_hd__clkbuf_1 _1471_ (.A(_0241_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0163_));
 sky130_fd_sc_hd__mux2_1 _1472_ (.A0(\RAM_inst.memory[1][3] ),
    .A1(_0309_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0242_));
 sky130_fd_sc_hd__clkbuf_1 _1473_ (.A(_0242_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0164_));
 sky130_fd_sc_hd__mux2_1 _1474_ (.A0(\RAM_inst.memory[1][4] ),
    .A1(_0313_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0243_));
 sky130_fd_sc_hd__clkbuf_1 _1475_ (.A(_0243_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0165_));
 sky130_fd_sc_hd__mux2_1 _1476_ (.A0(\RAM_inst.memory[1][5] ),
    .A1(_0317_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0244_));
 sky130_fd_sc_hd__clkbuf_1 _1477_ (.A(_0244_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0166_));
 sky130_fd_sc_hd__mux2_1 _1478_ (.A0(\RAM_inst.memory[1][6] ),
    .A1(_0321_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0245_));
 sky130_fd_sc_hd__clkbuf_1 _1479_ (.A(_0245_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0167_));
 sky130_fd_sc_hd__mux2_1 _1480_ (.A0(\RAM_inst.memory[1][7] ),
    .A1(_0326_),
    .S(_0238_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0246_));
 sky130_fd_sc_hd__clkbuf_1 _1481_ (.A(_0246_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0168_));
 sky130_fd_sc_hd__nor2_1 _1482_ (.A(_0696_),
    .B(_0216_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Y(_0247_));
 sky130_fd_sc_hd__a31o_4 _1483_ (.A1(_0280_),
    .A2(_0291_),
    .A3(_0388_),
    .B1(_0247_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0248_));
 sky130_fd_sc_hd__mux2_1 _1484_ (.A0(\RAM_inst.memory[0][0] ),
    .A1(_0281_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0249_));
 sky130_fd_sc_hd__clkbuf_1 _1485_ (.A(_0249_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0169_));
 sky130_fd_sc_hd__mux2_1 _1486_ (.A0(\RAM_inst.memory[0][1] ),
    .A1(_0301_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0250_));
 sky130_fd_sc_hd__clkbuf_1 _1487_ (.A(_0250_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0170_));
 sky130_fd_sc_hd__mux2_1 _1488_ (.A0(\RAM_inst.memory[0][2] ),
    .A1(_0305_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0251_));
 sky130_fd_sc_hd__clkbuf_1 _1489_ (.A(_0251_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0171_));
 sky130_fd_sc_hd__mux2_1 _1490_ (.A0(\RAM_inst.memory[0][3] ),
    .A1(_0309_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0252_));
 sky130_fd_sc_hd__clkbuf_1 _1491_ (.A(_0252_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0172_));
 sky130_fd_sc_hd__mux2_1 _1492_ (.A0(\RAM_inst.memory[0][4] ),
    .A1(_0313_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0253_));
 sky130_fd_sc_hd__clkbuf_1 _1493_ (.A(_0253_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0173_));
 sky130_fd_sc_hd__mux2_1 _1494_ (.A0(\RAM_inst.memory[0][5] ),
    .A1(_0317_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0254_));
 sky130_fd_sc_hd__clkbuf_1 _1495_ (.A(_0254_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0174_));
 sky130_fd_sc_hd__mux2_1 _1496_ (.A0(\RAM_inst.memory[0][6] ),
    .A1(_0321_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0255_));
 sky130_fd_sc_hd__clkbuf_1 _1497_ (.A(_0255_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0175_));
 sky130_fd_sc_hd__mux2_1 _1498_ (.A0(\RAM_inst.memory[0][7] ),
    .A1(_0326_),
    .S(_0248_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0256_));
 sky130_fd_sc_hd__clkbuf_1 _1499_ (.A(_0256_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0176_));
 sky130_fd_sc_hd__a22o_4 _1500_ (.A1(_0290_),
    .A2(_0359_),
    .B1(_0361_),
    .B2(_0273_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0257_));
 sky130_fd_sc_hd__mux2_1 _1501_ (.A0(\CPU.alu_inst.b[0] ),
    .A1(_0430_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0258_));
 sky130_fd_sc_hd__clkbuf_1 _1502_ (.A(_0258_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0177_));
 sky130_fd_sc_hd__mux2_1 _1503_ (.A0(\CPU.alu_inst.b[1] ),
    .A1(_0462_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0259_));
 sky130_fd_sc_hd__clkbuf_1 _1504_ (.A(_0259_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0178_));
 sky130_fd_sc_hd__mux2_1 _1505_ (.A0(\CPU.alu_inst.b[2] ),
    .A1(_0488_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0260_));
 sky130_fd_sc_hd__clkbuf_1 _1506_ (.A(_0260_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0179_));
 sky130_fd_sc_hd__mux2_1 _1507_ (.A0(\CPU.alu_inst.b[3] ),
    .A1(_0517_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0261_));
 sky130_fd_sc_hd__clkbuf_1 _1508_ (.A(_0261_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0180_));
 sky130_fd_sc_hd__mux2_1 _1509_ (.A0(\CPU.alu_inst.b[4] ),
    .A1(_0575_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0262_));
 sky130_fd_sc_hd__clkbuf_1 _1510_ (.A(_0262_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0181_));
 sky130_fd_sc_hd__mux2_1 _1511_ (.A0(\CPU.alu_inst.b[5] ),
    .A1(_0597_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0263_));
 sky130_fd_sc_hd__clkbuf_1 _1512_ (.A(_0263_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0182_));
 sky130_fd_sc_hd__mux2_1 _1513_ (.A0(\CPU.alu_inst.b[6] ),
    .A1(_0618_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0264_));
 sky130_fd_sc_hd__clkbuf_1 _1514_ (.A(_0264_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0183_));
 sky130_fd_sc_hd__mux2_1 _1515_ (.A0(\CPU.alu_inst.b[7] ),
    .A1(_0638_),
    .S(_0257_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0265_));
 sky130_fd_sc_hd__clkbuf_1 _1516_ (.A(_0265_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(_0184_));
 sky130_fd_sc_hd__dfrtp_1 _1517_ (.CLK(clk),
    .D(_0000_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1518_ (.CLK(clk),
    .D(_0001_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1519_ (.CLK(clk),
    .D(_0002_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1520_ (.CLK(clk),
    .D(_0003_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1521_ (.CLK(clk),
    .D(_0004_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1522_ (.CLK(clk),
    .D(_0005_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1523_ (.CLK(clk),
    .D(_0006_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1524_ (.CLK(clk),
    .D(_0007_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[15][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1525_ (.CLK(clk),
    .D(_0008_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[0] ));
 sky130_fd_sc_hd__dfrtp_1 _1526_ (.CLK(clk),
    .D(_0009_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[1] ));
 sky130_fd_sc_hd__dfrtp_1 _1527_ (.CLK(clk),
    .D(_0010_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[2] ));
 sky130_fd_sc_hd__dfrtp_1 _1528_ (.CLK(clk),
    .D(_0011_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[3] ));
 sky130_fd_sc_hd__dfrtp_1 _1529_ (.CLK(clk),
    .D(_0012_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[4] ));
 sky130_fd_sc_hd__dfrtp_1 _1530_ (.CLK(clk),
    .D(_0013_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[5] ));
 sky130_fd_sc_hd__dfrtp_1 _1531_ (.CLK(clk),
    .D(_0014_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[6] ));
 sky130_fd_sc_hd__dfrtp_1 _1532_ (.CLK(clk),
    .D(_0015_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.INP_inst.data_out[7] ));
 sky130_fd_sc_hd__dfrtp_1 _1533_ (.CLK(clk),
    .D(_0016_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net19));
 sky130_fd_sc_hd__dfrtp_1 _1534_ (.CLK(clk),
    .D(_0017_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.stage[0] ));
 sky130_fd_sc_hd__dfrtp_1 _1535_ (.CLK(clk),
    .D(_0018_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.stage[1] ));
 sky130_fd_sc_hd__dfrtp_1 _1536_ (.CLK(clk),
    .D(_0019_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.stage[2] ));
 sky130_fd_sc_hd__dfrtp_1 _1537_ (.CLK(clk),
    .D(_0020_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.running ));
 sky130_fd_sc_hd__dfrtp_1 _1538_ (.CLK(clk),
    .D(_0021_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.halt ));
 sky130_fd_sc_hd__dfrtp_1 _1539_ (.CLK(clk),
    .D(_0022_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.mar_addr[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1540_ (.CLK(clk),
    .D(_0023_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.mar_addr[1] ));
 sky130_fd_sc_hd__dfrtp_1 _1541_ (.CLK(clk),
    .D(_0024_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.mar_addr[2] ));
 sky130_fd_sc_hd__dfrtp_1 _1542_ (.CLK(clk),
    .D(_0025_),
    .RESET_B(net36),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.mar_addr[3] ));
 sky130_fd_sc_hd__dfrtp_1 _1543_ (.CLK(clk),
    .D(_0026_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.inp_wait ));
 sky130_fd_sc_hd__dfrtp_1 _1544_ (.CLK(clk),
    .D(_0027_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cout ));
 sky130_fd_sc_hd__dfrtp_1 _1545_ (.CLK(clk),
    .D(_0028_),
    .RESET_B(net36),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1546_ (.CLK(clk),
    .D(_0029_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[1] ));
 sky130_fd_sc_hd__dfrtp_4 _1547_ (.CLK(clk),
    .D(_0030_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1548_ (.CLK(clk),
    .D(_0031_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1549_ (.CLK(clk),
    .D(_0032_),
    .RESET_B(net38),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1550_ (.CLK(clk),
    .D(_0033_),
    .RESET_B(net41),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[5] ));
 sky130_fd_sc_hd__dfrtp_4 _1551_ (.CLK(clk),
    .D(_0034_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[6] ));
 sky130_fd_sc_hd__dfrtp_4 _1552_ (.CLK(clk),
    .D(_0035_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.a_alu_in[7] ));
 sky130_fd_sc_hd__dfrtp_1 _1553_ (.CLK(clk),
    .D(_0036_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net28));
 sky130_fd_sc_hd__dfrtp_2 _1554_ (.CLK(clk),
    .D(_0037_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net29));
 sky130_fd_sc_hd__dfrtp_1 _1555_ (.CLK(clk),
    .D(_0038_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net30));
 sky130_fd_sc_hd__dfrtp_1 _1556_ (.CLK(clk),
    .D(_0039_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net31));
 sky130_fd_sc_hd__dfrtp_1 _1557_ (.CLK(clk),
    .D(_0040_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.zero_flag ));
 sky130_fd_sc_hd__dfrtp_1 _1558_ (.CLK(clk),
    .D(_0041_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.ir_bus_out[0] ));
 sky130_fd_sc_hd__dfrtp_1 _1559_ (.CLK(clk),
    .D(_0042_),
    .RESET_B(net35),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.ir_bus_out[1] ));
 sky130_fd_sc_hd__dfrtp_1 _1560_ (.CLK(clk),
    .D(_0043_),
    .RESET_B(net36),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.ir_bus_out[2] ));
 sky130_fd_sc_hd__dfrtp_1 _1561_ (.CLK(clk),
    .D(_0044_),
    .RESET_B(net36),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.ir_bus_out[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1562_ (.CLK(clk),
    .D(_0045_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.opcode[0] ));
 sky130_fd_sc_hd__dfrtp_4 _1563_ (.CLK(clk),
    .D(_0046_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.opcode[1] ));
 sky130_fd_sc_hd__dfrtp_4 _1564_ (.CLK(clk),
    .D(_0047_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.opcode[2] ));
 sky130_fd_sc_hd__dfrtp_1 _1565_ (.CLK(clk),
    .D(_0048_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.cu_inst.opcode[3] ));
 sky130_fd_sc_hd__dfrtp_1 _1566_ (.CLK(clk),
    .D(_0049_),
    .RESET_B(net37),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net20));
 sky130_fd_sc_hd__dfrtp_1 _1567_ (.CLK(clk),
    .D(_0050_),
    .RESET_B(net42),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net21));
 sky130_fd_sc_hd__dfrtp_1 _1568_ (.CLK(clk),
    .D(_0051_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net22));
 sky130_fd_sc_hd__dfrtp_1 _1569_ (.CLK(clk),
    .D(_0052_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net23));
 sky130_fd_sc_hd__dfrtp_1 _1570_ (.CLK(clk),
    .D(_0053_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net24));
 sky130_fd_sc_hd__dfrtp_1 _1571_ (.CLK(clk),
    .D(_0054_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net25));
 sky130_fd_sc_hd__dfrtp_1 _1572_ (.CLK(clk),
    .D(_0055_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net26));
 sky130_fd_sc_hd__dfrtp_1 _1573_ (.CLK(clk),
    .D(_0056_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(net27));
 sky130_fd_sc_hd__dfrtp_1 _1574_ (.CLK(clk),
    .D(_0057_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1575_ (.CLK(clk),
    .D(_0058_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1576_ (.CLK(clk),
    .D(_0059_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1577_ (.CLK(clk),
    .D(_0060_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1578_ (.CLK(clk),
    .D(_0061_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1579_ (.CLK(clk),
    .D(_0062_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1580_ (.CLK(clk),
    .D(_0063_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1581_ (.CLK(clk),
    .D(_0064_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[14][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1582_ (.CLK(clk),
    .D(_0065_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1583_ (.CLK(clk),
    .D(_0066_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1584_ (.CLK(clk),
    .D(_0067_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1585_ (.CLK(clk),
    .D(_0068_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1586_ (.CLK(clk),
    .D(_0069_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1587_ (.CLK(clk),
    .D(_0070_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1588_ (.CLK(clk),
    .D(_0071_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1589_ (.CLK(clk),
    .D(_0072_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[13][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1590_ (.CLK(clk),
    .D(_0073_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1591_ (.CLK(clk),
    .D(_0074_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1592_ (.CLK(clk),
    .D(_0075_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1593_ (.CLK(clk),
    .D(_0076_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1594_ (.CLK(clk),
    .D(_0077_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1595_ (.CLK(clk),
    .D(_0078_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1596_ (.CLK(clk),
    .D(_0079_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1597_ (.CLK(clk),
    .D(_0080_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[12][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1598_ (.CLK(clk),
    .D(_0081_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1599_ (.CLK(clk),
    .D(_0082_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1600_ (.CLK(clk),
    .D(_0083_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1601_ (.CLK(clk),
    .D(_0084_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1602_ (.CLK(clk),
    .D(_0085_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1603_ (.CLK(clk),
    .D(_0086_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1604_ (.CLK(clk),
    .D(_0087_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1605_ (.CLK(clk),
    .D(_0088_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[11][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1606_ (.CLK(clk),
    .D(_0089_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1607_ (.CLK(clk),
    .D(_0090_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1608_ (.CLK(clk),
    .D(_0091_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1609_ (.CLK(clk),
    .D(_0092_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1610_ (.CLK(clk),
    .D(_0093_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1611_ (.CLK(clk),
    .D(_0094_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1612_ (.CLK(clk),
    .D(_0095_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1613_ (.CLK(clk),
    .D(_0096_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[10][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1614_ (.CLK(clk),
    .D(_0097_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1615_ (.CLK(clk),
    .D(_0098_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1616_ (.CLK(clk),
    .D(_0099_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1617_ (.CLK(clk),
    .D(_0100_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1618_ (.CLK(clk),
    .D(_0101_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1619_ (.CLK(clk),
    .D(_0102_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1620_ (.CLK(clk),
    .D(_0103_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1621_ (.CLK(clk),
    .D(_0104_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[9][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1622_ (.CLK(clk),
    .D(_0105_),
    .RESET_B(net45),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1623_ (.CLK(clk),
    .D(_0106_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1624_ (.CLK(clk),
    .D(_0107_),
    .RESET_B(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1625_ (.CLK(clk),
    .D(_0108_),
    .RESET_B(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1626_ (.CLK(clk),
    .D(_0109_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1627_ (.CLK(clk),
    .D(_0110_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1628_ (.CLK(clk),
    .D(_0111_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1629_ (.CLK(clk),
    .D(_0112_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[8][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1630_ (.CLK(clk),
    .D(_0113_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1631_ (.CLK(clk),
    .D(_0114_),
    .RESET_B(net51),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1632_ (.CLK(clk),
    .D(_0115_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1633_ (.CLK(clk),
    .D(_0116_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1634_ (.CLK(clk),
    .D(_0117_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1635_ (.CLK(clk),
    .D(_0118_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1636_ (.CLK(clk),
    .D(_0119_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1637_ (.CLK(clk),
    .D(_0120_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[7][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1638_ (.CLK(clk),
    .D(_0121_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1639_ (.CLK(clk),
    .D(_0122_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1640_ (.CLK(clk),
    .D(_0123_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1641_ (.CLK(clk),
    .D(_0124_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1642_ (.CLK(clk),
    .D(_0125_),
    .RESET_B(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1643_ (.CLK(clk),
    .D(_0126_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1644_ (.CLK(clk),
    .D(_0127_),
    .RESET_B(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1645_ (.CLK(clk),
    .D(_0128_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[6][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1646_ (.CLK(clk),
    .D(_0129_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1647_ (.CLK(clk),
    .D(_0130_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1648_ (.CLK(clk),
    .D(_0131_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1649_ (.CLK(clk),
    .D(_0132_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1650_ (.CLK(clk),
    .D(_0133_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1651_ (.CLK(clk),
    .D(_0134_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1652_ (.CLK(clk),
    .D(_0135_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1653_ (.CLK(clk),
    .D(_0136_),
    .RESET_B(net47),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[5][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1654_ (.CLK(clk),
    .D(_0137_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1655_ (.CLK(clk),
    .D(_0138_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1656_ (.CLK(clk),
    .D(_0139_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1657_ (.CLK(clk),
    .D(_0140_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1658_ (.CLK(clk),
    .D(_0141_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1659_ (.CLK(clk),
    .D(_0142_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1660_ (.CLK(clk),
    .D(_0143_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1661_ (.CLK(clk),
    .D(_0144_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[4][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1662_ (.CLK(clk),
    .D(_0145_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1663_ (.CLK(clk),
    .D(_0146_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1664_ (.CLK(clk),
    .D(_0147_),
    .RESET_B(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1665_ (.CLK(clk),
    .D(_0148_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1666_ (.CLK(clk),
    .D(_0149_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1667_ (.CLK(clk),
    .D(_0150_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1668_ (.CLK(clk),
    .D(_0151_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1669_ (.CLK(clk),
    .D(_0152_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[3][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1670_ (.CLK(clk),
    .D(_0153_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1671_ (.CLK(clk),
    .D(_0154_),
    .RESET_B(net43),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1672_ (.CLK(clk),
    .D(_0155_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1673_ (.CLK(clk),
    .D(_0156_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1674_ (.CLK(clk),
    .D(_0157_),
    .RESET_B(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1675_ (.CLK(clk),
    .D(_0158_),
    .RESET_B(net48),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1676_ (.CLK(clk),
    .D(_0159_),
    .RESET_B(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1677_ (.CLK(clk),
    .D(_0160_),
    .RESET_B(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[2][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1678_ (.CLK(clk),
    .D(_0161_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1679_ (.CLK(clk),
    .D(_0162_),
    .RESET_B(net54),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1680_ (.CLK(clk),
    .D(_0163_),
    .RESET_B(net58),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1681_ (.CLK(clk),
    .D(_0164_),
    .RESET_B(net49),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1682_ (.CLK(clk),
    .D(_0165_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1683_ (.CLK(clk),
    .D(_0166_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1684_ (.CLK(clk),
    .D(_0167_),
    .RESET_B(net53),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1685_ (.CLK(clk),
    .D(_0168_),
    .RESET_B(net57),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[1][7] ));
 sky130_fd_sc_hd__dfrtp_1 _1686_ (.CLK(clk),
    .D(_0169_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][0] ));
 sky130_fd_sc_hd__dfrtp_1 _1687_ (.CLK(clk),
    .D(_0170_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][1] ));
 sky130_fd_sc_hd__dfrtp_1 _1688_ (.CLK(clk),
    .D(_0171_),
    .RESET_B(net50),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][2] ));
 sky130_fd_sc_hd__dfrtp_1 _1689_ (.CLK(clk),
    .D(_0172_),
    .RESET_B(net55),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][3] ));
 sky130_fd_sc_hd__dfrtp_1 _1690_ (.CLK(clk),
    .D(_0173_),
    .RESET_B(net57),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][4] ));
 sky130_fd_sc_hd__dfrtp_1 _1691_ (.CLK(clk),
    .D(_0174_),
    .RESET_B(net57),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][5] ));
 sky130_fd_sc_hd__dfrtp_1 _1692_ (.CLK(clk),
    .D(_0175_),
    .RESET_B(net57),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][6] ));
 sky130_fd_sc_hd__dfrtp_1 _1693_ (.CLK(clk),
    .D(_0176_),
    .RESET_B(net56),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\RAM_inst.memory[0][7] ));
 sky130_fd_sc_hd__dfrtp_2 _1694_ (.CLK(clk),
    .D(_0177_),
    .RESET_B(net36),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1695_ (.CLK(clk),
    .D(_0178_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1696_ (.CLK(clk),
    .D(_0179_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[2] ));
 sky130_fd_sc_hd__dfrtp_1 _1697_ (.CLK(clk),
    .D(_0180_),
    .RESET_B(net39),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1698_ (.CLK(clk),
    .D(_0181_),
    .RESET_B(net41),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1699_ (.CLK(clk),
    .D(_0182_),
    .RESET_B(net41),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1700_ (.CLK(clk),
    .D(_0183_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1701_ (.CLK(clk),
    .D(_0184_),
    .RESET_B(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .Q(\CPU.alu_inst.b[7] ));
 sky130_fd_sc_hd__decap_3 PHY_0 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_1 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_2 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_3 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_4 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_5 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_6 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_7 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_8 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_9 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_10 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_11 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_12 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_13 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_14 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_15 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_16 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_17 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_18 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_19 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_20 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_21 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_22 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_23 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_24 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_25 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_26 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_27 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_28 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_29 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_30 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_31 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_32 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_33 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_34 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_35 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_36 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_37 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_38 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_39 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_40 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_41 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_42 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_43 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_44 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_45 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_46 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_47 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_48 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_49 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_50 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_51 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_52 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_53 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_54 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_55 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_56 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_57 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_58 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_59 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_60 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_61 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_62 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_63 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_64 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_65 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_66 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_67 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_68 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_69 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_70 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_71 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_72 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_73 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_74 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_75 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_76 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_77 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_78 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_79 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_80 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_81 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_82 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_83 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_84 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_85 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_86 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_87 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_88 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_89 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_90 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_91 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_92 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_93 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_94 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_95 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_96 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_97 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_98 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_99 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_100 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_101 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_102 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_103 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_104 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_105 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_106 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__decap_3 PHY_107 (.VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_108 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_109 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_110 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_111 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_112 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_113 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_114 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_115 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_116 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_117 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_118 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_119 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_120 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_121 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_122 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_123 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_124 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_125 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_126 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_127 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_128 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_129 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_130 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_131 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_132 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_133 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_134 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_135 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_136 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_137 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_138 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_139 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_140 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_141 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_142 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_143 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_144 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_145 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_146 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_147 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_148 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_149 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_150 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_151 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_152 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_153 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_154 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_155 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_156 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_157 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_158 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_159 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_160 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_161 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_162 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_163 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_164 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_165 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_166 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_167 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_168 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_169 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_170 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_171 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_172 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_173 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_174 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_175 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_176 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_177 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_178 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_179 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_180 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_181 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_182 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_183 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_184 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_185 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_186 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_187 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_188 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_189 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_190 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_191 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_192 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_193 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_194 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_195 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_196 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_197 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_198 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_199 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_200 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_201 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_202 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_203 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_204 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_205 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_206 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_207 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_208 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_209 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_210 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_211 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_212 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_213 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_214 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_215 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_216 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_217 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_218 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_219 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_220 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_221 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_222 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_223 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_224 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_225 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_226 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_227 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_228 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_229 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_230 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_231 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_232 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_233 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_234 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_235 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_236 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_237 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_238 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_239 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_240 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_241 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_242 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_243 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_244 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_245 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_246 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_247 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_248 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_249 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_250 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_251 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_252 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_253 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_254 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_255 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_256 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_257 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_258 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_259 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_260 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_261 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_262 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_263 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_264 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_265 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_266 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_267 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_268 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_269 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_270 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_271 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_272 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_273 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_274 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_275 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_276 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_277 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_278 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_279 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_280 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_281 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_282 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_283 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_284 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_285 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_286 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_287 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_288 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_289 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_290 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_291 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_292 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_293 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_294 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_295 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_296 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_297 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_298 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_299 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_300 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_301 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_302 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_303 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_304 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_305 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_306 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_307 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_308 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_309 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_310 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_311 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_312 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_313 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_314 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_315 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_316 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_317 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_318 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_319 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_320 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_321 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_322 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_323 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_324 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_325 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_326 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_327 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_328 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_329 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_330 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_331 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_332 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_333 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_334 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_335 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_336 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_337 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_338 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_339 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_340 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_341 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_342 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_343 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_344 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_345 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_346 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_347 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_348 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_349 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_350 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_351 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_352 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_353 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_354 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_355 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_356 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_357 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_358 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_359 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_360 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_361 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_362 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_363 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_364 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_365 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_366 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_367 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_368 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_369 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_370 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_371 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_372 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_373 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_374 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_375 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_376 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_377 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_378 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_379 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_380 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_381 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_382 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_383 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_384 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_385 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_386 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_387 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_388 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_389 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_390 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_391 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_392 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_393 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_394 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_395 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_396 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_397 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_398 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_399 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_400 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_401 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_402 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_403 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_404 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_405 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_406 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_407 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_408 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_409 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_410 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_411 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_412 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_413 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_414 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_415 (.VGND(vss),
    .VPWR(vdd));
 sky130_fd_sc_hd__buf_1 input1 (.A(RAM_rst),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net1));
 sky130_fd_sc_hd__buf_1 input2 (.A(enter_data[0]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net2));
 sky130_fd_sc_hd__buf_1 input3 (.A(enter_data[1]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net3));
 sky130_fd_sc_hd__buf_1 input4 (.A(enter_data[2]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net4));
 sky130_fd_sc_hd__buf_1 input5 (.A(enter_data[3]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net5));
 sky130_fd_sc_hd__buf_1 input6 (.A(enter_data[4]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net6));
 sky130_fd_sc_hd__buf_1 input7 (.A(enter_data[5]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net7));
 sky130_fd_sc_hd__buf_1 input8 (.A(enter_data[6]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net8));
 sky130_fd_sc_hd__buf_1 input9 (.A(enter_data[7]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net9));
 sky130_fd_sc_hd__buf_1 input10 (.A(inp_loaded),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net10));
 sky130_fd_sc_hd__buf_1 input11 (.A(load_btn),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net11));
 sky130_fd_sc_hd__clkbuf_1 input12 (.A(reset),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net12));
 sky130_fd_sc_hd__dlymetal6s2s_1 input13 (.A(start),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net13));
 sky130_fd_sc_hd__buf_1 input14 (.A(sw_addr[0]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net14));
 sky130_fd_sc_hd__buf_1 input15 (.A(sw_addr[1]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net15));
 sky130_fd_sc_hd__buf_1 input16 (.A(sw_addr[2]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net16));
 sky130_fd_sc_hd__buf_1 input17 (.A(sw_addr[3]),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net17));
 sky130_fd_sc_hd__buf_2 output18 (.A(net18),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(halt));
 sky130_fd_sc_hd__buf_2 output19 (.A(net34),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(inp_req));
 sky130_fd_sc_hd__buf_2 output20 (.A(net20),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[0]));
 sky130_fd_sc_hd__buf_2 output21 (.A(net21),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[1]));
 sky130_fd_sc_hd__buf_2 output22 (.A(net22),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[2]));
 sky130_fd_sc_hd__buf_2 output23 (.A(net23),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[3]));
 sky130_fd_sc_hd__buf_2 output24 (.A(net24),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[4]));
 sky130_fd_sc_hd__buf_2 output25 (.A(net25),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[5]));
 sky130_fd_sc_hd__buf_2 output26 (.A(net26),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[6]));
 sky130_fd_sc_hd__buf_2 output27 (.A(net27),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(out_display[7]));
 sky130_fd_sc_hd__buf_2 output28 (.A(net28),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(pc_disp[0]));
 sky130_fd_sc_hd__buf_2 output29 (.A(net29),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(pc_disp[1]));
 sky130_fd_sc_hd__buf_2 output30 (.A(net30),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(pc_disp[2]));
 sky130_fd_sc_hd__buf_2 output31 (.A(net31),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(pc_disp[3]));
 sky130_fd_sc_hd__clkbuf_2 max_cap32 (.A(net33),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net32));
 sky130_fd_sc_hd__clkbuf_2 max_cap33 (.A(_0402_),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net33));
 sky130_fd_sc_hd__buf_2 fanout34 (.A(net19),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net34));
 sky130_fd_sc_hd__clkbuf_4 fanout35 (.A(net42),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net35));
 sky130_fd_sc_hd__clkbuf_2 fanout36 (.A(net42),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net36));
 sky130_fd_sc_hd__clkbuf_4 fanout37 (.A(net42),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net37));
 sky130_fd_sc_hd__clkbuf_4 fanout38 (.A(net41),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net38));
 sky130_fd_sc_hd__clkbuf_4 fanout39 (.A(net40),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net39));
 sky130_fd_sc_hd__clkbuf_4 fanout40 (.A(net41),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net40));
 sky130_fd_sc_hd__clkbuf_2 fanout41 (.A(net42),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net41));
 sky130_fd_sc_hd__clkbuf_2 fanout42 (.A(net12),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net42));
 sky130_fd_sc_hd__clkbuf_4 fanout43 (.A(net44),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net43));
 sky130_fd_sc_hd__clkbuf_4 fanout44 (.A(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net44));
 sky130_fd_sc_hd__clkbuf_4 fanout45 (.A(net46),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net45));
 sky130_fd_sc_hd__buf_2 fanout46 (.A(net50),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net46));
 sky130_fd_sc_hd__clkbuf_4 fanout47 (.A(net50),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net47));
 sky130_fd_sc_hd__clkbuf_4 fanout48 (.A(net50),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net48));
 sky130_fd_sc_hd__clkbuf_4 fanout49 (.A(net50),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net49));
 sky130_fd_sc_hd__clkbuf_2 fanout50 (.A(net1),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net50));
 sky130_fd_sc_hd__clkbuf_4 fanout51 (.A(net52),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net51));
 sky130_fd_sc_hd__clkbuf_4 fanout52 (.A(net58),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net52));
 sky130_fd_sc_hd__clkbuf_4 fanout53 (.A(net58),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net53));
 sky130_fd_sc_hd__clkbuf_4 fanout54 (.A(net58),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net54));
 sky130_fd_sc_hd__clkbuf_4 fanout55 (.A(net57),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net55));
 sky130_fd_sc_hd__clkbuf_4 fanout56 (.A(net57),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net56));
 sky130_fd_sc_hd__clkbuf_2 fanout57 (.A(net58),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net57));
 sky130_fd_sc_hd__clkbuf_2 fanout58 (.A(net1),
    .VGND(vss),
    .VNB(vss),
    .VPB(vdd),
    .VPWR(vdd),
    .X(net58));
endmodule
