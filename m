Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJ9s4-0005J8-0y
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 12:28:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJ9s2-0005Ij-Ee
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:28:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJ9s0-0005IB-W0
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:28:49 -0400
Received: from [199.232.76.173] (port=36301 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJ9s0-0005I8-LB
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:28:48 -0400
Received: from ug-out-1314.google.com ([66.249.92.172]:50701)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KJ9s0-0004dt-BB
	for grub-devel@gnu.org; Wed, 16 Jul 2008 12:28:48 -0400
Received: by ug-out-1314.google.com with SMTP id l31so612553ugc.48
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 09:28:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=pyZlMJcYJ9ve5rh9UNQ6xqRRqNahFOu2yJSc4MTVbkQ=;
	b=IxKQ1NvdJnWBJY5Uw0zc1UavYlPfrnjoJoXiGL1V7DT/zrFviMVZ9cON6btkI7lLKZ
	UdTYu+PfgAXFTHsHMC19bFwBOoigcCzLvs9+iyH+NQoxrkvbAAuH8yPq1V0Ak88B6htb
	r0lAaoXFbDgW6he0Qr7hLVRnvIJwncmVIU4g0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=dDW4BpB6ztV0bYUJvZswR1IFzjRHNRDdcL+axswCVywjsP5QZVY4BYYGKMHCPc9Ak6
	788aK/ILZWSfryxuOC2vLw3QmNGQr/4AEvGR+HsA/Ek25WoINwRNGAclmqSlhbRz2JtD
	lEJ5z/Ns1HnFOodw3w1x/Sm6h2RQxUsgidWZA=
Received: by 10.67.115.8 with SMTP id s8mr3287766ugm.50.1216225727100;
	Wed, 16 Jul 2008 09:28:47 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id 23sm2991737ugf.56.2008.07.16.09.28.45
	(version=SSLv3 cipher=RC4-MD5); Wed, 16 Jul 2008 09:28:46 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1216225027.26635.40.camel@dv>
References: <1216040584.9995.52.camel@dv>
	<200807160115.07363.okuji@enbug.org> <1216164117.9604.8.camel@dv>
	<200807160132.18470.okuji@enbug.org> <1216165935.9604.26.camel@dv>
	<20080716071126.170a1d58@gibibit.com>
	<1216217832.13612.2.camel@localhost> <1216225027.26635.40.camel@dv>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-AbyQZVu1PVBO1b7LQ6/o"
Date: Wed, 16 Jul 2008 18:28:54 +0200
Message-Id: <1216225734.13612.27.camel@localhost>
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
X-List-Received-Date: Wed, 16 Jul 2008 16:28:50 -0000


--=-AbyQZVu1PVBO1b7LQ6/o
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 16-07-2008 a las 12:17 -0400, Pavel Roskin escribi=C3=B3:
> On Wed, 2008-07-16 at 16:17 +0200, Javier Mart=C3=ADn wrote:
>=20
> > Same for me: I have the BIOS set up to boot from the second hard drive,
> > which then becomes (hd0) for GRUB through the BIOS (kinda like what my
> > proposed drivemap module does), but my /boot partition was on the first
> > hard drive, which is now (hd1). Took me a bit to realise things, and I
> > finally had to move around the whole partitioning scheme on the second
> > hard drive to put /boot in there.=20
>=20
> I'm not sure I understand why you had to move /boot to the second drive.
> But I think if GRUB refused to do cross-drive installs by default, it
> would help you consider a single drive install right away.  In any case,
> it's a good thing.  Now you can remove the first drive, and GRUB would
> load all the way to the menu.
>=20
Remove it? o_O No I can't, because Windows XP and some of my Linux
partitions (swap and /tmp) are there.

--=-AbyQZVu1PVBO1b7LQ6/o
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASH4hxqSl+Fbdeo72AQJDQBAAvhrmmVzLqvW9wHFEy50+Hegd7GrKnnXI
Fu7KVsEsXBjA9t+N3WzQ63IOG7oEuMS8S5cYA3UzhnFmNxKkbzeVAwJgfHlmNJTF
oDJIXnn8ZcGNefLg2bDWB+sJvsJhUz2W5vWWX0KS5s+v1dtZzUVY7VHqF/pZNm4t
/2JJHyfuWjtqJ5T1g3Irl+8AqgR6ipe1ZOmGQDksYVLqLSd7iooJ6rfdKe9AWxKL
rQQ3JeTIU02NcGRPwzOGPm4m5ermlrI0MAHc2HpHI+XHnm1B0uB+xySkAEmeYQOm
QoZJ2BeJ+nNaPKQNDz0p1iO8QuJYX7nBu55wsg8IxPxNV0FAGHdaVeyPzm66U4Ce
M6K6oFxQJTmN27RyeiYybIpaC3WwCrFDOOFai1b8FOegG5D1fna8EhV0VYi22CK5
QXqrUb0ITdavz4OVtbXA31UELmBxrOBktRnTgqHbO1IbI+h6qbFVNlzTATc6hc76
HUe6gFqojF5gMUVb9z44p3E0BNn0Mi8Aq3aBGW07nflwbU62q60bv2ymWbJaLdP4
C+5js8aZ6rBLTrmW2rdqk4kNOU4YkxJD+EePW3SrE7ouHWnCqBRYz6DihhZG7gWn
iBxQ2LhBbfAai5dJfcWR80NBNUm5THrIenMQqNSD/OrLjdVfrijz+2t6S7T34A5p
Gy5z1EBMhGw=
=enEb
-----END PGP SIGNATURE-----

--=-AbyQZVu1PVBO1b7LQ6/o--



