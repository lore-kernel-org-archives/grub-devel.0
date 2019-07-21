Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hp9YM-0001FI-Mu
	for mharc-grub-devel@gnu.org; Sun, 21 Jul 2019 06:58:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36987)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <kevin.m.buckley@gmail.com>) id 1hp9YJ-0001FB-EV
 for grub-devel@gnu.org; Sun, 21 Jul 2019 06:58:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <kevin.m.buckley@gmail.com>) id 1hp9YH-0000nQ-Fv
 for grub-devel@gnu.org; Sun, 21 Jul 2019 06:58:51 -0400
Received: from mail-oi1-x242.google.com ([2607:f8b0:4864:20::242]:43198)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <kevin.m.buckley@gmail.com>)
 id 1hp9YF-0000mU-L5
 for grub-devel@gnu.org; Sun, 21 Jul 2019 06:58:47 -0400
Received: by mail-oi1-x242.google.com with SMTP id w79so27580675oif.10
 for <grub-devel@gnu.org>; Sun, 21 Jul 2019 03:58:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=eoBGl5AM6W/jtPmX8tTgNh9GnmYAe2O/t074SALDEeE=;
 b=QdvZLc7xFncCPL3RClzFSmAa2edz5HmKFwBI4LBOZULOjSDredvy27+XfnXQfve7i4
 Hf5eGCBM5S/QAczCJ2K2VZYsR7lxtVVXFQKQC2X5Sm/AFnr2Wv6cvPWjaC14Yt9LPhHI
 9xmHhb/64o4GCp2LFGta8OKX50OP3pc0H5Do6hoOoXWv1bMFMBw2IyacXP42uUOU0Rjs
 cJAl/d39VQ0CMyHi6oSd6UDk/unI8JjB4dM92Vjfx4tTiBzYdXOpWyUvnnRnf090Vvsx
 BW0JCEYWf/EeEy5JZAbtrVItV0hpzRx1BhC0NhkyN7Rwp0fRYcA1dIqBg5W5reIla6QJ
 9N6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=eoBGl5AM6W/jtPmX8tTgNh9GnmYAe2O/t074SALDEeE=;
 b=Vn7ZQHI+7GT7LH1m6DECW1XwNHUePq3b6uC6XGsE5hV+r9cRujU0mQEmTjiybEvlEk
 2+aLe2E7XsXoZzGWo26XqqGyQ+YxF3RsBsD9FTXuAi5JxVZrjBhH2sHmSEaDxsG9ppLR
 2cSg6GHsB1BAeH5LrB7IBD587kg8RzZT0FXfYxhF66YMhz2XF3Kh5XSCWWNobG/Jb2RU
 yMPcLbBwsbqqriFWlPViwpEX6fab+SiZ1eXqCFdQ1WrDjn0BkTHp6I6R7avS3PZ7GMBI
 PEAxikzXYHEqE8xdY2Gq3xr74Q98YbMIJd8C1NyZi80BtCu3nm30XQOA5lewEtSiSC4v
 eoGA==
X-Gm-Message-State: APjAAAXG0mdyg+HUSnj4lmNncZlxg19Y8YbXXwksYy8xKVuL6+uni+/U
 DlpacCe24rJF3kJxq0GgO20oFYKzelRhPg+ZIRv5qmfv2qw=
X-Google-Smtp-Source: APXvYqyEruCprZ0MZsS8aadm4TDiwlkl8I1MkpVe9XJ/LOwI83fd3TzDBzJCF1FCiQlleDVXu/IF2VQxg64AI+evRQI=
X-Received: by 2002:aca:5246:: with SMTP id g67mr29199021oib.116.1563706726533; 
 Sun, 21 Jul 2019 03:58:46 -0700 (PDT)
MIME-Version: 1.0
From: Kevin Buckley <kevin.m.buckley@gmail.com>
Date: Sun, 21 Jul 2019 18:58:35 +0800
Message-ID: <CAKJd7RPjRQs45fyr7+1v7ZwYagJ-2V53tHoF1JnELjyo-y2ckw@mail.gmail.com>
Subject: Grub2.02 installed with Pythin 3, boots Xen Dom0 but not Xen DomU-s
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::242
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Jul 2019 10:58:53 -0000

Hi there,

