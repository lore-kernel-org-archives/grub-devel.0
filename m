Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDj97-0007rZ-Rs
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2008 12:56:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDj96-0007r5-Aq
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:56:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDj93-0007qF-VO
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:55:59 -0400
Received: from [199.232.76.173] (port=36051 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDj93-0007qC-Qs
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:55:57 -0400
Received: from clegg.madduck.net ([193.242.105.96]:34270)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <madduck@piper.oerlikon.madduck.net>)
	id 1KDj93-0000RW-58
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:55:57 -0400
Received: from wall.oerlikon.madduck.net (84-75-148-163.dclient.hispeed.ch
	[84.75.148.163])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "wall.oerlikon.madduck.net",
	Issuer "CAcert Class 3 Root" (verified OK))
	by clegg.madduck.net (postfix) with ESMTP id C5D1B1D40A1;
	Tue,  1 Jul 2008 18:55:38 +0200 (CEST)
Received: from piper.oerlikon.madduck.net (piper.oerlikon.madduck.net
	[192.168.14.3])
	by wall.oerlikon.madduck.net (Postfix) with ESMTP id 13A869F1FB;
	Tue,  1 Jul 2008 18:55:38 +0200 (CEST)
Received: by piper.oerlikon.madduck.net (Postfix, from userid 1000)
	id B14F5447C; Tue,  1 Jul 2008 18:55:37 +0200 (CEST)
Date: Tue, 1 Jul 2008 18:55:37 +0200
From: martin f krafft <madduck@madduck.net>
To: grub developers mailing list <grub-devel@gnu.org>
Message-ID: <20080701165537.GA7695@piper.oerlikon.madduck.net>
Mail-Followup-To: grub developers mailing list <grub-devel@gnu.org>,
	488840-forwarded@bugs.debian.org
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="5mCyUwZo2JvN/JJP"
Content-Disposition: inline
X-Motto: Keep the good times rollin'
X-OS: Debian GNU/Linux lenny/sid kernel 2.6.25-2-amd64 x86_64
X-Spamtrap: madduck.bogus@madduck.net
X-Subliminal-Message: debian/rules!
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Virus-Scanned: ClamAV 0.93.1/7605/Tue Jul 1 17:30:56 2008 on
	clegg.madduck.net
X-Virus-Status: Clean
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 488840-forwarded@bugs.debian.org
Subject: grub kernel flavours (feature proposal)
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
X-List-Received-Date: Tue, 01 Jul 2008 16:56:00 -0000


--5mCyUwZo2JvN/JJP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Dear grub developers,

Debian's grub1 had a nice feature where its update-grub script would
create additional stanzas with different arguments for each kernel
it found. You configured it like this:

  ## altoption boot targets option
  ## multiple altoptions lines are allowed
  ## e.g. altoptions=3D(extra menu suffix) extra boot options
  ##      altoptions=3D(single-user) single
  # altoptions=3D(single-user) single
  # altoptions=3D(rootdelay) rootdelay=3D10

and this would cause three stanzas for each kernel version to be
created, each with a different kernel line.

With grub2, I note how /etc/grub.d/10_linux hardcodes that there
should be a plain and a single-user stanza for each kernel. Someone
has recently requested for this to be optional[0].

0. http://bugs.debian.org/476536

Instead, I propose to handle single-user mode via functionality
similar to what Debian had for grub1[1].

1. http://bugs.debian.org/488840

I'd be willing to have a go at this, but I can't quite decide/figure
out where to configure these altoptions/flavours. Any ideas?

--=20
martin | http://madduck.net/ | http://two.sentenc.es/
=20
a woman is an occasional pleasure
but a cigar is always a smoke.
                                                       -- groucho marx
=20
spamtraps: madduck.bogus@madduck.net

--5mCyUwZo2JvN/JJP
Content-Type: application/pgp-signature; name="digital_signature_gpg.asc"
Content-Description: Digital signature (see http://martin-krafft.net/gpg/)
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAkhqYYkACgkQIgvIgzMMSnUnygCffTbWsqd1/wwn7SWeEs7Arqdb
vpwAoMG4tqDFJ4EQNf8XyAgRGzbgurTi
=et7o
-----END PGP SIGNATURE-----

--5mCyUwZo2JvN/JJP--


