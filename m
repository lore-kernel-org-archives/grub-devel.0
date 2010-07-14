Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OZ5C6-0007c3-6l
	for mharc-grub-devel@gnu.org; Wed, 14 Jul 2010 12:52:26 -0400
Received: from [140.186.70.92] (port=51480 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OZ5C2-0007aq-Vf
	for grub-devel@gnu.org; Wed, 14 Jul 2010 12:52:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1OZ5C1-0000Eh-FM
	for grub-devel@gnu.org; Wed, 14 Jul 2010 12:52:22 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:59479)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1OZ5C1-0000ES-4W
	for grub-devel@gnu.org; Wed, 14 Jul 2010 12:52:21 -0400
Received: by fxm20 with SMTP id 20so3480011fxm.0
	for <grub-devel@gnu.org>; Wed, 14 Jul 2010 09:52:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	bh=CBJLK1b2GdGCQlTG9ElVHkfvjplPtr20mP6rBIL0Ed4=;
	b=V64XBHfhTYTZs37xmx/DioT15XsdKK28w+z0M9ZsFgsZGloIiHPcKiqb9HP7YSQ5CQ
	mN1ls/0vIeuzP9F/7tYm0HRyZW0gVCSgTml7jXobjHE/7Y62QOWRsBk+WgON+TRkbXxh
	/yPnBCun5ijp2ZOrqGoDB1NG6GPsBmPIM8VRw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	b=lbMq9caVdbH8G25g9tNv2Ud2n/qtQ6fqwa9JHBj96x/MHKqUaVseBv6jCVzUe99JLS
	lwV8ah0jZVUa7u5dNvkQ49LYztmulUgmDHU6LfKEJd2Vam9al2r8hP5lSQOddEkhkNTD
	CwO8DAI97RrlBR8TBJraeDBj1HcO1KzO77t/w=
MIME-Version: 1.0
Received: by 10.239.159.132 with SMTP id y4mr1417685hbc.152.1279126339067; 
	Wed, 14 Jul 2010 09:52:19 -0700 (PDT)
Sender: raphael.bossek@googlemail.com
Received: by 10.239.129.199 with HTTP; Wed, 14 Jul 2010 09:52:19 -0700 (PDT)
Date: Wed, 14 Jul 2010 18:52:19 +0200
X-Google-Sender-Auth: dPikivAvd1p3ow4yMOBh49A1Ao8
Message-ID: <AANLkTimuEVXO54WIN0jcJdaMgteiUA6F-TqGB4IrZqor@mail.gmail.com>
From: Raphael Bossek <bossekr@debian.org>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=001485f27eec1020d6048b5bcf57
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Colin Watson <cjwatson@debian.org>
Subject: [PATCH] Software RAID (fakeraid) support for Linux device mapper
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Jul 2010 16:52:24 -0000

--001485f27eec1020d6048b5bcf57
Content-Type: text/plain; charset=UTF-8

Hi folks,

I'm using Debian GNU/Linux "squeeze/sid" with Linux
2.6.32-5-686-bigmem were my two harddisks are configured in Software
RAID (aka faikraid).
Because faikraid did not work for me especialy since udev version 158
where /dev/mapper/pdc_* are symlinked to /dev/dm-* nodes I tried
myself in coding GRUB and fixed all my issues with the applied patches
(based on 1.98 bzr 20100710 as provided by Debian; 1.98+20100710-1).

1) zcat bossekr-mdraidorlvm.patch.gz | patch -p1
2) zcat bossekr-fakeraid.patch | patch -p1

The solution was to improve the support for /dev/dm- device nodes.

Greetings,
Raphael Bossek

Here some additional information about my setup:

$ cat /proc/cmdline
BOOT_IMAGE=/boot/vmlinuz-2.6.32-5-686-bigmem
root=UUID=081cf388-6820-4843-a4d5-9f0d4be424ef ro quiet splash

