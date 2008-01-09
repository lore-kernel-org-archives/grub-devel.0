Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCcKz-0002vh-T7
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 09:55:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCcKx-0002sg-Lw
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:55:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCcKw-0002qY-32
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:55:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCcKv-0002qL-U4
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:55:21 -0500
Received: from smtp28.orange.fr ([80.12.242.99])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCcKv-0001b3-Cg
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:55:21 -0500
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf2803.orange.fr (SMTP Server) with ESMTP id 957A0800009A
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 15:55:20 +0100 (CET)
Received: from [192.168.0.21] (ABordeaux-158-1-43-20.w90-55.abo.wanadoo.fr
	[90.55.210.20])
	by mwinf2803.orange.fr (SMTP Server) with ESMTP id 2E6508000099
	for <grub-devel@gnu.org>; Wed,  9 Jan 2008 15:55:20 +0100 (CET)
X-ME-UUID: 20080109145520190.2E6508000099@mwinf2803.orange.fr
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080109143446.GD2684@thorin>
References: <ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108215515.GA7346@thorin>
	<1199869237.6137.2.camel@peder.flower> <20080109114134.GB11819@thorin>
	<1199886020.6568.5.camel@localhost.localdomain>
	<1199886620.6568.8.camel@localhost.localdomain>
	<20080109143446.GD2684@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-K208ePuR+fCwHQmi+LJa"
Date: Wed, 09 Jan 2008 15:55:18 +0100
Message-Id: <1199890518.16753.8.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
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
X-List-Received-Date: Wed, 09 Jan 2008 14:55:24 -0000


--=-K208ePuR+fCwHQmi+LJa
Content-Type: multipart/mixed; boundary="=-BIwg3PqNqPuAVKqF21yx"


--=-BIwg3PqNqPuAVKqF21yx
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


Le mercredi 09 janvier 2008 =C3=A0 15:34 +0100, Robert Millan a =C3=A9crit =
:
> On Wed, Jan 09, 2008 at 02:50:20PM +0100, Martin Braure de Calignon wrote=
:
> > GRUB_PRELOAD_MODULES=3D"`${GRUB_PRELOAD_MODULES} ${grub-probe} -t abstr=
ac
> >=20
> >=20
> > on this line change ${grub-probe} ${grub_probe}
>=20
> Thanks

It didn't work because I only do a dpkg -i grub-pc_*.deb and the old
conf-files still exists..
But I have removed all my /etc/grub.d/ then do a dpkg with
--force-confmiss

Here's my grub.cfg in attachement. I don't see any insmod lvm :-/
Did I missed something ? I didn't reboot yet. If you think everything is
ok, I'll try to reboot. But I have apply the first page you gave us
(with modification in kern.c to insmod lvm on normal module loading)


--=20
Martin Braure de Calignon

--=-BIwg3PqNqPuAVKqF21yx
Content-Disposition: attachment; filename=grub.cfg
Content-Type: text/plain; name=grub.cfg; charset=UTF-8
Content-Transfer-Encoding: base64

Iw0KIyBETyBOT1QgRURJVCBUSElTIEZJTEUNCiMNCiMgSXQgaXMgYXV0b21hdGljYWxseSBnZW5l
cmF0ZWQgYnkgL3Vzci9zYmluL3VwZGF0ZS1ncnViIHVzaW5nIHRlbXBsYXRlcw0KIyBmcm9tIC9l
dGMvZ3J1Yi5kIGFuZCBzZXR0aW5ncyBmcm9tIC9ldGMvZGVmYXVsdC9ncnViDQojDQoNCiMjIyBC
RUdJTiAvZXRjL2dydWIuZC8wMF9oZWFkZXIgIyMjDQpzZXQgZGVmYXVsdD0wDQpzZXQgdGltZW91
dD01DQpzZXQgcm9vdD0oaGQwLDkpDQpmb250IChtYWludmctdXNyKS9zaGFyZS9ncnViL3VuaWNv
ZGUucGZmDQp0ZXJtaW5hbCBjb25zb2xlDQojIyMgRU5EIC9ldGMvZ3J1Yi5kLzAwX2hlYWRlciAj
IyMNCg0KIyMjIEJFR0lOIC9ldGMvZ3J1Yi5kLzA1X2RlYmlhbl90aGVtZSAjIyMNCnNldCBtZW51
X2NvbG9yX25vcm1hbD1jeWFuL2JsdWUNCnNldCBtZW51X2NvbG9yX2hpZ2hsaWdodD13aGl0ZS9i
bHVlDQojIyMgRU5EIC9ldGMvZ3J1Yi5kLzA1X2RlYmlhbl90aGVtZSAjIyMNCg0KIyMjIEJFR0lO
IC9ldGMvZ3J1Yi5kLzEwX2h1cmQgIyMjDQojIyMgRU5EIC9ldGMvZ3J1Yi5kLzEwX2h1cmQgIyMj
DQoNCiMjIyBCRUdJTiAvZXRjL2dydWIuZC8xMF9saW51eCAjIyMNCm1lbnVlbnRyeSAiRGViaWFu
IEdOVS9MaW51eCwgbGludXggMi42LjIzLTEtYW1kNjQiIHsNCglsaW51eAkoaGQwLDkpL2Jvb3Qv
dm1saW51ei0yLjYuMjMtMS1hbWQ2NCByb290PS9kZXYvaGRhOSBybyBub2FwaWN0aW1lciBzcGxh
c2ggdmdhPTc5MiBxdWlldA0KCWluaXRyZAkoaGQwLDkpL2Jvb3QvaW5pdHJkLmltZy0yLjYuMjMt
MS1hbWQ2NA0KfQ0KbWVudWVudHJ5ICJEZWJpYW4gR05VL0xpbnV4LCBsaW51eCAyLjYuMjMtMS1h
bWQ2NCAoc2luZ2xlLXVzZXIgbW9kZSkiIHsNCglsaW51eAkoaGQwLDkpL2Jvb3Qvdm1saW51ei0y
LjYuMjMtMS1hbWQ2NCByb290PS9kZXYvaGRhOSBybyBzaW5nbGUgbm9hcGljdGltZXIgc3BsYXNo
IHZnYT03OTIgcXVpZXQNCglpbml0cmQJKGhkMCw5KS9ib290L2luaXRyZC5pbWctMi42LjIzLTEt
YW1kNjQNCn0NCiMjIyBFTkQgL2V0Yy9ncnViLmQvMTBfbGludXggIyMjDQo=


--=-BIwg3PqNqPuAVKqF21yx--

--=-K208ePuR+fCwHQmi+LJa
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHhOBWcHEx8cor214RArajAKCp0IaJ0Ecx/9RD5T0EzED5yXGwPQCdHaVa
Y7lcV6l1Tto23RMU+Q75E38=
=IH7m
-----END PGP SIGNATURE-----

--=-K208ePuR+fCwHQmi+LJa--




