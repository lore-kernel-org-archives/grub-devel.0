Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Or1ZX-0004yk-Rl
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2010 00:38:47 -0400
Received: from [140.186.70.92] (port=42506 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Or1ZU-0004y4-VL
	for grub-devel@gnu.org; Thu, 02 Sep 2010 00:38:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1Or1ZS-0005EF-TK
	for grub-devel@gnu.org; Thu, 02 Sep 2010 00:38:44 -0400
Received: from e24smtp01.br.ibm.com ([32.104.18.85]:50744)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1Or1ZS-0005Dm-HU
	for grub-devel@gnu.org; Thu, 02 Sep 2010 00:38:42 -0400
Received: from mailhub1.br.ibm.com (mailhub1.br.ibm.com [9.18.232.109])
	by e24smtp01.br.ibm.com (8.14.4/8.13.1) with ESMTP id o824lJIc030063
	for <grub-devel@gnu.org>; Thu, 2 Sep 2010 01:47:19 -0300
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.8.31.91])
	by mailhub1.br.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	o824iFA6966658
	for <grub-devel@gnu.org>; Thu, 2 Sep 2010 01:44:15 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	o824cPs5003782
	for <grub-devel@gnu.org>; Thu, 2 Sep 2010 01:38:26 -0300
Received: from [9.8.9.233] ([9.8.9.233])
	by d24av01.br.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	o824c9RZ003267; Thu, 2 Sep 2010 01:38:17 -0300
From: Manoel Rebelo Abraches <mrabran@linux.vnet.ibm.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
In-Reply-To: <4C7D5881.4090101@gmail.com>
References: <COL116-W35B5396B6E6649360C79C4A38A0@phx.gbl>
	<4C7D5881.4090101@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 02 Sep 2010 01:38:06 -0300
Message-ID: <1283402286.26417.6.camel@abranches-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.3 
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by e24smtp01.br.ibm.com id
	o824lJIc030063
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Cc: grub-devel@gnu.org
Subject: Re: status of grub netboot in GRUB2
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
X-List-Received-Date: Thu, 02 Sep 2010 04:38:46 -0000

That branch is a bit outdated, I'll update id until next week at most.
We have so far the tftp protocol and a pseudo driver for open firmware.
It worked grate in our tests so far. Though it is aimed only for
sequential transfer at the moment, I'll talk with vladimir next week
some about some changes I thought to make parallelism easier( but isn't
parallelism too much for a bootloader?).
We can soon port the drivers from gpxe (Vladimir has already started
it).Next week I'll update the branch and post our progress so far with
more details.


On Tue, 2010-08-31 at 21:31 +0200, Vladimir '=CF=86-coder/phcoder' Serbin=
enko
wrote:
> On 08/31/2010 09:05 PM, John Lumby wrote:
> First of all please avoid sending HTML-formatted mails to this list.
> > Anyone know if any work is being done on implementing a netboot
> > function into GRUB2 similar to what is available in GRUB1?    I.e., =20
> >    .   supports current network hardware with self-contained drivers
> >    .  does not require PXE hardware
> >    .  does not require any other software
> >
> This is useful functionality for e.g. OS recovery over internet, system
> where firmware supports netboot but provides only pretty unusable
> functions to bootloader or when GRUB itself is a firmware
> Manoelo Abranches is working on this feature:
> http://bzr.savannah.gnu.org/r/grub/people/mrabran/grub_net/ . One of th=
e
> tasks in my TODO list is to assess how much can be merged into 1.99.
> > I see this article in this forum talking about some plans
> > http://lists.gnu.org/archive/html/grub-devel/2006-05/msg00058.html
> >
> > and this one more recently
> > http://lists.gnu.org/archive/html/grub-devel/2008-01/msg00640.html
> >
> > -  but they are all years ago ...
> >
> > Or -  is there any kind of netboot functionality in GRUB2 or being
> > worked on by anyone?
> >
> > John Lumby
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >  =20
>=20
>=20

--=20
Best Regards,

Manoel Rebelo Abranches
Software engineer
IBM - Linux Technology Center - Brazil


