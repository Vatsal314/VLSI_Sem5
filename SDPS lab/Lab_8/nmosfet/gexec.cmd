# project name
name nmosfet
# execution graph
job 3   -post { extract_vars "$nodedir" n3_des.out 3 }  -o n3_des "sdevice pp3_des.cmd"
job 2   -post { extract_vars "$nodedir" n2_des.out 2 }  -o n2_des "sdevice pp2_des.cmd"
job 1   -post {  extract_vars "$nodedir" n1_fps.out 1; catch {os_cp "n1_mdr.cmd" "n1_msh.cmd"}; catch {os_cp "n1_mdr.bnd" "n1_msh.bnd"} }  -o n1_fps "sprocess -u -b n1_fps.cmd"
check sprocess_fps.cmd 1759206149
check sdevice_des.cmd 1759209984
check global_tooldb 1748002656
check gtree.dat 1759207331
# included files
