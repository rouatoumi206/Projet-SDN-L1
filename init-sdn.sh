#!/bin/bash
service openvswitch-switch start
ovs-vsctl --if-exists del-br br-int
ovs-vsctl add-br br-int
ovs-vsctl set-controller br-int tcp:172.33.0.2:6653
ovs-vsctl set bridge br-int protocols=OpenFlow13
echo "[✓] OVS connecté à Ryu"
ovs-vsctl show
sleep infinity