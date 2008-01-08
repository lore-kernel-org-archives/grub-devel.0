Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCEOh-0008F0-3K
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 08:21:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCEOf-0008Cv-Av
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:21:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCEOc-00089j-UF
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:21:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCEOc-00089T-Mb
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:21:34 -0500
Received: from smtp20.orange.fr ([80.12.242.27])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCEOc-0006ly-Cz
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:21:34 -0500
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf2009.orange.fr (SMTP Server) with ESMTP id 3ECAC1C000BC
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 14:21:33 +0100 (CET)
Received: from [192.168.0.21] (ABordeaux-158-1-22-189.w90-55.abo.wanadoo.fr
	[90.55.77.189])
	by mwinf2009.orange.fr (SMTP Server) with ESMTP id 5D8AB1C000C4
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 14:21:24 +0100 (CET)
X-ME-UUID: 20080108132124383.5D8AB1C000C4@mwinf2009.orange.fr
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-UaqGKVjoJoxqq1lJLJUz"
Date: Tue, 08 Jan 2008 14:20:53 +0100
Message-Id: <1199798453.7601.17.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 13:21:37 -0000


--=-UaqGKVjoJoxqq1lJLJUz
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable


On mar, 2008-01-08 at 21:11 +0800, Bean wrote:
> I think the most likely command to cause the error is
>=20
> font (mainvg-usr)/share/grub/unicode.pff
> or
> terminal gfxterm

I think 'font' line can't work because font are on my /usr, and /usr is
LVM and lvm module is not loaded... But I though grub2 know how to deals
with it.
You're patch for the parser is on the cvs or svn or git (I don't know
which one you use)

--=20
Martin Braure de Calignon

--=-UaqGKVjoJoxqq1lJLJUz
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHg3i1cHEx8cor214RAv20AJ9sq6ESLdRa2Yf3xY1hsOwnD1bvewCdEoE3
yP/jV3lU1uemXTf522Kp6iI=
=K/7W
-----END PGP SIGNATURE-----

--=-UaqGKVjoJoxqq1lJLJUz--




