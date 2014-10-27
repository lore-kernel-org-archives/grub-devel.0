Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xibii-00011u-0n
	for mharc-grub-devel@gnu.org; Mon, 27 Oct 2014 00:15:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46710)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xibib-00011G-Nt
	for grub-devel@gnu.org; Mon, 27 Oct 2014 00:15:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XibiW-0000I0-Mq
	for grub-devel@gnu.org; Mon, 27 Oct 2014 00:15:45 -0400
Received: from [50.115.112.57] (port=56106 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XibiW-0000Hw-Ej
	for grub-devel@gnu.org; Mon, 27 Oct 2014 00:15:40 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:49312
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XibiV-000Hcx-Mg
	for grub-devel@gnu.org; Sun, 26 Oct 2014 22:15:39 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: GRUB booting Mac OS X (xnu)
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <316FFE5F-DCA3-49F3-BE9F-82E57514DA55@colorremedies.com>
Date: Sun, 26 Oct 2014 22:15:38 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <845F67A6-AA58-417B-8B63-E561AF17A8AD@colorremedies.com>
References: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
	<CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
	<B84E13ED-CAA6-42B3-97D1-E3A68A65CCC9@colorremedies.com>
	<20141026095305.6a6adea9@opensuse.site>
	<A86CFE4B-B909-4C7F-A85B-A844C5844BC8@colorremedies.com>
	<316FFE5F-DCA3-49F3-BE9F-82E57514DA55@colorremedies.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 27 Oct 2014 04:15:50 -0000


On Oct 26, 2014, at 10:06 PM, Chris Murphy <lists@colorremedies.com> =
wrote:

> OK I've got this working. The problem was user error. Explicitly =
setting root is necessary, and I've updated the bug.
> https://savannah.gnu.org/bugs/index.php?42954
>=20
> So the approach of chainloading Apple's boot.efi is valid. What's =
needed is to consider Recovery HD (Apple Boot partitiontype GUID) to be =
the partition searched by os-prober, figure out its UUID so that set =
root can be done by UUID.
>=20
> The Apple Boot [1] is used by OS X 10.7 through 10.10, so it's a good =
start point to search for OS X since it won't be anywhere else.
>=20
> Going forward, any conventional HFS+ partition [2] isn't going to be =
OS X, but instead will be any distribution using mactel boot, since =
putting grubx64.efi on the FAT32 ESP is *not* picked up by Apple's =
firmware as a legit bootloader. Only if there is an NVRAM entry for it, =
and bootcurrent has it listed first, can it be used. By putting =
grubx64.efi on hfsplus, and tricking the firmware into thinking it's an =
OS X bootloader, we get a prettier user friendly linux boot experience =
on Macs.
>=20
>=20
> [1] partitiontype GUID 426F6F74-0000-11AA-AA11-00306543ECAC
> [2] partitiontype GUID 48465300-0000-11AA-AA11-00306543ECAC


mactel-boot
http://www.codon.org.uk/~mjg59/mactel-boot/


Chris Murphy=

