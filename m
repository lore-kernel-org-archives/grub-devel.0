Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1Mfb-0002i4-1q
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 10:30:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1MfY-0002g3-Ir
	for grub-devel@gnu.org; Wed, 28 May 2008 10:30:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1MfU-0002ch-JH
	for grub-devel@gnu.org; Wed, 28 May 2008 10:30:23 -0400
Received: from [199.232.76.173] (port=53287 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1MfT-0002cJ-JR
	for grub-devel@gnu.org; Wed, 28 May 2008 10:30:19 -0400
Received: from gv-out-0910.google.com ([216.239.58.188]:32678)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1K1MfT-0000jo-N2
	for grub-devel@gnu.org; Wed, 28 May 2008 10:30:19 -0400
Received: by gv-out-0910.google.com with SMTP id i36so1145179gve.17
	for <grub-devel@gnu.org>; Wed, 28 May 2008 07:30:17 -0700 (PDT)
Received: by 10.78.132.2 with SMTP id f2mr486005hud.83.1211985016669;
	Wed, 28 May 2008 07:30:16 -0700 (PDT)
Received: from molech ( [196.41.29.54])
	by mx.google.com with ESMTPS id 30sm6372077hue.55.2008.05.28.07.30.14
	(version=SSLv3 cipher=RC4-MD5); Wed, 28 May 2008 07:30:15 -0700 (PDT)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 28 May 2008 16:30:03 +0200
User-Agent: KMail/1.9.9
References: <200805221557.00974.michael@gorven.za.net>
	<20080528140709.GG26495@thorin>
In-Reply-To: <20080528140709.GG26495@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2119152.Dr3zFMSVPg";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200805281630.10598.michael@gorven.za.net>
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
X-List-Received-Date: Wed, 28 May 2008 14:30:25 -0000

--nextPart2119152.Dr3zFMSVPg
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 28 May 2008 16:07:09 Robert Millan wrote:
> On Thu, May 22, 2008 at 03:56:53PM +0200, Michael Gorven wrote:
> > 2. If I am to submit Simon's patch, what remaining issues are there with
> > it? If there is a problem with the license of the ciphers I can replace
> > them with suitable implementations.
>
> In particular, rmd160.c was problematic:
>
>   http://lists.gnu.org/archive/html/grub-devel/2007-09/msg00005.html

I have replaced the RIPEMD160 hash with the implementation from libgcrypt.

> > 3. What licenses are suitable for integration with GRUB? Most of the
> > ciphers I need are available in libgcrypt[3], which is copyrighted by t=
he
> > FSF and under LGPL 2.1. I am currently using some other code which is
> > under GPL 2 however -- what is the situation with that?
>
> FSF-copyrighted code is always ok.  As for GPL 2 code, if it's not "2 or
> later" it can't be legally recombined with GPL 3 code (aside from the
> constraints about paperwork, see above).

Both pieces of code are "2 or later". The situation is therefore as follows=
=20
(excluding code written by myself and Simon):

Numerous ciphers and hashes from libgcrypt: Copyright FSF and LGPL 2.1
AES cipher from Simon's patch: LGPL 2.1
Two pieces of code I've used: GPL 2 or later

What needs to be done?

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart2119152.Dr3zFMSVPg
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIPWxyO9SWvWYS/oURAjxeAJ9SWXSZL610C4Yko2LfrHg+H5LVYgCfd5rO
e5b3fTNBDJSSaJJZ305h2xA=
=ANRS
-----END PGP SIGNATURE-----

--nextPart2119152.Dr3zFMSVPg--


