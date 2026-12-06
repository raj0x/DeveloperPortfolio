# Linux System Profile

| Component | Specification |
|---|---|
| CPU model | AMD Ryzen AI 7 350 w/ Radeon 860M |
| Number of physical cores | 8 |
| Logical CPUs | 16 |
| Total RAM | 11Gi |
| Available RAM | 10Gi |
| Primary storage device | /dev/sdd |
| Primary storage size | 1T |
| Primary storage model | Virtual Disk |
| Primary storage type | HDD / rotational device |
| Root filesystem usage | 1007G total, 1.6G used, 955G available |
| Operating system | Ubuntu 26.04.1 LTS |
| Kernel version | 6.18.58.1-microsoft-standard-WSL2 |

> Note: These values describe the Linux environment where the commands were run. In WSL or a virtual machine, Linux may report virtualized hardware or storage. Do not treat an unknown disk type as confirmed SSD/HDD; inspect the device details or ask your instructor how to report a virtual disk.

### Full kernel/system identification (uname -a)

Linux LAPTOP-I8HQM33B 6.18.58.1-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Tue Oct 27 00:24:11 UTC 2026 x86_64 GNU/Linux

### Storage device details (lsblk)

~~~text
NAME   SIZE TYPE ROTA MODEL        MOUNTPOINTS
sda  722.9M disk    1 Virtual Disk 
sdb   97.4M disk    1 Virtual Disk /usr/src/linux-headers-6.18.58.1-microsoft-standard-WSL2
sdc      3G disk    1 Virtual Disk [SWAP]
sdd      1T disk    1 Virtual Disk /mnt/wslg/distro
                                   /
~~~

## Binary Number Representation

### Decimal 75 to binary

~~~text
75 ÷ 2 = 37 remainder 1
37 ÷ 2 = 18 remainder 1
18 ÷ 2 =  9 remainder 0
 9 ÷ 2 =  4 remainder 1
 4 ÷ 2 =  2 remainder 0
 2 ÷ 2 =  1 remainder 0
 1 ÷ 2 =  0 remainder 1
~~~

Read the remainders from bottom to top: **75 = 1001011₂**.

### Binary 110101 to decimal

~~~text
1 × 2⁵ = 32
1 × 2⁴ = 16
0 × 2³ =  0
1 × 2² =  4
0 × 2¹ =  0
1 × 2⁰ =  1
Total = 53
~~~

Therefore, **110101₂ = 53₁₀**.

### Why computers use binary

Computers use binary because electronic circuits can reliably represent two states, such as ON and OFF, represented by 1 and 0.
