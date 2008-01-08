Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCNJj-0003hm-1J
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 17:53:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCNJh-0003h8-EU
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:53:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCNJf-0003gd-RQ
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:53:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCNJf-0003gZ-NU
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:53:03 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCNJf-0005UW-7G
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:53:03 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 1DA0C17F530
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 23:52:59 +0100 (CET)
Received: from [192.168.1.2] (error3.dyndns.org [82.236.47.90])
	by smtp8-g19.free.fr (Postfix) with ESMTP id D60F417F52E
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 23:52:58 +0100 (CET)
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080108214449.GA630@thorin>
References: <20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108214449.GA630@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-AJRl+/WjBsILRmwyCuAG"
Date: Tue, 08 Jan 2008 23:52:57 +0100
Message-Id: <1199832777.7043.8.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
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
X-List-Received-Date: Tue, 08 Jan 2008 22:53:05 -0000


--=-AJRl+/WjBsILRmwyCuAG
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable


With your second patch, executing :

grub-probe --target=3Dtype /usr/share/grub/unicode.pff=20
output :
lvm

So it seems to gives correct output (but I have only unicode.pff not
unifont.pff)

So I think it's great :-)
--=20
Martin Braure de Calignon

--=-AJRl+/WjBsILRmwyCuAG
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHg/7JcHEx8cor214RAkfcAJ4rCn0Dl4dxrYM1cJbpadDApGR2hACg7Ajk
FchqI0FLA0bXeHsBUSRkPms=
=qdNv
-----END PGP SIGNATURE-----

--=-AJRl+/WjBsILRmwyCuAG--



