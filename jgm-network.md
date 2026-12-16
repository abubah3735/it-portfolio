# JGM | Connecting two simulated offices

## Network design

I used variable-length subnet masks to size IPv4 subnets for each device group. I assigned switch ports to VLANs, configured router-on-a-stick routing between VLANs and connected two simulated offices using a site-to-site VPN.

## Troubleshooting

When the two offices had trouble communicating, I tested reachability with ping, corrected IP assignments and worked on network address translation (NAT). I did not isolate a single confirmed root cause in my notes.

## How I would document a retest

| Test | What the result helps check |
| --- | --- |
| Workstation to local gateway | Local address, VLAN and gateway configuration |
| Workstation to another local VLAN | Routing between local networks |
| Workstation to a remote office host | End-to-end connectivity across the simulated sites |

For each test I would record the endpoints, expected result, observed result and the single change made before retesting. A failed ping alone cannot identify the failing component.
