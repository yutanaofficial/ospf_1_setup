#!/usr/bin/env bash

topo="clab-01_ospf_setup"

testping() {
  # echo -n "Ping $1  -> $2  "
  dest=$2
  docker exec -it $topo-$1 ping -c1 -W1 ${!dest} > /dev/null
  if [ $? -eq 0 ]; then echo -n "   ok  "; else echo -e -n " \033[31m FAIL \033[0m"; fi
}

pingall() {
  nodes=$1
  # Create Header Line
  echo -n "    "
  for dest in ${nodes}; do
  printf "%-7s" ${dest}
  done
  echo ""
  #
  # Now go through each source
  for source in ${nodes}; do
    echo -n "${source}"
    for dest in ${nodes}; do
      if [ ${source} = ${dest} ]; then
        echo -n "  ---- "
      else
        testping ${source} ${dest}
      fi
    done
    echo ""
  done 
}

nodes="h1 r1 h2 r2 h3 r3"

echo "Ping from each Host to each other host"
echo ""
echo "IPv4:"
h1="192.168.1.10"
h2="192.168.2.10"
h3="192.168.3.10"
r1="192.168.0.1"
r2="192.168.0.2"
r3="192.168.0.3"
pingall "${nodes}"
#

