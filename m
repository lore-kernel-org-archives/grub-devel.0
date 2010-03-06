Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1No2PW-00065Q-Iw
	for mharc-grub-devel@gnu.org; Sat, 06 Mar 2010 17:23:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1No2PU-00065J-Me
	for grub-devel@gnu.org; Sat, 06 Mar 2010 17:23:48 -0500
Received: from [140.186.70.92] (port=46010 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1No2PT-000659-QG
	for grub-devel@gnu.org; Sat, 06 Mar 2010 17:23:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <tg@herc.mirbsd.org>) id 1No2PR-000222-LW
	for grub-devel@gnu.org; Sat, 06 Mar 2010 17:23:47 -0500
Received: from static-87-79-237-121.netcologne.de ([87.79.237.121]:6019
	helo=herc.mirbsd.org) by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <tg@herc.mirbsd.org>) id 1No2PR-00021g-8q
	for grub-devel@gnu.org; Sat, 06 Mar 2010 17:23:45 -0500
Received: from herc.mirbsd.org (tg@localhost [IPv6:::1])
	by herc.mirbsd.org (8.14.3/8.14.3) with ESMTP id o26LtGOm000241
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 6 Mar 2010 21:55:19 GMT
Received: (from tg@localhost)
	by herc.mirbsd.org (8.14.3/8.14.3/Submit) id o26LtF24006951;
	Sat, 6 Mar 2010 21:55:15 GMT
Received: by S/MIME Plugin for MirBSD 10 Kv#10uAB-20091226 i386;
	Sat Mar  6 21:55:14 UTC 2010
Date: Sat, 6 Mar 2010 21:55:14 +0000 (UTC)
From: Thorsten Glaser <tg@mirbsd.org>
To: grub-devel@gnu.org
Message-ID: <Pine.BSM.4.64L.1003062151410.17391@herc.mirbsd.org>
X-Message-Flag: Your mailer is broken. Get an update at
	http://www.washington.edu/pine/getpine/pcpine.html for free.
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED; BOUNDARY="0-333321035-1267912538=:17391"
X-detected-operating-system: by eggs.gnu.org: OpenBSD 3.0-3.9
Subject: =?utf-8?b?W1BBVENIXSBmaXgg4oCcVVVJROKAnSBnZW5lcmF0aW9uIGluIGdy?=
 =?utf-8?q?ub-mkrescue?=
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
X-List-Received-Date: Sat, 06 Mar 2010 22:23:48 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--0-333321035-1267912538=:17391
Content-Type: TEXT/PLAIN; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA384

Hi,

my copy of Ecma 119 at least states that byte 17 is the time zone
offset of the modification time which you use as =E2=80=9CUUID=E2=80=9D. It=
 is set
to 0 by your variant of mkisofs, and I=E2=80=99m going to apply the same
to makefs(8) so that it can be used instead. Hence, we should ask
date(1) to give us Universal Time instead of local.

For the record (not relevant for this diff, I think), I do have
copyright assignment papers with the FSF standing (from earlier
work on things like libtool, gcc, =E2=80=A6) and, if desired, extend it
to work on GRUB (either version) hereby.

bye,
//mirabilos
- --=20
FWIW, I'm quite impressed with mksh interactively. I thought it was much
*much* more bare bones. But it turns out it beats the living hell out of
ksh93 in that respect. I'd even consider it for my daily use if I hadn't
wasted half my life on my zsh setup. :-) -- Frank Terbeck in #!/bin/mksh
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (MirBSD)

iQIVAwUBS5LPQXa1NLLpkAfgAQmPnQ//V2ZogOOADrxcvLS1d196SSksRTm5rvUh
FbjFVGOiKOMRKZFtVS8Bfd6E3Vw61YnAjnCTyB1z7CD0XUFQiBf9ge6lEaGX+mXJ
u1co6Q2NUGCIfsUx/4oocXEKhkR8E3M5vMsAnDXkblkOrivTwpAPiiw1PDf0lUdZ
ZFTBv3I7/jm4hF2z0my0SSSUVxkM+0m1IRECxP0AnrIgyfEf58Nrym12MGzavCsY
uYH+r4YFZYDnCZqQJ5EhsAlaeD4qe+WQd9G30/Xc5+rzo9IR9Kt9/ZEJY1uygLu2
EsGPpT92Fw9lRyV3fs000SIpFLq55gGLcXYrwxpwd12i5SY9Zkw1gfoN0mlkMdeu
AhLWBDI5uhSl1oGo3AIvrC8xPD/9+iUUR+bQd2iU7iEGj/E8cbJf+ExWd1nF2fTF
wR9PcGkILgohY/6O6jH+11Mj4Gt/bnlCqoICr1yRyMNFv7PgrPSze06m3m/uTJ7Q
+RwRt+sUw1XGPbJTnfBHDXpicKrS2YAKRj+qNb6fjefaC8Eg3FP5x3wLUrKcSkUj
5izL0TBH07ZX2Ql0GuqZEYM09421ns/wvElU0GB9Vqt9DEVvlAcoBp4MI4KEHWWb
JPjdAAawjH4w2D6hFfwhpgTG7HZYbsvLD2NwVlzMsrCNzl1RZY19SfbkhfwEsXga
jibnXtVgy6g=3D
=3DUR3B
-----END PGP SIGNATURE-----
--0-333321035-1267912538=:17391
Content-Type: TEXT/PLAIN; charset=US-ASCII; name=x
Content-Transfer-Encoding: BASE64
Content-ID: <Pine.BSM.4.64L.1003062155140.17391@herc.mirbsd.org>
Content-Description: 
Content-Disposition: attachment; filename=x

PT09IG1vZGlmaWVkIGZpbGUgJ3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5pbicNCi0t
LSB1dGlsL2dydWItbWtyZXNjdWUuaW4JMjAxMC0wMy0wNiAxNjoyODoyNSAr
MDAwMA0KKysrIHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5pbgkyMDEwLTAzLTA2IDIx
OjQ5OjA0ICswMDAwDQpAQCAtMTQ1LDcgKzE0NSw3IEBADQogICAgIG1lbWRp
c2tfZGlyPWBta3RlbXAgLWQgIiRNS1RFTVBfVEVNUExBVEUiYA0KICAgICBt
a2RpciAtcCAke21lbWRpc2tfZGlyfS9ib290L2dydWINCiAgICAgIyBvYnRh
aW4gZGF0ZS1iYXNlZCBVVUlEDQotICAgIGlzb191dWlkPSQoZGF0ZSArJVkt
JW0tJWQtJUgtJU0tJVMtMDApDQorICAgIGlzb191dWlkPSQoZGF0ZSAtdSAr
JVktJW0tJWQtJUgtJU0tJVMtMDApDQogDQogICAgIG1vZHVsZXM9IiQoY2F0
ICR7Y29yZWJvb3RfZGlyfS9wYXJ0bWFwLmxzdCkgJHttb2R1bGVzfSINCiAg
ICAgY2F0IDw8IEVPRiA+ICR7bWVtZGlza19kaXJ9L2Jvb3QvZ3J1Yi9ncnVi
LmNmZw0KDQo=

--0-333321035-1267912538=:17391--


