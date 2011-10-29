Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RK7Jp-0003bU-1P
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 07:43:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56802)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1RK7Jn-0003bO-4v
	for grub-devel@gnu.org; Sat, 29 Oct 2011 07:43:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1RK7Jl-0007hd-Q7
	for grub-devel@gnu.org; Sat, 29 Oct 2011 07:43:19 -0400
Received: from mailout-de.gmx.net ([213.165.64.23]:40264)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <dvdkhlng@gmx.de>) id 1RK7Jl-0007hP-Bv
	for grub-devel@gnu.org; Sat, 29 Oct 2011 07:43:17 -0400
Received: (qmail invoked by alias); 29 Oct 2011 11:43:15 -0000
Received: from f052069096.adsl.alicedsl.de (EHLO snail.gmx.de) [78.52.69.96]
	by mail.gmx.net (mp013) with SMTP; 29 Oct 2011 13:43:15 +0200
X-Authenticated: #4121607
X-Provags-ID: V01U2FsdGVkX18Y+XIbDk8YuUYMAJXDH9iYIXullPooTE8iOddSLV
	/4cjJhCHt7aLc/
From: David Kuehling <dvdkhlng@gmx.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [bug] Wrong machtype argument passed for fuloong-2f
References: <87y5w4f8bj.fsf@snail.Pool>
	<20111029103758.GM4110@mails.so.argh.org>
Date: Sat, 29 Oct 2011 13:43:09 +0200
In-Reply-To: <20111029103758.GM4110@mails.so.argh.org> (Andreas Barth's
	message of "Sat, 29 Oct 2011 12:37:58 +0200")
Message-ID: <87pqhgf2gi.fsf@snail.Pool>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 213.165.64.23
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 29 Oct 2011 11:43:20 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

>>>>> "Andreas" =3D=3D Andreas Barth <aba@not.so.argh.org> writes:

> * David Kuehling (dvdkhlng@gmx.de) [111029 11:37]:
>> according to my /proc/cmdline grub passes
>> machtype=3Dlemote-fuloong-2f-unknown as first argument to the linux
>> kernel.

> Did you see any issues because of that in Linux?=20

No, don't think so.  (Well, there are some issues with the fuloong box,
but they don't seem to be fixed after patching fuloong's boot argument)

> Fallback within linux is MACH_LEMOTE_FL2F which is the one used with
> the argument "lemote-fuloong-2f-box" (not saying this bug shouldn't be
> fixed, but ...).=20

I didn't find a method to make linux report the actual mach type that it
is running with, so I don't know what it fell back to, and I just went
the safe route of patching my version of grub.

cheers,

David
=2D-=20
GnuPG public key: http://dvdkhlng.users.sourceforge.net/dk.gpg
Fingerprint: B17A DC95 D293 657B 4205  D016 7DEF 5323 C174 7D40

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEARECAAYFAk6r5s4ACgkQfe9TI8F0fUCI1gCdF1RYzfCcuXMftiCaXWAXucCQ
AGoAn29a6AUPkGKf9MOhvNWYYw+VzR93
=vNpS
-----END PGP SIGNATURE-----
--=-=-=--

