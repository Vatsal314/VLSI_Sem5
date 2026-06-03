# project name
name pmos
# execution graph
job 2   -post { extract_vars "$nodedir" n2_des.out 2 }  -o n2_des "sdevice pp2_des.cmd"
job 1   -post {  extract_vars "$nodedir" n1_fps.out 1; catch {os_cp "n1_mdr.cmd" "n1_msh.cmd"}; catch {os_cp "n1_mdr.bnd" "n1_msh.bnd"} }  -o n1_fps "sprocess -u -b n1_fps.cmd"
check sprocess_fps.cmd 1759811566
check sdevice_des.cmd 1759813877
check global_tooldb 1748002656
check gtree.dat 1759813846
# included files
