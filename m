Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDzwu-00080u-6U
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 06:52:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDzws-0007yt-Gk
	for grub-devel@gnu.org; Wed, 02 Jul 2008 06:52:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDzwp-0007wP-40
	for grub-devel@gnu.org; Wed, 02 Jul 2008 06:52:29 -0400
Received: from [199.232.76.173] (port=34843 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDzwo-0007wJ-U2
	for grub-devel@gnu.org; Wed, 02 Jul 2008 06:52:26 -0400
Received: from clegg.madduck.net ([193.242.105.96]:58368)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <madduck@piper.oerlikon.madduck.net>)
	id 1KDzwo-0000sf-83
	for grub-devel@gnu.org; Wed, 02 Jul 2008 06:52:26 -0400
Received: from wall.oerlikon.madduck.net (84-75-148-163.dclient.hispeed.ch
	[84.75.148.163])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "wall.oerlikon.madduck.net",
	Issuer "CAcert Class 3 Root" (verified OK))
	by clegg.madduck.net (postfix) with ESMTP id 95AB01D40A1;
	Wed,  2 Jul 2008 12:52:18 +0200 (CEST)
Received: from piper.oerlikon.madduck.net (piper.oerlikon.madduck.net
	[192.168.14.3])
	by wall.oerlikon.madduck.net (Postfix) with ESMTP id A29189F1EB;
	Wed,  2 Jul 2008 12:52:17 +0200 (CEST)
Received: by piper.oerlikon.madduck.net (Postfix, from userid 1000)
	id 4B996C1530; Wed,  2 Jul 2008 12:52:17 +0200 (CEST)
Date: Wed, 2 Jul 2008 12:52:17 +0200
From: martin f krafft <madduck@madduck.net>
To: grub developers mailing list <grub-devel@gnu.org>,
	488840-forwarded@bugs.debian.org
Message-ID: <20080702105217.GA23665@piper.oerlikon.madduck.net>
Mail-Followup-To: grub developers mailing list <grub-devel@gnu.org>,
	488840-forwarded@bugs.debian.org
References: <20080701165537.GA7695@piper.oerlikon.madduck.net>
	<20080701175607.GB26400@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="y0ulUmNC+osPPQO6"
Content-Disposition: inline
In-Reply-To: <20080701175607.GB26400@thorin>
X-Motto: Keep the good times rollin'
X-OS: Debian GNU/Linux lenny/sid kernel 2.6.25-2-amd64 x86_64
X-Spamtrap: madduck.bogus@madduck.net
X-Subliminal-Message: debian/rules!
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Virus-Scanned: ClamAV 0.93.1/7614/Wed Jul 2 11:53:18 2008 on
	clegg.madduck.net
X-Virus-Status: Clean
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: grub kernel flavours (feature proposal)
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
X-List-Received-Date: Wed, 02 Jul 2008 10:52:30 -0000


--y0ulUmNC+osPPQO6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

also sprach Robert Millan <rmh@aybabtu.com> [2008.07.01.1956 +0200]:
> The usual way to alter behaviour of our update-grub add-ons is to define
> variables in /etc/default/grub.  However, what you want to do can result
> in a quite complicated layout (I suppose we'll have to live with that).

Isn't /etc/default/grub a Debian thing?

> Also, note that we intend to support gettextization of "single-user"
> someday..

Okay, so two layers...

--=20
martin | http://madduck.net/ | http://two.sentenc.es/
=20
"africa is a nation..."
                                                      - george w. bush
=20
spamtraps: madduck.bogus@madduck.net

--y0ulUmNC+osPPQO6
Content-Type: application/pgp-signature; name="digital_signature_gpg.asc"
Content-Description: Digital signature (see http://martin-krafft.net/gpg/)
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAkhrXeAACgkQIgvIgzMMSnXeTQCdG80iWlL6nVE7iHTprmW3k9Yz
KsMAn3jwnlH+HoO6XNlOD4xV0F6nXcY4
=7zDQ
-----END PGP SIGNATURE-----

--y0ulUmNC+osPPQO6--


