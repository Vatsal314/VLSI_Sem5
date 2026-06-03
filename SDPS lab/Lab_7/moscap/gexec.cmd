# project name
name moscap
# execution graph
job 8   -post { extract_vars "$nodedir" n8_des.out 8 }  -o n8_des "sdevice pp8_des.cmd"
job 16   -post { extract_vars "$nodedir" n16_des.out 16 }  -o n16_des "sdevice pp16_des.cmd"
job 20   -post { extract_vars "$nodedir" n20_des.out 20 }  -o n20_des "sdevice pp20_des.cmd"
job 24   -post { extract_vars "$nodedir" n24_des.out 24 }  -o n24_des "sdevice pp24_des.cmd"
job 1   -post {  extract_vars "$nodedir" n1_fps.out 1; catch {os_cp "n1_mdr.cmd" "n1_msh.cmd"}; catch {os_cp "n1_mdr.bnd" "n1_msh.bnd"} }  -o n1_fps "sprocess -u -b n1_fps.cmd"
job 3   -post {  extract_vars "$nodedir" n3_fps.out 3; catch {os_cp "n3_mdr.cmd" "n3_msh.cmd"}; catch {os_cp "n3_mdr.bnd" "n3_msh.bnd"} }  -o n3_fps "sprocess -u -b n3_fps.cmd"
job 4   -post {  extract_vars "$nodedir" n4_fps.out 4; catch {os_cp "n4_mdr.cmd" "n4_msh.cmd"}; catch {os_cp "n4_mdr.bnd" "n4_msh.bnd"} }  -o n4_fps "sprocess -u -b n4_fps.cmd"
job 5   -post {  extract_vars "$nodedir" n5_fps.out 5; catch {os_cp "n5_mdr.cmd" "n5_msh.cmd"}; catch {os_cp "n5_mdr.bnd" "n5_msh.bnd"} }  -o n5_fps "sprocess -u -b n5_fps.cmd"
check sprocess_fps.cmd 1758601127
check sdevice_des.cmd 1758604034
check global_tooldb 1748002656
check gtree.dat 1758604050
# included files