$ cat /proc/self/mountinfo
14 19 0:0 / /sys rw,nosuid,nodev,noexec,relatime - sysfs none rw
15 19 0:3 / /proc rw,nosuid,nodev,noexec,relatime - proc none rw
16 19 0:5 / /dev rw,relatime - devtmpfs none
rw,size=2064088k,nr_inodes=212971,mode=755
17 16 0:11 / /dev/pts rw,nosuid,noexec,relatime - devpts none
rw,gid=5,mode=620,ptmxmode=000
19 1 254:3 / / rw,relatime - ext4
/dev/disk/by-uuid/081cf388-6820-4843-a4d5-9f0d4be424ef
rw,errors=remount-ro,barrier=1,data=ordered
20 19 0:15 / /lib/init/rw rw,nosuid,relatime - tmpfs tmpfs rw,mode=755
21 16 0:16 / /dev/shm rw,nosuid,nodev,relatime - tmpfs tmpfs rw
23 19 0:17 / /var/lib/nfs/rpc_pipefs rw,relatime - rpc_pipefs rpc_pipefs rw
24 14 0:18 / /sys/fs/fuse/connections rw,relatime - fusectl fusectl rw
25 15 0:19 / /proc/fs/nfsd rw,relatime - nfsd nfsd rw
26 15 0:20 / /proc/sys/fs/binfmt_misc rw,nosuid,nodev,noexec,relatime
- binfmt_misc binfmt_misc rw

$ ls -1l /dev/mapper/
crw------- 1 root root 10, 59 Jul 14 12:56 control
lrwxrwxrwx 1 root root      7 Jul 14 12:56 pdc_fcgchefh -> ../dm-0
lrwxrwxrwx 1 root root      7 Jul 14 12:56 pdc_fcgchefh1 -> ../dm-1
lrwxrwxrwx 1 root root      7 Jul 14 12:56 pdc_fcgchefh2 -> ../dm-2
lrwxrwxrwx 1 root root      7 Jul 14 12:56 pdc_fcgchefh3 -> ../dm-3

$ ls -1l /dev/dm-*
brw-rw---- 1 root disk 254, 0 14. Jul 11:45 /dev/dm-0
brw-rw---- 1 root disk 254, 1 14. Jul 10:56 /dev/dm-1
brw-rw---- 1 root disk 254, 2 14. Jul 10:56 /dev/dm-2
brw-rw---- 1 root disk 254, 3 14. Jul 10:56 /dev/dm-3

--001485f27eec1020d6048b5bcf57
Content-Type: application/x-gzip; name="bossekr-fakeraid.patch.gz"
Content-Disposition: attachment; filename="bossekr-fakeraid.patch.gz"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gbmeq38f2

