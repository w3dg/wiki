# SSH Setup

**On remote,** SSH must be installed and running

```bash
sudo apt install openssh-server # also maybe openssh-client
```

check if its running or not

```bash
sudo systemctl status ssh
```

enable if not running

```bash
sudo systemctl enable --now ssh # enable and start it now
```

Firewalls? Allow for ssh connections on the computer, (also check for network based firewalls)

```bash
sudo systemctl status ufw # check if enabled and running
sudo ufw allow ssh # allow ssh on the machine firewall
```

---

SSH into the remote machine

```bash
ssh user@ip
ssh user@hostname

# eg.
# ssh dg@192.168.1.106
```

![](./Untitled.png)

Accept the fingerprint

> *IMPORTANT NOTE: If you ever see the message for fingerprint again on the same machine that you've connected from before, but you have not done anything on the server such that it could change, **DONT CONNECT VIA SSH**. YOU ARE IN A **MAN IN THE MIDDLE ATTACK**. THATS **NOT** THE MACHINE YOU THINK YOU ARE CONNECTING TO, SOMEONE MALICIOUS MIGHT BE IN THE MIDDLE.*

![](./Untitled-1.png)

You should be logged in to the remote machine as the user

---

## Updates / Upgrade the system

```bash
apt update -y && apt upgrade -y
```

Change the root users password

```bash
passwd root
```

Add local user and give them sudo permissions

```bash
adduser username
```

```bash
usermod -aG sudo dg
usermod -aG wheel dg
```

Logout and login as  a normal user

```bash
ssh dg@ipaddress
```

## Setup ssh keys

Generate on the LOCAL machine

[https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

### Add it to `authorized_keys` on the remote machine

1. Use the `ssh-copy-id` command

_It's a shell script actually._

```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub user@remote_host

# Or over a different port
ssh-copy-id -i ~/.ssh/id_ed25519.pub -p 2222 user@remote_host
```

Copy it over ssh

```bash

cat ~/.ssh/id_ed25519.pub | ssh user@remote_host "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
```

Manually copy it

```bash
mkdir ~/.ssh
cd ~/.ssh
touch authorized_keys
echo <copiedcontent> >> authorized_keys
```

Now exit and we can log back in without providing any password, it uses our keys to check if we are there or not.

### Quick reference for `ssh-copy-id`

- Copy default key `ssh-copy-id user@host`
- Copy specific key `ssh-copy-id -i ~/.ssh/key.pub user@host`
- Use non-standard port `ssh-copy-id -p 2222 user@host`
- Dry run `ssh-copy-id -n user@host`
- Force copy `ssh-copy-id -f user@host`

## Disable password login via ssh entirely

![Untitled](./Untitled-2.png)

```bash
PasswordAuthentication no
PubKeyAuthentication yes
```

Now henceforth, we cannot login with a password. Here the public key was for a user `dg` not `root` and we were not allowed for password prompts. We can only login with the ssh keys.

![Untitled](./Untitled-3.png)

## Disable ssh logins for `root` user

```bash
# /etc/ssh/sshd_config
PermitRootLogin no
```

```bash
sudo service restart ssh
```

## Firewall

Lock things down to not expose any more than whats needed

Change default ssh port? 22 as default but can be changed

```bash
# /etc/ssh/sshd_config
Port 4242
```

Unattended upgrades package for servers

---

### Go ahead and work with your machine from this point!
