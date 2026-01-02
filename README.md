*This project has been created as part of the 42 curriculum by houkaamo.*

# Born2BeRoot

## Description
Born2BeRoot introduces us to the world of virtualization and system administration.
Through this project, we learn how to install, configure, and secure a Linux operating system inside a virtual machine.

The main goals of this project are to:
- Understand virtualization and how virtual machines work
- Learn the fundamentals of Linux system administration
- Configure users, groups, and sudo permissions
- Apply basic security rules (password policies, firewall, SSH)
- Monitor system resources using scripts

    Basically, We create a server and fully managed it from terminal (no GUI).
---

## Instructions

### Operating System
I used **Debian** for this project.
No graphical interface, just terminal/server mode.

### Installation
1. Create a virtual machine using Virtualbox
2. Install Debian minimal
3. Partition disk using **encrypted LVM**:
4. Add users and set up sudo
5. Configure SSH (custom port 4242, no root login)
6. Configure firewall using **UFW**
7. Create monitoring bash script running via **cron every 10 minutes** using `wall`
    - Script runs automatically with cron
    - Output shows CPU, RAM, disk, users, sudo commands, network info

---

## Technical Choices

### Operating System Choice
- I chose Debian for simplicity it's easier to learn and has large community support.

**Pros:**
- Easy to use for beginners
- Very stable
- Large community and documentation
- lightweight

**Cons:**
- Packages can be older compared to other distros
- Less enterprise-focused

### Paritioning
- Used **encrypted LVM** for security and flexibility.
- Made separate partitions to avoid logs and tmp filling the root filesystem.

### Security
- Strong password policy with `Pam`.
- Sudo logging enabled.
- Firewall with `UFW`.
- `SSH` custom port, no root login.

### User Management
- Root and one regular user
- Regular user added to sudo group

### Bonus Features
I also added the following bonuses:
- Set up a Wordpress website with lighttpd, MariaDB, and PHP.
- Installed Fail2ban service.

---
## Comparisons
### Debian vs Rocky Linux
- **Debian**
  - Stable and easy
  - Big community and lots of tutorials
  - Lightweight
- **Rocky Linux**
  - enterprise-focused
  - more complex, hard to learn
  - Good for RedHat ecosystem

### AppArmor vs SELinux
- **AppArmor**:
  - profile-based → Each program has a **profile** defining what it can access (meaning each program has its own rules that define what it can access.)
  - Easier to configure
  - Default in Debian
- **SELinux**:
  - label-based → Each file/process has a **label** and policies define access (meaning access is controlled using labels assigned to files and processes.)
  - More complex (Hard to manage rules and to maintain)
   - Default in Rocky Linux
### UFW vs firewalld
- **UFW (Uncomplicated Firewall)**:
  - Simple commands
  - Easy for users to allow/block ports
  - Good for small servers
- **firewalld**:
  - More dynamic → firewall rules can be changed while the system is running without restarting
  - More advanced but harder to manage
### VirtualBox vs UTM
- **VirtualBox**: cross-platform, widely used, easy to configure
- **UTM**: macOS only, optimized for Apple Silicon

## Resources

- 42 Born2beRoot Subject PDF
- **Articles**:
  - [https://noreply.gitbook.io/born2beroot](https://noreply.gitbook.io/born2beroot)  
  - [https://medium.com/@makhlouf.yasmine1/are-you-born-to-be-root-5005f303108a](https://medium.com/@makhlouf.yasmine1/are-you-born-to-be-root-5005f303108a)

- **Tutorials**:
  - [https://www.youtube.com/watch?v=WMy3OzvBWc0](https://www.youtube.com/watch?v=WMy3OzvBWc0)
  - [https://www.youtube.com/watch?v=gojeTqXdBH0](https://www.youtube.com/watch?v=gojeTqXdBH0t)
  - [https://www.youtube.com/watch?v=gojeTqXdBH0](https://www.youtube.com/watch?v=8f2Zsb89uoM&t=6560s)
## Use of AI
AI tools were used for:
- Clarifying Linux concepts
- Unserstand commands

