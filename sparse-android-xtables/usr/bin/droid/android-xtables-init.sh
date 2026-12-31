#!/bin/sh

# Provide the OEM filter hooks normally set up by Android netd.
# Leave any existing vendor rules in place.
setup_oem_chain()
{
    base_chain=$1
    oem_chain=$2

    "$xtables" -w -S "$oem_chain" >/dev/null 2>&1 ||
        "$xtables" -w -N "$oem_chain" || return 1

    "$xtables" -w -C "$base_chain" -j "$oem_chain" >/dev/null 2>&1 ||
        "$xtables" -w -I "$base_chain" 1 -j "$oem_chain"
}

status=0
for xtables in /sbin/iptables /sbin/ip6tables; do
    setup_oem_chain INPUT oem_in || status=1
    setup_oem_chain OUTPUT oem_out || status=1
done
exit "$status"