this may well fall into a "Grub2 should not be run under Python3"
basket, hence not submitting a bug at savannah, however the fact
that my Grub appears to allow me to boot my Dom0 system, but not
boot my Xen DomU-s, has me thinking there's more to it than that.


OK, so I am trying to build an LFS (Linux From Scratch) system that
will serve as a basic Xen Dom0.

You can see the way things have been compiled, including my UEFI-aware
Grub, here (Very much a WIP)

  http://youvegotbuckleys.org.nz/LFS/LFS-BOOK.html


Suffice it to say that the LFS Grub boots either of the two
UEFI enties (non-Xen and Dom0) I have so as to bring up the
system.


I also have a couple of VBD-backed DomU-s that I can bring up,
using the pygrub from either an Ubuntu 1404, or a Centos 6.10
with Xen4Centos, Dom0.

When I come to try and have my LFS Xen's pygrub boot the VBD-backed
DomU, I get errors of the form


# cat /mnt/var/log/xen/bootloader.4.log
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
Traceback (most recent call last):
  File "/usr/lib/xen/bin/pygrub", line 928, in <module>
    raise RuntimeError("Unable to find partition containing kernel")
RuntimeError: Unable to find partition containing kernel

I originally thought that this might be down to my using a Xen
source from the Xen Git repo that was in beyond 4.12 (which I
needed so to get a Xen that was happy with just Python3. See
 https://lists.xenproject.org/archives/html/xen-devel/2019-04/msg00996.html
) and had prhaps had tripped over a regression, as that error used
to be a problem with Xen (if you go back far enough).


However I have since tracked down my problem to the pygrub, in
that if I point pygrub to the start of the partition in the VBD
that has the grub.cfg in it, I see the following failure to parse
the config file:


bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
--list-entries /dev/vg_xen_vbds/lv_4g_02
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
Traceback (most recent call last):
  File "/usr/lib/xen/bin/pygrub", line 907, in <module>
    chosencfg = run_grub(file, entry, fs, incfg["args"])
  File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
    g = Grub(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 249, in __init__
    self.read_config(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 460, in read_config
    self.cf.parse(buf)
  File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 376, in parse
    lines = buf.split("\n")
TypeError: a bytes-like object is required, not 'str'


whereas if I do the same with the pygrub from the CentOs6.10/Xen4Centos
environment, I see


/usr/bin/pygrub  --debug --offset=1048576 --list-entries
/dev/vg_xen_vbds/lv_4g_02
title: Ubuntu
  root: None
  kernel: /boot/vmlinuz-4.4.0-31-generic
  args: root=/dev/xvda1 ro  quiet splash $vt_handoff
  initrd: /boot/initrd.img-4.4.0-31-generic
title: Ubuntu, with Linux 4.4.0-31-generic
  root: None
  kernel: /boot/vmlinuz-4.4.0-31-generic
  args: root=UUID=5556a819-ced8-4864-9e7f-73792570703e ro  quiet
splash $vt_handoff
  initrd: /boot/initrd.img-4.4.0-31-generic
title: Ubuntu, with Linux 4.4.0-31-generic (recovery mode)
  root: None
  kernel: /boot/vmlinuz-4.4.0-31-generic
  args: root=UUID=5556a819-ced8-4864-9e7f-73792570703e ro recovery nomodeset
  initrd: /boot/initrd.img-4.4.0-31-generic
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
INFO:root:Ignored directive if
INFO:root:Ignored directive load_env
INFO:root:Ignored directive fi
INFO:root:Ignored directive if
WARNING:root:grub2's saved_entry/next_entry not supported
INFO:root:Ignored directive save_env
...


and it goes on and suceeds.

Ok, so then I went hunting around for the cause of the error
I was seeing on the LFS system and got pointed towards the
cause being a Pythin2->3 issue, with the way 3 now differentiates
between strings and bytes.


FWIW, I tried making some changes to the GrubConf.py file but only
seemed to see more worms coming out of each can that I opened. The
first of my attempted changes was to try and decode the buffer but
that seems to have moved me off onto another error again, whilst the
second line of attack, where I tried to leave the buffer as "bytes"
whilst altering the operations on it to be "byte-aware" only
compilacted things further.

The odd things for me is that the same pygrub that can boot my
LFS system doesn't appear to be failing.

I present the chnages that I made and the resulting errors from
my attempts to point pygrub at the partition with the grub.cfg
file on here:

bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
--list-entries /dev/vg_xen_vbds/lv_4g_02
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
Traceback (most recent call last):
  File "/usr/lib/xen/bin/pygrub", line 907, in <module>
    chosencfg = run_grub(file, entry, fs, incfg["args"])
  File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
    g = Grub(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 249, in __init__
    self.read_config(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 460, in read_config
    self.cf.parse(buf)
  File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 376, in parse
    lines = buf.split("\n")
TypeError: a bytes-like object is required, not 'str'

bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +376

bash-5.0# diff  GrubConf.py /usr/lib/python3.7/site-packages/grub/GrubConf.py
376c376
<             lines = buf.split("\n")
---
>             lines = buf.decode().split("\n")


bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
--list-entries /dev/vg_xen_vbds/lv_4g_02
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
INFO:root:Ignored directive if
INFO:root:Ignored directive load_env
INFO:root:Ignored directive fi
INFO:root:Ignored directive if
WARNING:root:grub2's saved_entry/next_entry not supported
Traceback (most recent call last):
  File "/usr/lib/xen/bin/pygrub", line 907, in <module>
    chosencfg = run_grub(file, entry, fs, incfg["args"])
  File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
    g = Grub(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 249, in __init__
    self.read_config(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 460, in read_config
    self.cf.parse(buf)
  File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 440, in parse
    setattr(self, self.commands[com], arg_strip)
  File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 238,
in _set_default
    if self._default < 0:
TypeError: '<' not supported between instances of 'str' and 'int'


Hmmm?

So now try going back and try keeping things as "bytes"
for as long as possible


bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +376

bash-5.0# diff  GrubConf.py /usr/lib/python3.7/site-packages/grub/GrubConf.py
376c376
<             lines = buf.split("\n")
---
>             lines = buf.split(b"\n")

bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
--list-entries /dev/vg_xen_vbds/lv_4g_02
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
Traceback (most recent call last):
  File "/usr/lib/xen/bin/pygrub", line 907, in <module>
    chosencfg = run_grub(file, entry, fs, incfg["args"])
  File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
    g = Grub(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 249, in __init__
    self.read_config(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 460, in read_config
    self.cf.parse(buf)
  File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 388, in parse
    if l.startswith('#'):
TypeError: startswith first arg must be bytes or a tuple of bytes, not str


bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +388

bash-5.0# diff  GrubConf.py /usr/lib/python3.7/site-packages/grub/GrubConf.py
376c376
<             lines = buf.split("\n")
---
>             lines = buf.split(b"\n")
388c388
<             if l.startswith('#'):
---
>             if l.startswith(b'#'):


bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
--list-entries /dev/vg_xen_vbds/lv_4g_02
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
Traceback (most recent call last):
  File "/usr/lib/xen/bin/pygrub", line 907, in <module>
    chosencfg = run_grub(file, entry, fs, incfg["args"])
  File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
    g = Grub(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 249, in __init__
    self.read_config(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 460, in read_config
    self.cf.parse(buf)
  File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 392, in parse
    if l.startswith('function'):
TypeError: startswith first arg must be bytes or a tuple of bytes, not str


bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +392


bash-5.0# diff  GrubConf.py /usr/lib/python3.7/site-packages/grub/GrubConf.py
376c376
<             lines = buf.split("\n")
---
>             lines = buf.split(b"\n")
388c388
<             if l.startswith('#'):
---
>             if l.startswith(b'#'):
392c392
<             if l.startswith('function'):
---
>             if l.startswith(b'function'):

bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
--list-entries /dev/vg_xen_vbds/lv_4g_02
Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
Traceback (most recent call last):
  File "/usr/lib/xen/bin/pygrub", line 907, in <module>
    chosencfg = run_grub(file, entry, fs, incfg["args"])
  File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
    g = Grub(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 249, in __init__
    self.read_config(file, fs)
  File "/usr/lib/xen/bin/pygrub", line 460, in read_config
    self.cf.parse(buf)
  File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 401, in parse
    title_match = re.match('^menuentry ["\'](.*?)["\'] (.*){', l)
  File "/usr/lib/python3.7/re.py", line 173, in match
    return _compile(pattern, flags).match(string)
TypeError: cannot use a string pattern on a bytes-like object


Hmmm?

This looks like something a bit harder to transpose into
a "bytes" paradigm.

Any ideas as to why my pythin3 Grub works in some cases but not
in others?

Kevin Buckley.

