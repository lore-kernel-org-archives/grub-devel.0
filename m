Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SdRCY-0005q7-0K
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2012 15:19:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41950)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdRCV-0005ow-37
	for grub-devel@gnu.org; Sat, 09 Jun 2012 15:19:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdRCT-00076t-Fr
	for grub-devel@gnu.org; Sat, 09 Jun 2012 15:19:54 -0400
Received: from qmta13.emeryville.ca.mail.comcast.net ([76.96.27.243]:43792)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1SdRCT-00076f-6y
	for grub-devel@gnu.org; Sat, 09 Jun 2012 15:19:53 -0400
Received: from omta10.emeryville.ca.mail.comcast.net ([76.96.30.28])
	by qmta13.emeryville.ca.mail.comcast.net with comcast
	id LKGv1j0060cQ2SLADKKphn; Sat, 09 Jun 2012 19:19:49 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([75.70.181.10])
	by omta10.emeryville.ca.mail.comcast.net with comcast
	id LKKo1j00S0DrjNr8WKKpCd; Sat, 09 Jun 2012 19:19:49 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1278)
Subject: Re: grub-efi with latest mac mini
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <4FD39912.9020601@oxff.net>
Date: Sat, 9 Jun 2012 13:19:50 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <8FD04342-7C4F-42F3-9895-063BE3EADAD7@colorremedies.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD25A18.1070207@oxff.net>
	<B5D9ABA0-5372-46EB-982C-5991C7E47A59@colorremedies.com>
	<4FD33C9D.1000503@oxff.net>
	<B26CC082-136F-409F-B094-154E58FC6C03@colorremedies.com>
	<4FD39912.9020601@oxff.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.27.243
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
X-List-Received-Date: Sat, 09 Jun 2012 19:19:56 -0000


On Jun 9, 2012, at 12:42 PM, Georg Wicherski wrote:

> Haters gonna hate! ;)
>=20
> On 06/09/2012 08:02 PM, Chris Murphy wrote:
>> dmesg | grep -i efi
>=20
> $ dmegs | egrep 'EFI|debian' | head -n5
> [    0.000000] Linux version ???-amd64 (Debian ???)
> (debian-kernel@lists.debian.org) (gcc version 4.6.3 (Debian 4.6.3-1) )
> #1 SMP Fri Apr 6 05:01:55 UTC 2012
> [    0.000000] Command line:
> BOOT_IMAGE=3D(hd0,gpt1)/EFI/BOOT/vmlinuz-???-amd64
> root=3D/dev/mapper/ssda-root ro quiet splash
> [    0.000000] EFI v1.10 by Apple
> [    0.000000] Kernel-defined memdesc doesn't match the one from EFI!
> [    0.000000] EFI: mem00: type=3D7, attr=3D0x80000000000000f,
> range=3D[0x0000000000000000-0x000000000008e000) (0MB)

Usually there's a ton of EFI related stuff with an EFI boot. Dozens of =
lines. But that the kernel memdesc doesn't match EFI's is a pretty good =
sign it's an EFI boot. What about:

ls -l /sys/firmware

And what model hardware is this? And what Linux kernel version?


Chris Murphy=

