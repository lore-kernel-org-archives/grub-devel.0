Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVUgZ-0000ws-EF
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 09:22:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVUgW-0000uH-ES
	for grub-devel@gnu.org; Tue, 10 May 2005 09:22:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVUer-0000A2-Vt
	for grub-devel@gnu.org; Tue, 10 May 2005 09:20:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVUeo-0008PU-Oj
	for grub-devel@gnu.org; Tue, 10 May 2005 09:20:18 -0400
Received: from [213.146.113.242] (helo=ei.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DVUUR-00084e-6Z
	for grub-devel@gnu.org; Tue, 10 May 2005 09:09:35 -0400
Received: (qmail 27322 invoked by uid 501); 10 May 2005 12:58:58 -0000
Date: Tue, 10 May 2005 14:58:58 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050510125858.GO30884@schottelius.org>
References: <d456a1813c95294609881feade861238@penguinppc.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="By57YlnFViWR/M0S"
Content-Disposition: inline
In-Reply-To: <d456a1813c95294609881feade861238@penguinppc.org>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.11.6
Subject: Re: PPC executable name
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
X-List-Received-Date: Tue, 10 May 2005 13:22:05 -0000


--By57YlnFViWR/M0S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hollis Blanchard [Sun, May 08, 2005 at 10:02:06PM -0500]:
> I'd like to rename the PPC executable from "grubof" to "grub". If=20
> nothing else, it will avoid the question "is it grubof.cfg or=20
> grub.cfg?". Thoughts?

grub.cfg, as a user I am not interesed it "oh there is openfirmware",
but I simply assume:

   config =3D packagename.cfg

and if I know grub(x86) I assume grub(ppc) and grub(sparc) use
the same config with similar syntax.

Nico

--By57YlnFViWR/M0S
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iQIVAwUBQoCwELOTBMvCUbrlAQKFzw/+OhiNTkD7EQAUfgi5DcBmdtQDcp//zl+r
SvLUTZ1d8rKFrZ8Efvo2RZ2mlwPZ2xdFj5qSgArdirjJVQnQ2ObFxx+aEXxWsfRW
5qhc5dTIX/l3TR804kWbcIjw2iL0QzlKSOYlEt8RXG+5+Mkjs27FR3QAJ+rQ7Hon
uNc9vju7g48zrwF4PCiFw6+uOQdZ3jwvLxpCMdMQvQvA4K49uwbdqb4HMiSrHble
xcWKmiftc//dmFas0PIL85HD/npvOaPF6jMLBcA4M9jjs27lI+bohr2Iz7QJ+gFh
FPiOaW2hN1RwC1J8+xgfnFtL1wpuJtlxCM4DDQw7/n5A+hE1dm6U5CPnL99VXR4/
sTfnM2ex6xjF8wyohmV1AZRoEcDUYCE+mZTkQ1jRgNbKnmUA+mRjxEW1ipiTX3yj
oYaaX5N/8RQgLT59zU8uInVYQgaSei0kzkw/8WkeJBcbVGgRtx2cGfAAspg6/nyX
fxR65XLuuDN5X+YNtuG5mPvE6L6KKeFnm7LNKwIaYJb22oqPSbVcCw3+3Badb9uD
eUyYGgYbOux8VDsuYvpGiWb1iN6MHpa3RNV3Bf5HJGuGv+NQH8olhQRZQsVHiFYO
1H3XUteeCgowy7gNhm/8GJUutodyqTklYwzdoUjnwbZaV6x+PQkDlNDpGlEKTbR+
E/vlbyzU6M0=
=bkPy
-----END PGP SIGNATURE-----

--By57YlnFViWR/M0S--


