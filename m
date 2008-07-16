Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJ7of-0002Vo-S2
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 10:17:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJ7od-0002SL-4y
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:17:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJ7ob-0002Pq-Ld
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:17:10 -0400
Received: from [199.232.76.173] (port=56535 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJ7ob-0002Pf-CM
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:17:09 -0400
Received: from wr-out-0506.google.com ([64.233.184.226]:30498)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KJ7oZ-0005Og-NJ
	for grub-devel@gnu.org; Wed, 16 Jul 2008 10:17:08 -0400
Received: by wr-out-0506.google.com with SMTP id c30so4153399wra.14
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 07:17:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=/cAekhvECDGXvDFg1NKxLnm9TCsYwCIHtnR09ni0rs0=;
	b=Ujyj5HmgvNAPobtCgq2DPLOm25mQN1O4NjNlAFXmimSbfasSuePpwWn0xPn5SF1la8
	6q4vetMm6wrgBt6qsYBacW6fjB8wcaOuWhtsBo6Z+XBww5pHMTTKiVk2znn4deQSutbu
	r2zFhM1CJXKRcNyFxWVjcJcFa+uhDm0JazEk8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=K2/BYLeLFJDW9mAicUic4CEfJhbK8QzhSR5nRfPppHjaZJBtJsvfaNIEx6E7cOTC0E
	cb7GIoKvmHYG7oRJObYhwMBcS1/RXY/Vnu3YFRckJF5vf2X5u/C/yGCIcNmc/sHIMtzz
	/Ytb/k2ChgtPwD6G+3cg/xshWszCMAcGDVaiI=
Received: by 10.90.98.13 with SMTP id v13mr1656588agb.54.1216217826350;
	Wed, 16 Jul 2008 07:17:06 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id c29sm774096elf.16.2008.07.16.07.17.04
	(version=SSLv3 cipher=RC4-MD5); Wed, 16 Jul 2008 07:17:05 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080716071126.170a1d58@gibibit.com>
References: <1216040584.9995.52.camel@dv>
	<200807160115.07363.okuji@enbug.org> <1216164117.9604.8.camel@dv>
	<200807160132.18470.okuji@enbug.org> <1216165935.9604.26.camel@dv>
	<20080716071126.170a1d58@gibibit.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-TAe8uMAS+2R3tzB+0uZT"
Date: Wed, 16 Jul 2008 16:17:12 +0200
Message-Id: <1216217832.13612.2.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Next release?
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
X-List-Received-Date: Wed, 16 Jul 2008 14:17:11 -0000


--=-TAe8uMAS+2R3tzB+0uZT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 16-07-2008 a las 07:11 -0700, Colin D Bennett escribi=C3=B3:
> On Tue, 15 Jul 2008 19:52:15 -0400
> Pavel Roskin <proski@gnu.org> wrote:
>=20
> > On Wed, 2008-07-16 at 01:32 +0200, Yoshinori K. Okuji wrote:
> >=20
> > > If a boot drive is the same as a root drive, you are right.
> > > Otherwise we need to do so.
> > >
> > > I think we have seen tons of examples with GRUB Legacy which may
> > > not be solved automatically in all cases. If one digs into the
> > > archive of bug-grub, I guess several cases would be found easily.
> > > With GRUB 2, we can avoid embedding BIOS drive numbers in many
> > > cases, using UUIDs or labels or files. But this does not always
> > > work, so I am afraid that we need to support device.map, even if it
> > > is an evil necessity.
> >=20
> > That's a very advanced setup.  I actually cannot imagine why anyone
> > would use different boot and root drives.  Well, maybe the boot drive
> > has no partitions that GRUB or the host OS can access?=20
>=20
> I have used machines that have multiple Linux versions spread across
> two drives, but one common /boot partition so they can all be booted
> from GRUB.  This doesn't seem unusual to me.
Same for me: I have the BIOS set up to boot from the second hard drive,
which then becomes (hd0) for GRUB through the BIOS (kinda like what my
proposed drivemap module does), but my /boot partition was on the first
hard drive, which is now (hd1). Took me a bit to realise things, and I
finally had to move around the whole partitioning scheme on the second
hard drive to put /boot in there.=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

--=-TAe8uMAS+2R3tzB+0uZT
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASH4C6KSl+Fbdeo72AQLjnxAAxkqpFeHSkGmd+Ct2AcZW++5rbZmKphkT
aVNfUOy1aiiF3eOROYIql7UTKJFScO5ktrWlWCUNasXZpsDDop7zihQa6OR3Qvnx
XQiw3QNxAqUq8IS1fwK0vxDaSDqgjrVa414w5nWtP3utyoAZI1+sdQJP/LOUkqJo
BdNePN6TQVTd6xo++LVyKX9pRQwZP5GVgCBOlNxBnQUOvwDuz5c8O8fO5ie8KGR0
NAKGVrJN7iKbJ8kFuADrRRqJf+z6O/Zsz9aurV8DaglfqsWuxtT0xyiMeN1xbip7
oz0sUa6qtOu5DYo6oyQdZSmFX/X1uoeSPsl3XVx0UkCp3WkE8TJZ0LKvLV7QJIQg
wR1oa9GMMoBUl6aw/SEoFe6kCRmnrvneJhudbKaNi7zSc3aYPgeSP8cv0mhOcJub
yXk+BNTqMbJBgsIMXJfxapI8qB3mVZ8y0JLjyj9Veg+/qaM7V55g0Kqlln7iJ/5o
JfO6RtUuwgD1d7oE5L7J8oA7tW4Yv11Gn4NKM3dnN30+JhNlCqQvtmTind2D465x
GltVtCWY/qSGSkw9gHZ6tzEHCPuiBxRJ1tw6KM8ux36w+f+K7pezJbPTreHOx3u7
i8O9MIZ/58SWJoyNdpNlgg4bSAqwR53xO/lOR92XCBJC+nxiGz4vqHa92ZqzLFFH
kkST0TIsJ7k=
=jW9m
-----END PGP SIGNATURE-----

--=-TAe8uMAS+2R3tzB+0uZT--



