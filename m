Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NB3pQ-0004lx-TR
	for mharc-grub-devel@gnu.org; Thu, 19 Nov 2009 05:01:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NB3pO-0004km-6Q
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:01:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NB3pI-0004je-Tt
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:01:25 -0500
Received: from [199.232.76.173] (port=33508 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NB3pI-0004jb-Q5
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:01:20 -0500
Received: from smtp1.hro.nl ([145.24.129.3]:59756)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <r.r.arends@hro.nl>) id 1NB3pH-00004t-PG
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:01:20 -0500
Received: from localhost (localhost [127.0.0.1])
	by smtp1.hro.nl (Postfix) with ESMTP id 63A877C45B3
	for <grub-devel@gnu.org>; Thu, 19 Nov 2009 11:01:19 +0100 (CET)
X-Virus-Scanned: amavisd-new at hro.nl
Received: from smtp1.hro.nl ([145.24.129.3])
	by localhost (smtp1.hro.nl [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 0JdSrqnI3xfk for <grub-devel@gnu.org>;
	Thu, 19 Nov 2009 11:01:13 +0100 (CET)
Received: from hermes01.hro.nl (hermes01.hro.nl [145.24.129.171])
	by smtp1.hro.nl (Postfix) with ESMTP id 108B47C4656
	for <grub-devel@gnu.org>; Thu, 19 Nov 2009 11:00:23 +0100 (CET)
Received: from IADOM1-MTA by hermes01.hro.nl
	with Novell_GroupWise; Thu, 19 Nov 2009 11:00:23 +0100
Message-Id: <4B052543.7FDC.0010.0@hro.nl>
X-Mailer: Novell GroupWise Internet Agent 7.0.3 
Date: Thu, 19 Nov 2009 11:00:16 +0100
From: "Arends, R.R." <r.r.arends@hro.nl>
To: "Thomas Miletich" <thomas.miletich@gmail.com>
References: <4AFDEB81.7050507@gmail.com>
	<422fdd8a0911140615n5e16d736l7462dfcf968e2f23@mail.gmail.com>
	<4AFED378.3020908@gmail.com> <20091114173849.GA23651@thorin>
	<422fdd8a0911141003j3839662dm30489e08e87da90e@mail.gmail.com>
	<4B0517EC.7FDC.0010.0@hro.nl>
	<422fdd8a0911190153qa7c58bcle4780880401b1720@mail.gmail.com>
In-Reply-To: <422fdd8a0911190153qa7c58bcle4780880401b1720@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	etherboot-developers@lists.sourceforge.net, Robert Millan <rmh@aybabtu.com>
Subject: Re: [Etherboot-developers] gPXE and GRUB2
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
X-List-Received-Date: Thu, 19 Nov 2009 10:01:26 -0000

Thomas,

Ah yes your right. I'm doing it the gpxelinux way. Gpxe -> pxelinux ->  =
grub2 (vesamenu entry).

Rene

PS: sorry for the double post

>>> On 19-11-2009 at 10:53, in message
<422fdd8a0911190153qa7c58bcle4780880401b1720@mail.gmail.com>, Thomas =
Miletich
<thomas.miletich@gmail.com> wrote:
> Hi
> The .0 postfix is used by pxelinux to indicate a NBP. gPXE will not
> use the filename as an indication of the image type. gPXE will
> autodetect the image type. As long as multiboot support is compiled
> in, it will always conclude it's a multiboot kernel.
>=20
> Loading pxelinux from gPXE and letting pxelinux load grub2pxe.0 is way
> to use an unmodified GRUB 2 and gPXE image.
>=20
> Thanks for bringing up this idea
> Thomas
>=20
> On Thu, Nov 19, 2009 at 10:03 AM, Arends, R.R. <r.r.arends@hro.nl> =
wrote:
>> Hi Thomas,
>>
>> I had the same issue after following that wiki and loading the grub2pxe =
from=20
> gpxe.
>>
>> You can fix it by renaming the grub2pxe file to grub2pxe.0, then the=20
> pxestack of gpxe stays intact and it will try to load the needed mod's =
from=20
> your tftp server (next-server).
>> I didn't manage to get grub loadings its files over gpxe http yet =
tho... So=20
> if anyone else managed that, i would like to know how :D.
>>
>> Best regards,
>>
>> Rene Arends
>>
>>
>=20
> -------------------------------------------------------------------------=
-----
> Let Crystal Reports handle the reporting - Free Crystal Reports 2008 =
30-Day=20
> trial. Simplify your report design, integration and deployment - and =
focus on=20
>=20
> what you do best, core application coding. Discover what's new with
> Crystal Reports now.  http://p.sf.net/sfu/bobj-july=20
> _______________________________________________
> Etherboot-developers mailing list
> Etherboot-developers@lists.sourceforge.net=20
> https://lists.sourceforge.net/lists/listinfo/etherboot-developers



