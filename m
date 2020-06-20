Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jmkMn-0006OR-T8
	for mharc-grub-devel@gnu.org; Sat, 20 Jun 2020 16:45:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50258)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <listsb-grub@bitrate.net>)
 id 1jmkMm-0006NC-MA
 for grub-devel@gnu.org; Sat, 20 Jun 2020 16:45:32 -0400
Received: from [67.199.215.220] (port=48671 helo=mta.dipswitch.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <listsb-grub@bitrate.net>)
 id 1jmkMk-0007Ww-Sn
 for grub-devel@gnu.org; Sat, 20 Jun 2020 16:45:32 -0400
Received: from msa.dipswitch.net (xenon.dipswitch.net [198.19.20.50])
 by mta.dipswitch.net (Postfix) with ESMTPS id 49q6xN16HVz44Px
 for <grub-devel@gnu.org>; Sat, 20 Jun 2020 20:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bitrate.net;
 s=default; t=1592685608;
 bh=4e9Hpw0uX0NayVYFt1fnNJUoUA4FKi4bWB07/fnxjQ4=;
 h=From:Subject:Date:To:From;
 b=CXinZmmR+TcR2tTCTECko55F7/B5WFAtqQKRxv9rBVRZAx6VPDMXlHyu4DqfnhD2h
 BOhEzJsB6KgCHeoWozPYs9lmFwLKvz9ykm4Hl6KVI+MDdj/Qle4jLLoS0xgvSHVafd
 bGcDbvB0nJF0J5kw38OMNAh8jLNbA3GMRBzNXXNA=
Received: from ufo.dipswitch.net (ufo.dipswitch.net [198.19.30.160])
 by msa.dipswitch.net (Postfix) with ESMTPSA id 49q6xM4hjTzGpCs
 for <grub-devel@gnu.org>; Sat, 20 Jun 2020 16:40:07 -0400 (EDT)
From: listsb <listsb-grub@bitrate.net>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Mac OS X Mail 13.4 \(3608.80.23.2.2\))
Subject: grub-install fails with nbd device
Message-Id: <7A009190-44DF-4A26-8F72-F1160AF9F819@bitrate.net>
Date: Sat, 20 Jun 2020 16:40:07 -0400
To: grub-devel@gnu.org
X-Mailer: Apple Mail (2.3608.80.23.2.2)
X-Host-Lookup-Failed: Reverse DNS lookup failed for 67.199.215.220 (deferred)
Received-SPF: pass client-ip=67.199.215.220;
 envelope-from=listsb-grub@bitrate.net; helo=mta.dipswitch.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/20 16:40:08
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RDNS_NONE=0.793,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Sat, 20 Jun 2020 20:45:32 -0000

hi-

i'd recently posted this to help-grub, but was asked to post here as =
well.

i'm attempting to install grub to an esp partition on an nbd device, but =
it fails, and says "error: cannot find a GRUB drive for /dev/nbd0p1" =
[see below].  this is a qcow2 image, presented to the system as =
/dev/nbd0 [e.g. qemu-nbd --connect ...].  i also have another =
"traditional" disk connected as /dev/vdd, partitioned identically, and =
this works as expected.

i've tried --removable, --no-nvram, with and without device.map files, =
all with the same result.  i did find that if i run kpartx against the =
device, it creates devices in /dev/mapper/, and those work, but i don't =
understand why.  with or without running kpartx, it seems to me the =
kernel has awareness of the device partitions, since i can work with =
them as expected in any other way using the traditional /dev/ nodes.  it =
seems to just be grub that has an issue.

i've also tested this with just a simple raw image file, and a loop =
device [below as well].  i get the same result there.  this is just =
another example of the same problem though, and not what i'm aiming to =
do.

what makes grub decide it's not a grub drive?

here's some hopefully relevant info - thanks!:

=3D=3D=3D with an nbd device =3D=3D=3D
>parted /dev/nbd0 print
Model: Unknown (unknown)
Disk /dev/nbd0: 1074MB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags:

Number  Start   End     Size   File system  Name  Flags
1      1049kB  105MB   104MB  fat32        esp   boot, esp
2      105MB   1073MB  968MB               pv1   lvm

