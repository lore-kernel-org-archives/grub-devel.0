Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xl3NB-0005d9-Cn
	for mharc-grub-devel@gnu.org; Sun, 02 Nov 2014 17:11:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45153)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xl3N4-0005Tu-3O
	for grub-devel@gnu.org; Sun, 02 Nov 2014 17:11:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xl3My-0003Mn-Os
	for grub-devel@gnu.org; Sun, 02 Nov 2014 17:11:38 -0500
Received: from [50.115.112.57] (port=47492 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xl3My-0003Mf-EH
	for grub-devel@gnu.org; Sun, 02 Nov 2014 17:11:32 -0500
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:57144
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1Xl3Mw-004Lbv-3u
	for grub-devel@gnu.org; Sun, 02 Nov 2014 15:11:30 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141102082707.68748fa5@opensuse.site>
Date: Sun, 2 Nov 2014 15:11:29 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <DD4A730D-68A2-4CD3-A517-413C41223CDC@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<B21EE1B5-F8EC-4344-80B8-97DFD298DC5C@colorremedies.com>
	<20141102082707.68748fa5@opensuse.site>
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
X-List-Received-Date: Sun, 02 Nov 2014 22:11:43 -0000


On Nov 1, 2014, at 11:27 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Sat, 1 Nov 2014 14:35:57 -0600
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>=20
>> Why not have a dedicated partition with MBR type code for core.img, =
equivalent to BIOSBoot currently used on GPT? freedesktop.org has a =
proposal to use type code 0xEA for this purpose (in part). The boot.img =
code in the MBR can arbitrarily jump to any LBA, so 0xEA doesn't need to =
be a primary partition does it?
>>=20
>=20
> It is rarely needed in simple cases; in complicated cases (btrfs or
> LVM) we already have space dedicated for core.img. It seems more
> logical to use this space.

Well actually it isn't rare in simple cases. The most common case on =
Linux is booting from ext which grub won't embed to either without =
--force. So we have to have core.img embedded somewhere else. UEFI it's =
a fixed location. BIOS+GPT it's a fixed location. Only on MBR is it in =
an unreserved location or forcibly embedded - that's really  where the =
problem is. It seems a lot simpler to constrain the MBR options down to =
only a reserved partition just like elsewhere where it's now much =
simpler because it can only properly go in one location.


> Also you still need to tell grub-setup to use this special partition =
at
> which point why not extend it to support arbitrary location for
> core.img? It could be made check partition type and not refuse to
> install on raw partition for special 0xEA type then as a bonus.

I never tell grub-setup to use BIOSboot partition type. It always just =
finds it automatically.



Chris Murphy


