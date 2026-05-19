// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module test_cmac (
  gt_txp_out,
  gt_txn_out,
  gt_rxp_in,
  gt_rxn_in,
  gt_txusrclk2,
  gt_loopback_in,
  gt_ref_clk_out,
  gt_rxrecclkout,
  gt_powergoodout,
  gtwiz_reset_tx_datapath,
  gtwiz_reset_rx_datapath,
  sys_reset,
  gt_ref_clk_p,
  gt_ref_clk_n,
  init_clk,
  rx_dataout0,
  rx_dataout1,
  rx_dataout2,
  rx_dataout3,
  rx_enaout0,
  rx_enaout1,
  rx_enaout2,
  rx_enaout3,
  rx_eopout0,
  rx_eopout1,
  rx_eopout2,
  rx_eopout3,
  rx_errout0,
  rx_errout1,
  rx_errout2,
  rx_errout3,
  rx_mtyout0,
  rx_mtyout1,
  rx_mtyout2,
  rx_mtyout3,
  rx_sopout0,
  rx_sopout1,
  rx_sopout2,
  rx_sopout3,
  rx_otn_bip8_0,
  rx_otn_bip8_1,
  rx_otn_bip8_2,
  rx_otn_bip8_3,
  rx_otn_bip8_4,
  rx_otn_data_0,
  rx_otn_data_1,
  rx_otn_data_2,
  rx_otn_data_3,
  rx_otn_data_4,
  rx_otn_ena,
  rx_otn_lane0,
  rx_otn_vlmarker,
  rx_preambleout,
  usr_rx_reset,
  gt_rxusrclk2,
  stat_rx_aligned,
  stat_rx_aligned_err,
  stat_rx_bad_code,
  stat_rx_bad_fcs,
  stat_rx_bad_preamble,
  stat_rx_bad_sfd,
  stat_rx_bip_err_0,
  stat_rx_bip_err_1,
  stat_rx_bip_err_10,
  stat_rx_bip_err_11,
  stat_rx_bip_err_12,
  stat_rx_bip_err_13,
  stat_rx_bip_err_14,
  stat_rx_bip_err_15,
  stat_rx_bip_err_16,
  stat_rx_bip_err_17,
  stat_rx_bip_err_18,
  stat_rx_bip_err_19,
  stat_rx_bip_err_2,
  stat_rx_bip_err_3,
  stat_rx_bip_err_4,
  stat_rx_bip_err_5,
  stat_rx_bip_err_6,
  stat_rx_bip_err_7,
  stat_rx_bip_err_8,
  stat_rx_bip_err_9,
  stat_rx_block_lock,
  stat_rx_broadcast,
  stat_rx_fragment,
  stat_rx_framing_err_0,
  stat_rx_framing_err_1,
  stat_rx_framing_err_10,
  stat_rx_framing_err_11,
  stat_rx_framing_err_12,
  stat_rx_framing_err_13,
  stat_rx_framing_err_14,
  stat_rx_framing_err_15,
  stat_rx_framing_err_16,
  stat_rx_framing_err_17,
  stat_rx_framing_err_18,
  stat_rx_framing_err_19,
  stat_rx_framing_err_2,
  stat_rx_framing_err_3,
  stat_rx_framing_err_4,
  stat_rx_framing_err_5,
  stat_rx_framing_err_6,
  stat_rx_framing_err_7,
  stat_rx_framing_err_8,
  stat_rx_framing_err_9,
  stat_rx_framing_err_valid_0,
  stat_rx_framing_err_valid_1,
  stat_rx_framing_err_valid_10,
  stat_rx_framing_err_valid_11,
  stat_rx_framing_err_valid_12,
  stat_rx_framing_err_valid_13,
  stat_rx_framing_err_valid_14,
  stat_rx_framing_err_valid_15,
  stat_rx_framing_err_valid_16,
  stat_rx_framing_err_valid_17,
  stat_rx_framing_err_valid_18,
  stat_rx_framing_err_valid_19,
  stat_rx_framing_err_valid_2,
  stat_rx_framing_err_valid_3,
  stat_rx_framing_err_valid_4,
  stat_rx_framing_err_valid_5,
  stat_rx_framing_err_valid_6,
  stat_rx_framing_err_valid_7,
  stat_rx_framing_err_valid_8,
  stat_rx_framing_err_valid_9,
  stat_rx_got_signal_os,
  stat_rx_hi_ber,
  stat_rx_inrangeerr,
  stat_rx_internal_local_fault,
  stat_rx_jabber,
  stat_rx_local_fault,
  stat_rx_mf_err,
  stat_rx_mf_len_err,
  stat_rx_mf_repeat_err,
  stat_rx_misaligned,
  stat_rx_multicast,
  stat_rx_oversize,
  stat_rx_packet_1024_1518_bytes,
  stat_rx_packet_128_255_bytes,
  stat_rx_packet_1519_1522_bytes,
  stat_rx_packet_1523_1548_bytes,
  stat_rx_packet_1549_2047_bytes,
  stat_rx_packet_2048_4095_bytes,
  stat_rx_packet_256_511_bytes,
  stat_rx_packet_4096_8191_bytes,
  stat_rx_packet_512_1023_bytes,
  stat_rx_packet_64_bytes,
  stat_rx_packet_65_127_bytes,
  stat_rx_packet_8192_9215_bytes,
  stat_rx_packet_bad_fcs,
  stat_rx_packet_large,
  stat_rx_packet_small,
  stat_rx_pause,
  stat_rx_pause_quanta0,
  stat_rx_pause_quanta1,
  stat_rx_pause_quanta2,
  stat_rx_pause_quanta3,
  stat_rx_pause_quanta4,
  stat_rx_pause_quanta5,
  stat_rx_pause_quanta6,
  stat_rx_pause_quanta7,
  stat_rx_pause_quanta8,
  stat_rx_pause_req,
  stat_rx_pause_valid,
  stat_rx_user_pause,
  ctl_rx_check_etype_gcp,
  ctl_rx_check_etype_gpp,
  ctl_rx_check_etype_pcp,
  ctl_rx_check_etype_ppp,
  ctl_rx_check_mcast_gcp,
  ctl_rx_check_mcast_gpp,
  ctl_rx_check_mcast_pcp,
  ctl_rx_check_mcast_ppp,
  ctl_rx_check_opcode_gcp,
  ctl_rx_check_opcode_gpp,
  ctl_rx_check_opcode_pcp,
  ctl_rx_check_opcode_ppp,
  ctl_rx_check_sa_gcp,
  ctl_rx_check_sa_gpp,
  ctl_rx_check_sa_pcp,
  ctl_rx_check_sa_ppp,
  ctl_rx_check_ucast_gcp,
  ctl_rx_check_ucast_gpp,
  ctl_rx_check_ucast_pcp,
  ctl_rx_check_ucast_ppp,
  ctl_rx_enable_gcp,
  ctl_rx_enable_gpp,
  ctl_rx_enable_pcp,
  ctl_rx_enable_ppp,
  ctl_rx_pause_ack,
  ctl_rx_pause_enable,
  ctl_rx_enable,
  ctl_rx_force_resync,
  ctl_rx_test_pattern,
  core_rx_reset,
  rx_clk,
  stat_rx_received_local_fault,
  stat_rx_remote_fault,
  stat_rx_status,
  stat_rx_stomped_fcs,
  stat_rx_synced,
  stat_rx_synced_err,
  stat_rx_test_pattern_mismatch,
  stat_rx_toolong,
  stat_rx_total_bytes,
  stat_rx_total_good_bytes,
  stat_rx_total_good_packets,
  stat_rx_total_packets,
  stat_rx_truncated,
  stat_rx_undersize,
  stat_rx_unicast,
  stat_rx_vlan,
  stat_rx_pcsl_demuxed,
  stat_rx_pcsl_number_0,
  stat_rx_pcsl_number_1,
  stat_rx_pcsl_number_10,
  stat_rx_pcsl_number_11,
  stat_rx_pcsl_number_12,
  stat_rx_pcsl_number_13,
  stat_rx_pcsl_number_14,
  stat_rx_pcsl_number_15,
  stat_rx_pcsl_number_16,
  stat_rx_pcsl_number_17,
  stat_rx_pcsl_number_18,
  stat_rx_pcsl_number_19,
  stat_rx_pcsl_number_2,
  stat_rx_pcsl_number_3,
  stat_rx_pcsl_number_4,
  stat_rx_pcsl_number_5,
  stat_rx_pcsl_number_6,
  stat_rx_pcsl_number_7,
  stat_rx_pcsl_number_8,
  stat_rx_pcsl_number_9,
  stat_tx_bad_fcs,
  stat_tx_broadcast,
  stat_tx_frame_error,
  stat_tx_local_fault,
  stat_tx_multicast,
  stat_tx_packet_1024_1518_bytes,
  stat_tx_packet_128_255_bytes,
  stat_tx_packet_1519_1522_bytes,
  stat_tx_packet_1523_1548_bytes,
  stat_tx_packet_1549_2047_bytes,
  stat_tx_packet_2048_4095_bytes,
  stat_tx_packet_256_511_bytes,
  stat_tx_packet_4096_8191_bytes,
  stat_tx_packet_512_1023_bytes,
  stat_tx_packet_64_bytes,
  stat_tx_packet_65_127_bytes,
  stat_tx_packet_8192_9215_bytes,
  stat_tx_packet_large,
  stat_tx_packet_small,
  stat_tx_total_bytes,
  stat_tx_total_good_bytes,
  stat_tx_total_good_packets,
  stat_tx_total_packets,
  stat_tx_unicast,
  stat_tx_vlan,
  ctl_tx_enable,
  ctl_tx_send_idle,
  ctl_tx_send_rfi,
  ctl_tx_send_lfi,
  ctl_tx_test_pattern,
  core_tx_reset,
  stat_tx_pause_valid,
  stat_tx_pause,
  stat_tx_user_pause,
  ctl_tx_pause_enable,
  ctl_tx_pause_quanta0,
  ctl_tx_pause_quanta1,
  ctl_tx_pause_quanta2,
  ctl_tx_pause_quanta3,
  ctl_tx_pause_quanta4,
  ctl_tx_pause_quanta5,
  ctl_tx_pause_quanta6,
  ctl_tx_pause_quanta7,
  ctl_tx_pause_quanta8,
  ctl_tx_pause_refresh_timer0,
  ctl_tx_pause_refresh_timer1,
  ctl_tx_pause_refresh_timer2,
  ctl_tx_pause_refresh_timer3,
  ctl_tx_pause_refresh_timer4,
  ctl_tx_pause_refresh_timer5,
  ctl_tx_pause_refresh_timer6,
  ctl_tx_pause_refresh_timer7,
  ctl_tx_pause_refresh_timer8,
  ctl_tx_pause_req,
  ctl_tx_resend_pause,
  tx_ovfout,
  tx_rdyout,
  tx_unfout,
  tx_datain0,
  tx_datain1,
  tx_datain2,
  tx_datain3,
  tx_enain0,
  tx_enain1,
  tx_enain2,
  tx_enain3,
  tx_eopin0,
  tx_eopin1,
  tx_eopin2,
  tx_eopin3,
  tx_errin0,
  tx_errin1,
  tx_errin2,
  tx_errin3,
  tx_mtyin0,
  tx_mtyin1,
  tx_mtyin2,
  tx_mtyin3,
  tx_sopin0,
  tx_sopin1,
  tx_sopin2,
  tx_sopin3,
  tx_preamblein,
  usr_tx_reset,
  core_drp_reset,
  drp_clk,
  drp_addr,
  drp_di,
  drp_en,
  drp_do,
  drp_rdy,
  drp_we
);

  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_serial_port GTX_P" *)
  (* X_INTERFACE_MODE = "master gt_serial_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_serial_port, BOARD.ASSOCIATED_PARAM ETHERNET_BOARD_INTERFACE, CAN_DEBUG false" *)
  output [9:0]gt_txp_out;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_serial_port GTX_N" *)
  output [9:0]gt_txn_out;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_serial_port GRX_P" *)
  input [9:0]gt_rxp_in;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_serial_port GRX_N" *)
  input [9:0]gt_rxn_in;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 gt_txusrclk2_out_port CLK" *)
  (* X_INTERFACE_MODE = "master gt_txusrclk2_out_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_txusrclk2_out_port, FREQ_HZ 322265625, ASSOCIATED_BUSIF lbus_tx:axis_tx:ctl_tx:flowctrl_tx:stat_tx:stat_rx:rs_fec_in:rs_fec_out, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN , ASSOCIATED_PORT , ASSOCIATED_RESET , INSERT_VIP 0" *)
  output gt_txusrclk2;
  (* X_INTERFACE_IGNORE = "true" *)
  input [29:0]gt_loopback_in;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 gt_ref_clk_out_port CLK" *)
  (* X_INTERFACE_MODE = "master gt_ref_clk_out_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_ref_clk_out_port, FREQ_HZ 322265625, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN , ASSOCIATED_BUSIF , ASSOCIATED_PORT , ASSOCIATED_RESET , INSERT_VIP 0" *)
  output gt_ref_clk_out;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 gt_rxrecclkout_port CLK" *)
  (* X_INTERFACE_MODE = "master gt_rxrecclkout_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_rxrecclkout_port, FREQ_HZ 322265625, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN , ASSOCIATED_BUSIF , ASSOCIATED_PORT , ASSOCIATED_RESET , INSERT_VIP 0" *)
  output [9:0]gt_rxrecclkout;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]gt_powergoodout;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 gtwiz_reset_tx_datapath_port RST" *)
  (* X_INTERFACE_MODE = "slave gtwiz_reset_tx_datapath_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gtwiz_reset_tx_datapath_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  input gtwiz_reset_tx_datapath;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 gtwiz_reset_rx_datapath_port RST" *)
  (* X_INTERFACE_MODE = "slave gtwiz_reset_rx_datapath_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gtwiz_reset_rx_datapath_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  input gtwiz_reset_rx_datapath;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 sys_reset_port RST" *)
  (* X_INTERFACE_MODE = "slave sys_reset_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME sys_reset_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  input sys_reset;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_ref_clk CLK_P" *)
  (* X_INTERFACE_MODE = "slave gt_ref_clk" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_ref_clk, BOARD.ASSOCIATED_PARAM DIFFCLK_BOARD_INTERFACE, CAN_DEBUG false, FREQ_HZ 100000000" *)
  input gt_ref_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_ref_clk CLK_N" *)
  input gt_ref_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 init_clk_port CLK" *)
  (* X_INTERFACE_MODE = "slave init_clk_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME init_clk_port, ASSOCIATED_RESET sys_reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN , ASSOCIATED_BUSIF , ASSOCIATED_PORT , INSERT_VIP 0" *)
  input init_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg0_data" *)
  (* X_INTERFACE_MODE = "master lbus_rx" *)
  output [127:0]rx_dataout0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg1_data" *)
  output [127:0]rx_dataout1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg2_data" *)
  output [127:0]rx_dataout2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg3_data" *)
  output [127:0]rx_dataout3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg0_ena" *)
  output rx_enaout0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg1_ena" *)
  output rx_enaout1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg2_ena" *)
  output rx_enaout2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg3_ena" *)
  output rx_enaout3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg0_eop" *)
  output rx_eopout0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg1_eop" *)
  output rx_eopout1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg2_eop" *)
  output rx_eopout2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg3_eop" *)
  output rx_eopout3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg0_err" *)
  output rx_errout0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg1_err" *)
  output rx_errout1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg2_err" *)
  output rx_errout2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg3_err" *)
  output rx_errout3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg0_mty" *)
  output [3:0]rx_mtyout0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg1_mty" *)
  output [3:0]rx_mtyout1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg2_mty" *)
  output [3:0]rx_mtyout2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg3_mty" *)
  output [3:0]rx_mtyout3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg0_sop" *)
  output rx_sopout0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg1_sop" *)
  output rx_sopout1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg2_sop" *)
  output rx_sopout2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_rx lbus_seg3_sop" *)
  output rx_sopout3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_bip8_0" *)
  (* X_INTERFACE_MODE = "master rx_otn_out" *)
  output [7:0]rx_otn_bip8_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_bip8_1" *)
  output [7:0]rx_otn_bip8_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_bip8_2" *)
  output [7:0]rx_otn_bip8_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_bip8_3" *)
  output [7:0]rx_otn_bip8_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_bip8_4" *)
  output [7:0]rx_otn_bip8_4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_data_0" *)
  output [65:0]rx_otn_data_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_data_1" *)
  output [65:0]rx_otn_data_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_data_2" *)
  output [65:0]rx_otn_data_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_data_3" *)
  output [65:0]rx_otn_data_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_data_4" *)
  output [65:0]rx_otn_data_4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_ena" *)
  output rx_otn_ena;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_lane0" *)
  output rx_otn_lane0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:otn_ports_int:2.0 rx_otn_out rx_otn_vlmarker" *)
  output rx_otn_vlmarker;
  (* X_INTERFACE_IGNORE = "true" *)
  output [55:0]rx_preambleout;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 usr_rx_reset_port RST" *)
  (* X_INTERFACE_MODE = "master usr_rx_reset_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME usr_rx_reset_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  output usr_rx_reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 gt_rxusrclk2_out_port CLK" *)
  (* X_INTERFACE_MODE = "master gt_rxusrclk2_out_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_rxusrclk2_out_port, FREQ_HZ 322265625, ASSOCIATED_BUSIF ptp_1588_in:ptp_1588_out, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN , ASSOCIATED_PORT , ASSOCIATED_RESET , INSERT_VIP 0" *)
  output gt_rxusrclk2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_aligned" *)
  (* X_INTERFACE_MODE = "master stat_rx" *)
  output stat_rx_aligned;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_aligned_err" *)
  output stat_rx_aligned_err;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bad_code" *)
  output [2:0]stat_rx_bad_code;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bad_fcs" *)
  output [2:0]stat_rx_bad_fcs;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bad_preamble" *)
  output stat_rx_bad_preamble;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bad_sfd" *)
  output stat_rx_bad_sfd;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_0" *)
  output stat_rx_bip_err_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_1" *)
  output stat_rx_bip_err_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_10" *)
  output stat_rx_bip_err_10;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_11" *)
  output stat_rx_bip_err_11;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_12" *)
  output stat_rx_bip_err_12;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_13" *)
  output stat_rx_bip_err_13;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_14" *)
  output stat_rx_bip_err_14;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_15" *)
  output stat_rx_bip_err_15;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_16" *)
  output stat_rx_bip_err_16;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_17" *)
  output stat_rx_bip_err_17;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_18" *)
  output stat_rx_bip_err_18;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_19" *)
  output stat_rx_bip_err_19;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_2" *)
  output stat_rx_bip_err_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_3" *)
  output stat_rx_bip_err_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_4" *)
  output stat_rx_bip_err_4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_5" *)
  output stat_rx_bip_err_5;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_6" *)
  output stat_rx_bip_err_6;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_7" *)
  output stat_rx_bip_err_7;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_8" *)
  output stat_rx_bip_err_8;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_bip_err_9" *)
  output stat_rx_bip_err_9;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_block_lock" *)
  output [19:0]stat_rx_block_lock;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_broadcast" *)
  output stat_rx_broadcast;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_fragment" *)
  output [2:0]stat_rx_fragment;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_0" *)
  output [1:0]stat_rx_framing_err_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_1" *)
  output [1:0]stat_rx_framing_err_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_10" *)
  output [1:0]stat_rx_framing_err_10;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_11" *)
  output [1:0]stat_rx_framing_err_11;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_12" *)
  output [1:0]stat_rx_framing_err_12;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_13" *)
  output [1:0]stat_rx_framing_err_13;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_14" *)
  output [1:0]stat_rx_framing_err_14;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_15" *)
  output [1:0]stat_rx_framing_err_15;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_16" *)
  output [1:0]stat_rx_framing_err_16;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_17" *)
  output [1:0]stat_rx_framing_err_17;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_18" *)
  output [1:0]stat_rx_framing_err_18;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_19" *)
  output [1:0]stat_rx_framing_err_19;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_2" *)
  output [1:0]stat_rx_framing_err_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_3" *)
  output [1:0]stat_rx_framing_err_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_4" *)
  output [1:0]stat_rx_framing_err_4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_5" *)
  output [1:0]stat_rx_framing_err_5;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_6" *)
  output [1:0]stat_rx_framing_err_6;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_7" *)
  output [1:0]stat_rx_framing_err_7;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_8" *)
  output [1:0]stat_rx_framing_err_8;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_9" *)
  output [1:0]stat_rx_framing_err_9;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_0" *)
  output stat_rx_framing_err_valid_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_1" *)
  output stat_rx_framing_err_valid_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_10" *)
  output stat_rx_framing_err_valid_10;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_11" *)
  output stat_rx_framing_err_valid_11;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_12" *)
  output stat_rx_framing_err_valid_12;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_13" *)
  output stat_rx_framing_err_valid_13;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_14" *)
  output stat_rx_framing_err_valid_14;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_15" *)
  output stat_rx_framing_err_valid_15;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_16" *)
  output stat_rx_framing_err_valid_16;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_17" *)
  output stat_rx_framing_err_valid_17;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_18" *)
  output stat_rx_framing_err_valid_18;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_19" *)
  output stat_rx_framing_err_valid_19;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_2" *)
  output stat_rx_framing_err_valid_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_3" *)
  output stat_rx_framing_err_valid_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_4" *)
  output stat_rx_framing_err_valid_4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_5" *)
  output stat_rx_framing_err_valid_5;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_6" *)
  output stat_rx_framing_err_valid_6;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_7" *)
  output stat_rx_framing_err_valid_7;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_8" *)
  output stat_rx_framing_err_valid_8;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_framing_err_valid_9" *)
  output stat_rx_framing_err_valid_9;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_got_signal_os" *)
  output stat_rx_got_signal_os;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_hi_ber" *)
  output stat_rx_hi_ber;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_inrangeerr" *)
  output stat_rx_inrangeerr;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_internal_local_fault" *)
  output stat_rx_internal_local_fault;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_jabber" *)
  output stat_rx_jabber;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_local_fault" *)
  output stat_rx_local_fault;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_mf_err" *)
  output [19:0]stat_rx_mf_err;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_mf_len_err" *)
  output [19:0]stat_rx_mf_len_err;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_mf_repeat_err" *)
  output [19:0]stat_rx_mf_repeat_err;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_misaligned" *)
  output stat_rx_misaligned;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_multicast" *)
  output stat_rx_multicast;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_oversize" *)
  output stat_rx_oversize;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_1024_1518_bytes" *)
  output stat_rx_packet_1024_1518_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_128_255_bytes" *)
  output stat_rx_packet_128_255_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_1519_1522_bytes" *)
  output stat_rx_packet_1519_1522_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_1523_1548_bytes" *)
  output stat_rx_packet_1523_1548_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_1549_2047_bytes" *)
  output stat_rx_packet_1549_2047_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_2048_4095_bytes" *)
  output stat_rx_packet_2048_4095_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_256_511_bytes" *)
  output stat_rx_packet_256_511_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_4096_8191_bytes" *)
  output stat_rx_packet_4096_8191_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_512_1023_bytes" *)
  output stat_rx_packet_512_1023_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_64_bytes" *)
  output stat_rx_packet_64_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_65_127_bytes" *)
  output stat_rx_packet_65_127_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_8192_9215_bytes" *)
  output stat_rx_packet_8192_9215_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_bad_fcs" *)
  output stat_rx_packet_bad_fcs;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_large" *)
  output stat_rx_packet_large;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_packet_small" *)
  output [2:0]stat_rx_packet_small;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause" *)
  output stat_rx_pause;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta0" *)
  output [15:0]stat_rx_pause_quanta0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta1" *)
  output [15:0]stat_rx_pause_quanta1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta2" *)
  output [15:0]stat_rx_pause_quanta2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta3" *)
  output [15:0]stat_rx_pause_quanta3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta4" *)
  output [15:0]stat_rx_pause_quanta4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta5" *)
  output [15:0]stat_rx_pause_quanta5;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta6" *)
  output [15:0]stat_rx_pause_quanta6;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta7" *)
  output [15:0]stat_rx_pause_quanta7;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_quanta8" *)
  output [15:0]stat_rx_pause_quanta8;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_req" *)
  output [8:0]stat_rx_pause_req;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pause_valid" *)
  output [8:0]stat_rx_pause_valid;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_user_pause" *)
  output stat_rx_user_pause;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_etype_gcp" *)
  (* X_INTERFACE_MODE = "slave flowctrl_rx" *)
  input ctl_rx_check_etype_gcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_etype_gpp" *)
  input ctl_rx_check_etype_gpp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_etype_pcp" *)
  input ctl_rx_check_etype_pcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_etype_ppp" *)
  input ctl_rx_check_etype_ppp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_mcast_gcp" *)
  input ctl_rx_check_mcast_gcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_mcast_gpp" *)
  input ctl_rx_check_mcast_gpp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_mcast_pcp" *)
  input ctl_rx_check_mcast_pcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_mcast_ppp" *)
  input ctl_rx_check_mcast_ppp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_opcode_gcp" *)
  input ctl_rx_check_opcode_gcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_opcode_gpp" *)
  input ctl_rx_check_opcode_gpp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_opcode_pcp" *)
  input ctl_rx_check_opcode_pcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_opcode_ppp" *)
  input ctl_rx_check_opcode_ppp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_sa_gcp" *)
  input ctl_rx_check_sa_gcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_sa_gpp" *)
  input ctl_rx_check_sa_gpp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_sa_pcp" *)
  input ctl_rx_check_sa_pcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_sa_ppp" *)
  input ctl_rx_check_sa_ppp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_ucast_gcp" *)
  input ctl_rx_check_ucast_gcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_ucast_gpp" *)
  input ctl_rx_check_ucast_gpp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_ucast_pcp" *)
  input ctl_rx_check_ucast_pcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_check_ucast_ppp" *)
  input ctl_rx_check_ucast_ppp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_enable_gcp" *)
  input ctl_rx_enable_gcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_enable_gpp" *)
  input ctl_rx_enable_gpp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_enable_pcp" *)
  input ctl_rx_enable_pcp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_enable_ppp" *)
  input ctl_rx_enable_ppp;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_pause_ack" *)
  input [8:0]ctl_rx_pause_ack;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_rx ctl_rx_pause_enable" *)
  input [8:0]ctl_rx_pause_enable;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_rx ctl_enable" *)
  (* X_INTERFACE_MODE = "slave ctl_rx" *)
  input ctl_rx_enable;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_rx ctl_rx_force_resync" *)
  input ctl_rx_force_resync;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_rx ctl_test_pattern" *)
  input ctl_rx_test_pattern;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 core_rx_reset_port RST" *)
  (* X_INTERFACE_MODE = "slave core_rx_reset_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME core_rx_reset_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  input core_rx_reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk_port CLK" *)
  (* X_INTERFACE_MODE = "slave rx_clk_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rx_clk_port, FREQ_HZ 322265625, ASSOCIATED_BUSIF lbus_rx:axis_rx:ctl_rx:flowctrl_rx, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN , ASSOCIATED_PORT , ASSOCIATED_RESET , INSERT_VIP 0" *)
  input rx_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_received_local_fault" *)
  output stat_rx_received_local_fault;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_remote_fault" *)
  output stat_rx_remote_fault;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_status" *)
  output stat_rx_status;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_stomped_fcs" *)
  output [2:0]stat_rx_stomped_fcs;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_synced" *)
  output [19:0]stat_rx_synced;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_synced_err" *)
  output [19:0]stat_rx_synced_err;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_test_pattern_mismatch" *)
  output [2:0]stat_rx_test_pattern_mismatch;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_toolong" *)
  output stat_rx_toolong;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_total_bytes" *)
  output [6:0]stat_rx_total_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_total_good_bytes" *)
  output [13:0]stat_rx_total_good_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_total_good_packets" *)
  output stat_rx_total_good_packets;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_total_packets" *)
  output [2:0]stat_rx_total_packets;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_truncated" *)
  output stat_rx_truncated;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_undersize" *)
  output [2:0]stat_rx_undersize;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_unicast" *)
  output stat_rx_unicast;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_vlan" *)
  output stat_rx_vlan;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_demuxed" *)
  output [19:0]stat_rx_pcsl_demuxed;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_0" *)
  output [4:0]stat_rx_pcsl_number_0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_1" *)
  output [4:0]stat_rx_pcsl_number_1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_10" *)
  output [4:0]stat_rx_pcsl_number_10;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_11" *)
  output [4:0]stat_rx_pcsl_number_11;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_12" *)
  output [4:0]stat_rx_pcsl_number_12;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_13" *)
  output [4:0]stat_rx_pcsl_number_13;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_14" *)
  output [4:0]stat_rx_pcsl_number_14;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_15" *)
  output [4:0]stat_rx_pcsl_number_15;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_16" *)
  output [4:0]stat_rx_pcsl_number_16;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_17" *)
  output [4:0]stat_rx_pcsl_number_17;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_18" *)
  output [4:0]stat_rx_pcsl_number_18;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_19" *)
  output [4:0]stat_rx_pcsl_number_19;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_2" *)
  output [4:0]stat_rx_pcsl_number_2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_3" *)
  output [4:0]stat_rx_pcsl_number_3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_4" *)
  output [4:0]stat_rx_pcsl_number_4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_5" *)
  output [4:0]stat_rx_pcsl_number_5;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_6" *)
  output [4:0]stat_rx_pcsl_number_6;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_7" *)
  output [4:0]stat_rx_pcsl_number_7;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_8" *)
  output [4:0]stat_rx_pcsl_number_8;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_rx stat_rx_pcsl_number_9" *)
  output [4:0]stat_rx_pcsl_number_9;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_bad_fcs" *)
  (* X_INTERFACE_MODE = "master stat_tx" *)
  output stat_tx_bad_fcs;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_broadcast" *)
  output stat_tx_broadcast;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_frame_error" *)
  output stat_tx_frame_error;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_local_fault" *)
  output stat_tx_local_fault;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_multicast" *)
  output stat_tx_multicast;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_1024_1518_bytes" *)
  output stat_tx_packet_1024_1518_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_128_255_bytes" *)
  output stat_tx_packet_128_255_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_1519_1522_bytes" *)
  output stat_tx_packet_1519_1522_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_1523_1548_bytes" *)
  output stat_tx_packet_1523_1548_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_1549_2047_bytes" *)
  output stat_tx_packet_1549_2047_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_2048_4095_bytes" *)
  output stat_tx_packet_2048_4095_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_256_511_bytes" *)
  output stat_tx_packet_256_511_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_4096_8191_bytes" *)
  output stat_tx_packet_4096_8191_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_512_1023_bytes" *)
  output stat_tx_packet_512_1023_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_64_bytes" *)
  output stat_tx_packet_64_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_65_127_bytes" *)
  output stat_tx_packet_65_127_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_8192_9215_bytes" *)
  output stat_tx_packet_8192_9215_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_large" *)
  output stat_tx_packet_large;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_packet_small" *)
  output stat_tx_packet_small;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_total_bytes" *)
  output [5:0]stat_tx_total_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_total_good_bytes" *)
  output [13:0]stat_tx_total_good_bytes;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_total_good_packets" *)
  output stat_tx_total_good_packets;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_total_packets" *)
  output stat_tx_total_packets;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_unicast" *)
  output stat_tx_unicast;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_vlan" *)
  output stat_tx_vlan;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_tx ctl_enable" *)
  (* X_INTERFACE_MODE = "slave ctl_tx" *)
  input ctl_tx_enable;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_tx ctl_tx_send_idle" *)
  input ctl_tx_send_idle;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_tx ctl_tx_send_rfi" *)
  input ctl_tx_send_rfi;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_tx ctl_tx_send_lfi" *)
  input ctl_tx_send_lfi;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:ctrl_ports_int:2.0 ctl_tx ctl_test_pattern" *)
  input ctl_tx_test_pattern;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 core_tx_reset_port RST" *)
  (* X_INTERFACE_MODE = "slave core_tx_reset_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME core_tx_reset_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  input core_tx_reset;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_pause_valid" *)
  output [8:0]stat_tx_pause_valid;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_pause" *)
  output stat_tx_pause;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:statistics_ports_int:2.0 stat_tx stat_tx_user_pause" *)
  output stat_tx_user_pause;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_enable" *)
  (* X_INTERFACE_MODE = "slave flowctrl_tx" *)
  input [8:0]ctl_tx_pause_enable;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta0" *)
  input [15:0]ctl_tx_pause_quanta0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta1" *)
  input [15:0]ctl_tx_pause_quanta1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta2" *)
  input [15:0]ctl_tx_pause_quanta2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta3" *)
  input [15:0]ctl_tx_pause_quanta3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta4" *)
  input [15:0]ctl_tx_pause_quanta4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta5" *)
  input [15:0]ctl_tx_pause_quanta5;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta6" *)
  input [15:0]ctl_tx_pause_quanta6;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta7" *)
  input [15:0]ctl_tx_pause_quanta7;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_quanta8" *)
  input [15:0]ctl_tx_pause_quanta8;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer0" *)
  input [15:0]ctl_tx_pause_refresh_timer0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer1" *)
  input [15:0]ctl_tx_pause_refresh_timer1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer2" *)
  input [15:0]ctl_tx_pause_refresh_timer2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer3" *)
  input [15:0]ctl_tx_pause_refresh_timer3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer4" *)
  input [15:0]ctl_tx_pause_refresh_timer4;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer5" *)
  input [15:0]ctl_tx_pause_refresh_timer5;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer6" *)
  input [15:0]ctl_tx_pause_refresh_timer6;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer7" *)
  input [15:0]ctl_tx_pause_refresh_timer7;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_refresh_timer8" *)
  input [15:0]ctl_tx_pause_refresh_timer8;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_pause_req" *)
  input [8:0]ctl_tx_pause_req;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:flowctrl_ports_int:2.0 flowctrl_tx ctl_tx_resend_pause" *)
  input ctl_tx_resend_pause;
  (* X_INTERFACE_IGNORE = "true" *)
  output tx_ovfout;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx tx_rdyout" *)
  (* X_INTERFACE_MODE = "slave lbus_tx" *)
  output tx_rdyout;
  (* X_INTERFACE_IGNORE = "true" *)
  output tx_unfout;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg0_data" *)
  input [127:0]tx_datain0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg1_data" *)
  input [127:0]tx_datain1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg2_data" *)
  input [127:0]tx_datain2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg3_data" *)
  input [127:0]tx_datain3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg0_ena" *)
  input tx_enain0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg1_ena" *)
  input tx_enain1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg2_ena" *)
  input tx_enain2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg3_ena" *)
  input tx_enain3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg0_eop" *)
  input tx_eopin0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg1_eop" *)
  input tx_eopin1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg2_eop" *)
  input tx_eopin2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg3_eop" *)
  input tx_eopin3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg0_err" *)
  input tx_errin0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg1_err" *)
  input tx_errin1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg2_err" *)
  input tx_errin2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg3_err" *)
  input tx_errin3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg0_mty" *)
  input [3:0]tx_mtyin0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg1_mty" *)
  input [3:0]tx_mtyin1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg2_mty" *)
  input [3:0]tx_mtyin2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg3_mty" *)
  input [3:0]tx_mtyin3;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg0_sop" *)
  input tx_sopin0;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg1_sop" *)
  input tx_sopin1;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg2_sop" *)
  input tx_sopin2;
  (* X_INTERFACE_INFO = "xilinx.com:display_cmac_usplus:lbus_ports_int:2.0 lbus_tx lbus_seg3_sop" *)
  input tx_sopin3;
  (* X_INTERFACE_IGNORE = "true" *)
  input [55:0]tx_preamblein;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 usr_tx_reset_port RST" *)
  (* X_INTERFACE_MODE = "master usr_tx_reset_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME usr_tx_reset_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  output usr_tx_reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 core_drp_reset_port RST" *)
  (* X_INTERFACE_MODE = "slave core_drp_reset_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME core_drp_reset_port, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
  input core_drp_reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 drp_clk_port CLK" *)
  (* X_INTERFACE_MODE = "slave drp_clk_port" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME drp_clk_port, ASSOCIATED_RESET core_drp_reset, ASSOCIATED_BUSIF core_drp, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN , ASSOCIATED_PORT , INSERT_VIP 0" *)
  input drp_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:drp:1.0 core_drp DADDR" *)
  (* X_INTERFACE_MODE = "slave core_drp" *)
  input [9:0]drp_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:drp:1.0 core_drp DI" *)
  input [15:0]drp_di;
  (* X_INTERFACE_INFO = "xilinx.com:interface:drp:1.0 core_drp DEN" *)
  input drp_en;
  (* X_INTERFACE_INFO = "xilinx.com:interface:drp:1.0 core_drp DO" *)
  output [15:0]drp_do;
  (* X_INTERFACE_INFO = "xilinx.com:interface:drp:1.0 core_drp DRDY" *)
  output drp_rdy;
  (* X_INTERFACE_INFO = "xilinx.com:interface:drp:1.0 core_drp DWE" *)
  input drp_we;

  // stub module has no contents

endmodule
