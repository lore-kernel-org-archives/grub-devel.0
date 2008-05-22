Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JzBI9-0000BQ-3S
	for mharc-grub-devel@gnu.org; Thu, 22 May 2008 09:57:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JzBI7-00009D-8f
	for grub-devel@gnu.org; Thu, 22 May 2008 09:57:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JzBI5-00007I-18
	for grub-devel@gnu.org; Thu, 22 May 2008 09:57:10 -0400
Received: from [199.232.76.173] (port=57992 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JzBI4-00007A-RD
	for grub-devel@gnu.org; Thu, 22 May 2008 09:57:08 -0400
Received: from fk-out-0910.google.com ([209.85.128.184]:56178)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1JzBI4-0006HA-2M
	for grub-devel@gnu.org; Thu, 22 May 2008 09:57:08 -0400
Received: by fk-out-0910.google.com with SMTP id 18so51743fkq.10
	for <grub-devel@gnu.org>; Thu, 22 May 2008 06:57:06 -0700 (PDT)
Received: by 10.78.152.17 with SMTP id z17mr54741hud.63.1211464626492;
	Thu, 22 May 2008 06:57:06 -0700 (PDT)
Received: from molech ( [196.41.29.54])
	by mx.google.com with ESMTPS id 8sm840060hug.44.2008.05.22.06.57.03
	(version=SSLv3 cipher=RC4-MD5); Thu, 22 May 2008 06:57:04 -0700 (PDT)
From: Michael Gorven <michael@gorven.za.net>
To: grub-devel@gnu.org
Date: Thu, 22 May 2008 15:56:53 +0200
User-Agent: KMail/1.9.9
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2455034.YAGVqfQQ7u";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200805221557.00974.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: LUKS Cryptography Support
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
X-List-Received-Date: Thu, 22 May 2008 13:57:11 -0000

--nextPart2455034.YAGVqfQQ7u
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi

I am currently adding support for LUKS encrypted partitions to GRUB2. Altho=
ugh=20
I'm far from finished, there are a few issues I'd like to address.

1. I am using the crypto patch submitted by Simon Peter[1][2]. Are there an=
y=20
plans to integrate this patch, or should I resubmit it as part of my patch?

2. If I am to submit Simon's patch, what remaining issues are there with it=
?=20
If there is a problem with the license of the ciphers I can replace them wi=
th=20
suitable implementations.

3. What licenses are suitable for integration with GRUB? Most of the cipher=
s I=20
need are available in libgcrypt[3], which is copyrighted by the FSF and und=
er=20
LGPL 2.1. I am currently using some other code which is under GPL 2=20
however -- what is the situation with that?

Regards
Michael

[1] http://lists.gnu.org/archive/html/grub-devel/2007-09/msg00002.html
[2] http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00113.html
[3] http://directory.fsf.org/project/libgcrypt/

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart2455034.YAGVqfQQ7u
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBINXusO9SWvWYS/oURAmb1AJ0atTjMi/OKnB9b926Uzgw77riUxgCgpnxU
umy9xcTdcxM1ZA/n78lp/SA=
=NOBF
-----END PGP SIGNATURE-----

--nextPart2455034.YAGVqfQQ7u--


