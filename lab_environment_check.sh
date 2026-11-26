# Virtual Lab Setup — VirtualWorks Task 2

**Internship:** Ethical Hacking (VirtualWorks)  
**Task ID:** `task2`  
**Topic:** Virtual Lab Setup (Kali Linux & Controlled Environments)

---

## 1. Overview of Virtual Lab Setup

A virtual lab isolates security testing and penetration-testing practice inside virtual machines (VMs) running on a hypervisor (such as VirtualBox or VMware) rather than directly on a host operating system.

### Key Components
- **Host Machine:** Runs the virtualization software and manages hardware resources (CPU, RAM, disk, network adapters).
- **Kali Linux VM:** Attacker/testing VM equipped with security assessment and networking tools.
- **Target / Practice VM (Optional):** Isolated test machine or lab target used to practice scanning and defensive analysis safely.
- **Virtual Network Mode:** Configured intentionally (such as **Host-Only** or **Internal / NAT Network**) to control traffic flow.

---

## 2. Installing Kali Linux via Virtualization

1. **Download Official Image:** Obtain the official Kali Linux VM image or ISO from `kali.org` and verify its checksum.
2. **Create & Configure VM:** Allocate sufficient RAM (typically 4 GB or more), virtual disk space, and processor cores without starving the host OS.
3. **Set Network Isolation:** Use a NAT or isolated virtual lab network when practicing rather than exposing test VMs directly to untrusted networks.
4. **Post-Install Baseline:** Update packages (`sudo apt update && sudo apt upgrade -y`), take a snapshot before major changes, and record IP/network details.

---

## 3. Why Controlled Environments Matter in Ethical Hacking

- **Legal & Ethical Safety:** Prevents accidental scanning, probing, or disruption of unauthorized external systems or networks.
- **Host & Data Protection:** Keeps malware, misconfigurations, or experimental tools contained inside isolated virtual disks and snapshots.
- **Reproducibility & Snapshots:** Lets you revert cleanly to a known good state if a configuration or lab exercise breaks something.
- **Realistic Practice:** Allows safe testing of networking, firewall rules, packet capture, and vulnerability workflows end to end.

---

## 4. Environment Verification Script

See [`lab_environment_check.sh`](./lab_environment_check.sh) for a basic non-intrusive check of OS, IP address, connectivity, and virtualization status inside your lab VM.
