Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XlMzb-0000NR-5g
	for mharc-grub-devel@gnu.org; Mon, 03 Nov 2014 14:08:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlMzT-0000Km-Pi
	for grub-devel@gnu.org; Mon, 03 Nov 2014 14:08:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlMzN-00076e-FS
	for grub-devel@gnu.org; Mon, 03 Nov 2014 14:08:35 -0500
Received: from [50.115.112.57] (port=52013 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlMzN-00075E-7S
	for grub-devel@gnu.org; Mon, 03 Nov 2014 14:08:29 -0500
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:55727
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XlMzH-003X9z-29
	for grub-devel@gnu.org; Mon, 03 Nov 2014 12:08:24 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141103083158.6cff503b@opensuse.site>
Date: Mon, 3 Nov 2014 12:08:22 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <3A7210EA-CA53-4078-BDD2-FCC6618B2EAC@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<B21EE1B5-F8EC-4344-80B8-97DFD298DC5C@colorremedies.com>
	<20141102082707.68748fa5@opensuse.site>
	<DD4A730D-68A2-4CD3-A517-413C41223CDC@colorremedies.com>
	<20141103083158.6cff503b@opensuse.site>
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
X-List-Received-Date: Mon, 03 Nov 2014 19:08:41 -0000


On Nov 2, 2014, at 10:31 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Sun, 2 Nov 2014 15:11:29 -0700
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> On Nov 1, 2014, at 11:27 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>=20
>>> =D0=92 Sat, 1 Nov 2014 14:35:57 -0600
>>> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=

>>>>=20
>>>> Why not have a dedicated partition with MBR type code for core.img, =
equivalent to BIOSBoot currently used on GPT? freedesktop.org has a =
proposal to use type code 0xEA for this purpose (in part). The boot.img =
code in the MBR can arbitrarily jump to any LBA, so 0xEA doesn't need to =
be a primary partition does it?
>>>>=20
>>>=20
>>> It is rarely needed in simple cases; in complicated cases (btrfs or
>>> LVM) we already have space dedicated for core.img. It seems more
>>> logical to use this space.
>>=20
>> Well actually it isn't rare in simple cases. The most common case on =
Linux is booting from ext which grub won't embed to either without =
--force.xz_dec_lzma2
>=20
> We are discussing installation in MBR here, not in partition.=20

The point is that GRUB has difficulty even in the simple case because it =
either can't fit in the MBR gap, or something else could just as =
legitimately use the MBR gap. Right now the fallback depends on a =
complex matrix depending on the file system being used rather than the =
primary use case rarely depending on fallback because it's a sure thing =
and consistent regardless of file system used.



>=20
>> So we have to have core.img embedded somewhere else. UEFI it's a =
fixed
> location. BIOS+GPT it's a fixed location. Only on MBR is it in an
> unreserved location or forcibly embedded - that's really  where the
> problem is. It seems a lot simpler to constrain the MBR options down
> to only a reserved partition just like elsewhere where it's now much
> simpler because it can only properly go in one location.
>>=20
>>=20
>>> Also you still need to tell grub-setup to use this special partition =
at
>>> which point why not extend it to support arbitrary location for
>>> core.img? It could be made check partition type and not refuse to
>>> install on raw partition for special 0xEA type then as a bonus.
>>=20
>> I never tell grub-setup to use BIOSboot partition type. It always =
just finds it automatically.
>>=20
>=20
> I do not really trust anyone respect partition types on MBR to be
> honest. So I would rather avoid blindly overwriting anything without
> explicit user's consent.

These two things are orthogonal. Relying on the user to know even basic =
things about how computers boot, is unreasonable. They don't understand =
such things, they never will, and expecting them to is simply out of =
scope.

If you don't trust others to respect partition types, then how do you =
trust them to respect non-partitioned regions like the MBR gap? The =
concept works quite well on UEFI and BIOS+GPT, I don't see why it should =
be any different on MBR, except for the small problem that we don't have =
as many type codes available. But certainly even that problem is more =
reliable than nothing at all.


Chris Murphy=

