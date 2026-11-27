# Packet Broker Release 9

New features

   * Egress packet mirroring

     Packets mirrored on egress contain all changes to the packets
     applied by the forwarding algorithm

   * L2 and protocol/next-header matching rules for flow mirrors

     Flow mirror configurations now have a "match" property that
     selects either L2 or L3 matching rules. L2 maching can be
     performed on source/destination addresses and the Ethertype. L3
     matches can now include a match on the IP protocol/IPv6
     next-header fields.

   * Monitor-session configuration section

     Properties of monitor sessions include egress port, packet
     truncation and optional encapsulation (ERSPAN). A flow mirror
     rule is associated with exactly one monitor session to determine
     how mirrored packets are handled.

   * ERSPAN type II encapsulation for mirrored packets

     L2/L3 headers for ERSPAN are currently defined statically.

   * Dynamic flow mirror rules

     Flow mirror rules can be added and removed dynamically with the
     new `brokerctl` commands `add flow-mirror`, `remove
     flow-mirror`. Together with ERSPAN encapsulation, this enables
     "remote flow mirroring" where mirrored packets are transported to
     a central point for collection and analysis.

   * System configuration section

     The new `system` section assigns MAC addresses to SerDes lanes
     and defines a pool of MAC addresses that can be used by the
     control plane. It also defines IPv4/IPv6 addresses to be used as
     source for ERSPAN sessions.

   * `accept` rule for VLAN matching on ingress

     Previously, it was necessary to use a "noop" rewrite rule to pass
     a VLAN on unchanged. The new `accept` rule makes this easier.

   * Recognize DCCP/SCTP as port-based protocols

     DCCP and SCTP use the same 16-bit port numbers in their base
     headers as UDP/TCP. These protocols are now also subject to
     5-tuple hashing in egress groups and port matching in flow mirror
     rules.

   * Dual-stack configd control socket

     The interface between `brokerctl` and `configd` is now properly
     dual-stack.

Changes

   * Remove explicit dependencies on Tofino 1/2 architectures

     The configuration now only accepts symbolic port names everywhere
     in the configuration ("named ports"). To this end, the Eth CPU
     ports are named `EthCPU<n>` and the PCIe CPU port is named
     `PCIeCPU`. The latter is only allowed in monitor session
     destinations and the `deflect-on-drop` feature.

   * Avoid forwarding-affecting changes during dynamic updates

     After applying dynamic updates of source filters or flow mirrors,
     only the relevant P4 tables are updated to avoid any impact on
     the forwarding path. Complete configuration reloads still clear
     and re-program all tables.

   * Automatic roll-back after failed state change

     After a change of configuration, all syntactic and semantic
     errors should be caught before the new configuration is
     programmed into the hardware. Failures at that point are
     unexpected and an indication of a bug in the control-plane. If
     this happens anyway, the system attempts to revert to the
     previously active configuration. Only when this fails as well is
     the data-plane left in an inconsistent/unknown state that
     requires operator intervention.

   * Split the JSON schema into sub-schemas

     The schema against which the configuration is validated is split
     into logical parts pertaining to the major sections of the
     configuration. This makes the schema more readable and allows the
     code to be factorized accordingly.