>cat =
/opt/build/operating_systems/alpine/work/imagetest-c5676f32-412a-4ef4-b617=
-962b932b8ef2/boot/grub/device.map
(hd0)			/dev/nbd0

>grub-install \
--verbose \
--removable \
--target=3Dx86_64-efi \
--bootloader-id=3Dalpine \
=
"--efi-directory=3D/opt/build/operating_systems/alpine/work/imagetest-c567=
6f32-412a-4ef4-b617-962b932b8ef2/boot/efi" \
=
"--boot-directory=3D/opt/build/operating_systems/alpine/work/imagetest-c56=
76f32-412a-4ef4-b617-962b932b8ef2/boot"
Installing for x86_64-efi platform.
grub-install: info: cannot open =
`/opt/build/operating_systems/alpine/work/imagetest-c5676f32-412a-4ef4-b61=
7-962b932b8ef2/boot/grub/device.map': No such file or directory.
grub-install: info: /dev/nbd0p1 is not present.
grub-install: info: Looking for /dev/nbd0p1.
grub-install: info: /dev/nbd0 is a parent of /dev/nbd0p1.
grub-install: info: /dev/nbd0p1 is present.
grub-install: info: Looking for /dev/nbd0p1.
grub-install: info: /dev/nbd0 is a parent of /dev/nbd0p1.
grub-install: info: /dev/nbd0p1 is present.
grub-install: info: Looking for /dev/nbd0p1.
grub-install: info: /dev/nbd0 is a parent of /dev/nbd0p1.
grub-install: error: cannot find a GRUB drive for /dev/nbd0p1.  Check =
your device.map.

=3D=3D=3D with a loop device =3D=3D=3D
>qemu-img create -f raw grubtest.img '500m'
>losetup --verbose /dev/loop0 grubtest.img

>parted /dev/loop0 print
Model: Loopback device (loopback)
Disk /dev/loop0: 524MB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags:

Number  Start   End    Size   File system  Name  Flags
 1      1049kB  105MB  104MB  fat32        esp   boot, esp
 2      105MB   523MB  418MB  ext4         root

>grub-install \
>   --verbose \
>   --removable \
>   --target=3Dx86_64-efi \
>   --bootloader-id=3Dalpine
Installing for x86_64-efi platform.
grub-install: info: cannot open `/boot/grub/device.map': No such file or =
directory.
grub-install: info: /dev/loop0p1 is not present.
grub-install: info: Looking for /dev/loop0p1.
grub-install: info: /dev/loop0 is a parent of /dev/loop0p1.
grub-install: info: /dev/loop0p1 is present.
grub-install: info: Looking for /dev/loop0p1.
grub-install: info: /dev/loop0 is a parent of /dev/loop0p1.
grub-install: info: /dev/loop0p1 is present.
grub-install: info: Looking for /dev/loop0p1.
grub-install: info: /dev/loop0 is a parent of /dev/loop0p1.
grub-install: error: cannot find a GRUB drive for /dev/loop0p1.  Check =
your device.map.

=3D=3D=3D with a virtio device =3D=3D=3D
>grub-install \
--removable \
--target=3Dx86_64-efi \
--bootloader-id=3Dalpine \
=
"--efi-directory=3D/opt/build/operating_systems/alpine/work/imagetest-1e90=
9864-b820-4939-9dff-b4918184c632/boot/efi" \
=
"--boot-directory=3D/opt/build/operating_systems/alpine/work/imagetest-1e9=
09864-b820-4939-9dff-b4918184c632/boot"
Installing for x86_64-efi platform.
File descriptor 4 (/dev/vdd1) leaked on vgs invocation. Parent PID =
10249: grub-install
You have a memory leak (not released memory pool):
[0x7fcace1b3f80] dtree
Internal error: Unreleased memory pool(s) found.
File descriptor 4 (/dev/vdd1) leaked on vgs invocation. Parent PID =
10249: grub-install
You have a memory leak (not released memory pool):
[0x7fcace1b3f80] dtree
Internal error: Unreleased memory pool(s) found.
Installation finished. No error reported.=

