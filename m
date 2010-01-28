Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Naavz-0006db-EM
	for mharc-grub-devel@gnu.org; Thu, 28 Jan 2010 15:25:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Naavx-0006bh-1v
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:25:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Naavr-0006W3-W9
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:25:44 -0500
Received: from [199.232.76.173] (port=34886 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Naavr-0006Vk-Ro
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:25:39 -0500
Received: from fmailhost01.isp.att.net ([204.127.217.101]:37633)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1Naavq-0007Mc-MY
	for grub-devel@gnu.org; Thu, 28 Jan 2010 15:25:39 -0500
Received: from who8
	(h-67-100-109-146.nycmny83.dynamic.covad.net[67.100.109.146])
	by worldnet.att.net (frfwmhc01) with SMTP
	id <20100128202534H0100cbgcke>; Thu, 28 Jan 2010 20:25:35 +0000
X-Originating-IP: [67.100.109.146]
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
Date: Thu, 28 Jan 2010 15:25:49 -0500
Message-ID: <33C38D96CF554E46AFD88D0352173498@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6856
Importance: Normal
Thread-Index: AcqgKUG1Z4CItjCJQy6MuAtOBsisZgALbgYg
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.5579
In-Reply-To: <20100128144443.GA4612@thorin>
X-Message-Flag: If any of you can see this message then the Dark Side of the
	Force is on your machine.
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: PlayStation 3 liberated
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Jan 2010 20:25:45 -0000

Hello!
Not quite correct.
The PS3 runs the Cell processor, who is a descendant of the PowerPC.
Currently, (as far as I know) the PS3 is the only commercial system to =
be
using it. IBM may be using it on their systems that get sold under one =
of
their many trade names.

Anyway the way he did the supposed liberation has been called into doubt =
by
people claiming to be familiar with this event.

Robert where did you find this bit of news? I came across it on the =
nearly
recent entries into the Hack A Day site, http://hackaday.com the =
decidedly
rude and probably not correct in most cases are doing that.
--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you always." Obi-Wan Kenobi
=A0=20


> -----Original Message-----
> From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-
> bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of Robert =
Millan
> Sent: Thursday, January 28, 2010 9:45 AM
> To: grub-devel@gnu.org
> Subject: PlayStation 3 liberated
>=20
>=20
> Maybe you heard the recent news that the handcuffware in Sony PS3 has =
been
> recently broken:
>=20
>   http://geohotps3.blogspot.com/2010/01/heres-your-silver-platter.html
>=20
> This is somewhat relevant to GRUB:  It is now possible to port free
operating
> systems to the PS3, but they will need a bootloader.  And GRUB already =
has
> two key pieces:
>=20
>   - PowerPC support on other platforms
>=20
>   - Operation mode that starts GRUB as a userland process (grub-emu)
>=20
> With the PS3 exploit, it is possible to get full access to physical
memory.  My
> understanding of PowerPC architecture is very limited, but I believe =
this
would
> allow grub-emu to:
>=20
>   - Rise privilege level
>=20
>   - Disable interrupts
>=20
>   - Setup 1:1 MMU map
>=20
> Thereby obtaining full control of the hardware.
>=20
> I think it would be feasible to make a GSoC project for this, or at =
least
the
> beginning of it.  Let me know if you'd like to be a mentor this =
summer.
>=20
> --
> Robert Millan
>=20
>   "Be the change you want to see in the world" -- Gandhi
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