H4sICHrnPUwAA2Jvc3Nla3ItZmFrZXJhaWQucGF0Y2gAvVZrb5tIFP1cfsVNKlV2AMPwMJAoUpzE
u7Gal+wkWmm1QhgGezY8LBjaWm3/+94B4sfWbrJa7VoJiWeGc++598ycGWUR/XIMs6KaGirpea5s
6ETXHaJrz7TINJpW2ozyIs95L5RO//1HUlV1V7heXrDZjpjvxAJVd1RiAXGOCTm2vZ7puJbn9Ukf
ZN3QdUmW5TdS2IJzj83+se70XNOyPNNzrBbu7AxU11AQHZ+GCWdnEnyXQIL3LI5oDL6fsKz64vuS
XPKAsxBYxiVZZOBXnCU+K/2IfmIhTYPFghbQCfOs5BDOgwKO8noSQQLOCzatOPV96HSqrCpp1O12
JfmrJLeRrgZPQ/9y+DS6GPo3g/v74ViSocFZBHz++/3g4QonfvvjRJLFjHYEo4hmnMVLCIMsz1gY
JJAFKYU4L6BJCmhv1hOr4Qg0HNIiVj5r06VaVSzSdJeEsem6at81dNVyLVMNrMhWvViPrCm1DAvz
YiUEUC7TaZ4ge6zGM/C8BUtVE/JiE7+pgraIQj8OZ+GcxnPzVYgjTUCwGDoHUNAgEXyh0xRPqdmL
UmEQnOVVkQFpa9B+PYCSF1mYLqAjFitw+IJ9qIDbxcXvaVLSjTf0eiyLWCzJdbuxmhPsL2fZDMo8
pXwu/sszTHzKi7iEmCW0XJacphAkn4Nl2UIJap9YwSssflNzSSSaBn/mhZayLBftYwUUmBjKg8+D
DB+05gkVbskiWYpQzbsKTGkYoDqaqLU8iWkpHsjEJihToc/mExeUQgeTQH7tEH6BU7h9vL7GIUlt
BkVZ62zg4BT0rqS+Q4Uiz4qeCNZZzn9gIBqivoCWdIGgWGD8gc60ikGGMK8yjmUGFQ7X4esG4vKu
BOsYDYU6d5n0bWSyplC/MPFHk/Prj9Apea/kfppHtLuFsM5ymuTh80aO0Iji7xzhwweUxE+2aPNN
aOpttZC3C4yFiKrFCqblL2QkuNrEFVxt01aI3pJF7Is5xdzFzhwPRpc9qPNvMt/KNI2KgEUv6heV
2ND9r+PHc3FG+IPzycN4cPEwurv1Bd76TFjHafMXpJF1E1HeEXG7Nqu48mtxL2+QebuJoGV5m0Mw
xfoEIWe4eWLUSdREHu13H5aFSRVRTcxtHeHz/96F9sfe4UZ6z/N0W+97xHnFjf4RrNezdMPyLMd2
NlzJMIWM8ElIq6KdXbi9ux0qe2evn272TwrhKK/4z57OKxtH6p4l/ng4GY4R8+FqNPGfBtePQ0z2
4Ze78eNkqKyOX/guzqrWL2tdzipalr6oVivNbU+NWIFb7idyWt0E5nnJhd/9r7eZddCdnSaeh522
jdcE9Fa8XcohxHYUHGj/CvGs7jM7utyebeI+EaM1oVnXfn15owqBtMdIs4k3LKWzstzD1vPRaxcK
OF04FT7T3TybNwz6h9Xfvm3692Fj2jhl1i7wFX/Rg5qrF66qQg5R6nNhfkf1c2V4uK7Cy5lp+FzY
rwLovifSX5vBYt/2CgAA
--001485f27eec1020d6048b5bcf57
Content-Type: application/x-gzip; name="bossekr-mdraidorlvm.patch.gz"
Content-Disposition: attachment; filename="bossekr-mdraidorlvm.patch.gz"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gbmeqsef3

H4sICE3SPUwAA2Jvc3Nla3ItbWRyYWlkb3Jsdm0ucGF0Y2gApZJfa9swFMWfp09x20Gxo9iWPDuO
EwpJ2zEC+wNZ11fh2EoiGstBkUOh9LtPiltvoW5WmF/04Kt7zu8czWTBH0awUvUi9KifDnFIKCEJ
JcE9VzLgZR2suFZVpf0cXf7/hzzP65LzKyVWHZof7IBHEo9GQAcjQkfR0I/jKKYhiQlgEhKCMMbv
RDhal4xIPIoGfpRGg5B+Gr6sm0zAixLSHwK2RwqTCQIAxXWtJFQ7VvD9GMETAoQ/imXBl8DYRsj6
gTEEO51pkYOQGnnWFKu12DBhbpUqEwU4eSV3GvJ1pqDXLHMRPprc7MvuMXi0RsQSnDOjo2RebsFp
fvbhPDBHUGbbLVeB3ItCZOy8DzR1XXurBaDjhjBN+tQipsN+GB8zkhe8v2COLZbFCZhHhNtVbxst
jLnEHSP8ZGLkshBLhNFBCv5ImebsJZYtzJos16KSXaKmgExrJRa15ow5Ti3rHS9ct4nsdUkAQQ+u
1zy/h2Wl4OvdNx+gF7Tpng7Xphq6yDukChcXBrKz6TaQtwYPRbfltlOn1cttptfWQuLC2SWQ43a/
zH9dsZvPd2x69fN2Pr2+nf34zgyfafQV9nw6u2m4vX9wN10dSOxc51N45niHHatr/DyXDug3DEyT
i4YEAAA=
--001485f27eec1020d6048b5bcf57--

