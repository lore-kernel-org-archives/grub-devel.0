Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1Oj0-0003NR-6y
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 12:42:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1Oix-0003MT-WB
	for grub-devel@gnu.org; Wed, 28 May 2008 12:42:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1Oiw-0003LT-FL
	for grub-devel@gnu.org; Wed, 28 May 2008 12:42:03 -0400
Received: from [199.232.76.173] (port=39910 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1Oiw-0003LO-7Y
	for grub-devel@gnu.org; Wed, 28 May 2008 12:42:02 -0400
Received: from ug-out-1314.google.com ([66.249.92.172]:2612)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1K1Oiv-0007mA-Se
	for grub-devel@gnu.org; Wed, 28 May 2008 12:42:02 -0400
Received: by ug-out-1314.google.com with SMTP id l31so175474ugc.48
	for <grub-devel@gnu.org>; Wed, 28 May 2008 09:42:00 -0700 (PDT)
Received: by 10.67.100.12 with SMTP id c12mr1145674ugm.0.1211992919451;
	Wed, 28 May 2008 09:41:59 -0700 (PDT)
Received: from molech ( [41.241.6.219])
	by mx.google.com with ESMTPS id w28sm4260988uge.50.2008.05.28.09.41.56
	(version=SSLv3 cipher=RC4-MD5); Wed, 28 May 2008 09:41:58 -0700 (PDT)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 28 May 2008 18:41:45 +0200
User-Agent: KMail/1.9.9
References: <200805221557.00974.michael@gorven.za.net>
	<200805281630.10598.michael@gorven.za.net>
	<483D87A1.4090201@nic.fi>
In-Reply-To: <483D87A1.4090201@nic.fi>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart8141860.egv9JHfvT9";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200805281841.52752.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: LUKS Cryptography Support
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
X-List-Received-Date: Wed, 28 May 2008 16:42:04 -0000

--nextPart8141860.egv9JHfvT9
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 28 May 2008 18:26:09 Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote:
> Michael Gorven wrote:
> > Numerous ciphers and hashes from libgcrypt: Copyright FSF and LGPL 2.1
> > AES cipher from Simon's patch: LGPL 2.1
>
> If we are to go with libgcrypt way... why you are not using AES from
> there? (or is it not available for some reason?)

Because Simon had an AES implementation in his patch already. I can replace=
 it=20
with libgcrypt's implementation if necessary.

> > Two pieces of code I've used: GPL 2 or later
>
> Those being?

AFsplitter [1] and a PBKDF2 implementation [2], both of which are used in L=
UKS=20
key management. I noticed now that the PBKDF2 is copyright by the FSF, whic=
h=20
might simplify things.

Michael

[1] http://clemens.endorphin.org/AFsplitter
[2] http://www.koders.com/c/fidB24883CA02C26631C5E52CBCB84E74E0EE58840A.aspx

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart8141860.egv9JHfvT9
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIPYtQO9SWvWYS/oURAu9SAKCplzAARJvmpk4FJc3+SQwlbWYacACgkUkU
POky4Nyed3qNyG5VGywAiJs=
=/Mv0
-----END PGP SIGNATURE-----

--nextPart8141860.egv9JHfvT9--


