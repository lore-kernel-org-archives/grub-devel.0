Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lk0N6-0001qJ-Oz
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2009 14:20:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lk0N5-0001qD-TK
	for grub-devel@gnu.org; Wed, 18 Mar 2009 14:20:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lk0N0-0001pq-HK
	for grub-devel@gnu.org; Wed, 18 Mar 2009 14:20:06 -0400
Received: from [199.232.76.173] (port=55398 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lk0N0-0001pn-7d
	for grub-devel@gnu.org; Wed, 18 Mar 2009 14:20:02 -0400
Received: from fmailhost02.isp.att.net ([207.115.11.52]:51241)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1Lk0Mz-0004n0-Pd
	for grub-devel@gnu.org; Wed, 18 Mar 2009 14:20:02 -0400
Received: from who8 (h-67-101-152-52.nycmny83.dynamic.covad.net[67.101.152.52])
	by worldnet.att.net (frfwmhc02) with SMTP
	id <20090318181956H0200lqsp9e>; Wed, 18 Mar 2009 18:19:57 +0000
X-Originating-IP: [67.101.152.52]
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Wed, 18 Mar 2009 14:19:56 -0400
Message-ID: <631106482E8644BCB71092932376D0DD@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6838
In-Reply-To: <1237398886.3415.1.camel@fz.local>
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.5579
thread-index: Acmn8q6ZwWT5k1AbQzebjednwFwo/AAAsdUg
Importance: Normal
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: [Fwd: Re: Bug#520286: ext2 module fails to recognize ext4 files
	with extents on big endian]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Mar 2009 18:20:08 -0000

Hello!
None from me, this week.
Especially since we need to move GRUB2 to the point that it is fully =
ready
to take things over, with regards to Debian and related distributions.
--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you always." Obi-Wan Kenobi
=A0=20


> -----Original Message-----
> From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-
> bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of Felix =
Zielcke
> Sent: Wednesday, March 18, 2009 1:55 PM
> To: The development of GRUB 2
> Subject: [Fwd: Re: Bug#520286: ext2 module fails to recognize ext4 =
files
with extents on
> big endian]
>=20
> Any objection that I commit his patch?
>=20
> -------- Weitergeleitete Nachricht --------
> Von: Michel DC$nzer <daenzer@debian.org>
> An: Felix Zielcke <fzielcke@z-51.de>
> Kopie: 520286@bugs.debian.org
> Betreff: Re: Bug#520286: ext2 module fails to recognize ext4 files =
with
> extents on big endian
> Datum: Wed, 18 Mar 2009 18:41:47 +0100
>=20
> On Mit, 2009-03-18 at 18:26 +0100, Felix Zielcke wrote:
> > Am Mittwoch, den 18.03.2009, 18:00 +0100 schrieb Michel DC$nzer:
> >
> > > The function grub_ext2_read_block() doesn't take endianness into
account
> > > when checking the inode flags for EXT4_EXTENTS_FLAG, so the check
doesn't
> > > work properly on big endian. The attached patch fixes this, it was
necessary
> > > for loading and booting a Linux kernel from an ext4 filesystem on =
my
PowerBook.
> >
> > Hi,
> >
> > it would be nice if you could write a ChangeLog entry for this and =
send
> > your patch directly upstream to grub-devel@gnu.org, though you need =
to
> > subscribe first.
>=20
> Last time I tried this wasn't too pleasant an experience for me I'm
> afraid (as a result I filed #516458, which was fixed with a different
> patch, for which I thanked the author personally). The attached =
includes
> a ChangeLog entry, but I'd appreciate if you or someone else could =
take
> care of getting it integrated upstream.
>=20
> Thanks,
>=20
>=20
> --
> Felix Zielcke



