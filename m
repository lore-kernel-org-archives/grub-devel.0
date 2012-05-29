Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SZVBS-0001UE-EE
	for mharc-grub-devel@gnu.org; Tue, 29 May 2012 18:46:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55466)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SZVBP-0001Tj-S4
	for grub-devel@gnu.org; Tue, 29 May 2012 18:46:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SZVBN-0006v9-Sw
	for grub-devel@gnu.org; Tue, 29 May 2012 18:46:31 -0400
Received: from smtp.volny.cz ([62.44.29.27]:55733)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SZVBN-0006tK-IT
	for grub-devel@gnu.org; Tue, 29 May 2012 18:46:29 -0400
Received: from [192.168.1.4] (unknown [77.104.219.82])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by smtp.volny.cz (Postfix) with ESMTP id 9EE89C07A7
	for <grub-devel@gnu.org>; Wed, 30 May 2012 00:46:27 +0200 (CEST)
Subject: Re: EHCI driver
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4FC491EC.8010808@weinigel.se>
References: <4FC491EC.8010808@weinigel.se>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 30 May 2012 00:46:26 +0200
Message-ID: <1338331586.6016.156.camel@king.jenpiliny.cz>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 62.44.29.27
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
X-List-Received-Date: Tue, 29 May 2012 22:46:33 -0000

Christer Weinigel p=C3=AD=C5=A1e v =C3=9At 29. 05. 2012 v 11:07 +0200:
> Hi list,
>=20
> the EHCI driver in GRUB has some known problems with low-speed transfer=
s
> and split transactions [1].  On older machines this is not a big proble=
m
> since it's possible to connect low speed devices such a USB keyboard
> directly to a port and use the UHCI driver instead.  But modern Intel
> chipsets do not have a UHCI companion controller any more, they only
> have a EHCI controller with a normal USB 2.0 rate matching hub
> permanently connected to the EHCI port inside the chipset.
>=20
> Has anybody had time to look any more at the EHCI driver?  Any ideas fo=
r
> how to fix this?

Uff, it is little bit difficult. The reason of the problem is still not
known, so it is not possible to think about solution.

I am afraid nobody has time to investigate this problem, including me,
unfortunately... - GRUB developers have lot of work on currently more
important things and I am still too busy (and there is no chance to get
more free time for me in near future).

In fact there could be probably only two reasons of the problem:
- my mistake in split transfer configuration (I checked it but who
knows...)
- GRUB "simulation" of interrupt transfer via bulk transfers is not
working when it is used via EHCI split transfers

From my point of view it is little bit more probable the second reason.
In this case the solution could be real implementation of interrupt
transfers in GRUB - at least for EHCI. It may be possible even though
GRUB is not supporting CPU interrupts but currently I have no idea/time
to think about.

If the reason is only my mistake in EHCI code then the solution is very
simple - find the bug and correct it... :-)

If You have time and related knowledges or You know somebody like that,
You are welcome to help us - at least to find the reason of the problem
or check the EHCI split transfer code or invent implemention of
interrupt transfers in EHCI GRUB driver etc...

BR,
Ales

>=20
>   /Christer
>=20
> [1] http://lists.gnu.org/archive/html/grub-devel/2011-10/msg00007.html
>=20
>=20



