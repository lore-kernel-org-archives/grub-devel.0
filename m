Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WA31H-0006L6-VZ
	for mharc-grub-devel@gnu.org; Sun, 02 Feb 2014 14:47:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1WA318-0006KL-83
	for grub-devel@gnu.org; Sun, 02 Feb 2014 14:47:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1WA310-0001xp-Sn
	for grub-devel@gnu.org; Sun, 02 Feb 2014 14:47:46 -0500
Received: from [50.115.112.57] (port=44366 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1WA310-0001xb-Mi
	for grub-devel@gnu.org; Sun, 02 Feb 2014 14:47:38 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:49469
	helo=[192.168.1.120])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1WA30w-002m7v-JN
	for grub-devel@gnu.org; Sun, 02 Feb 2014 12:47:34 -0700
From: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: Bootable raid1 on UEFI
Message-Id: <1BD2F525-F647-4694-AB72-F8F1230F9DCF@colorremedies.com>
Date: Sun, 2 Feb 2014 12:47:33 -0700
To: grub-devel@gnu.org
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 02 Feb 2014 19:47:54 -0000

Simple case on BIOS: two disks that we want to boot linux from reliably =
even in the face of a one disk failure.=20

Therefore /boot is on an md raid1 device. All of the md raid1 member =
disks have sufficient MBR gap for grub-install to be executed on each =
disk. Only one grub.cfg is needed at /boot/grub and as that single file =
is updated, it's mirrored on all member disks. It's very straight =
forward with existing grub-install and grub-mkconfig tools.

However, it's not so straightforward on UEFI with Secure Boot. I can =
manually create an ESP on each member disk, and copy signed grubx64.efi =
to each ESP, and place a grub.cfg [1] on each ESP that forwards to the =
"real" /boot/grub/grub.cfg on the md device. But how does upstream =
intend this to be done with existing tools?=20


Chris Murphy


[1]

# forward to real config
	  search --no-floppy --fs-uuid --set=3Droot =
--hint-bios=3Dhd$d,gpt2 --hint-efi=3Dhd$d,gpt2 =
--hint-baremetal=3Dahci$d,gpt2  d7bc9d0e-7706-44f9-b1a7-ff24b7c360a7
	  configfile /boot/grub2/grub.cfg


$d is for each disk so that the hint is only looking for the fs-uuid on =
the local disk first. The /boot/grub2/grub.cfg is on md raid1 (it could =
also be raid10, or raid5 or Btrfs raid1, 10 so there are many other use =
cases.) Alternatively the ESPs each have a "real" grub.cfg, both of =
which need to be updated any time there's a kernel update, which is a =
problem because only one ESP is mounted at /boot/efi.=

