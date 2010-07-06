Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWGS3-0001jp-Ar
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 18:17:15 -0400
Received: from [140.186.70.92] (port=36590 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWBIe-0006jt-Ra
	for grub-devel@gnu.org; Tue, 06 Jul 2010 12:47:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <madduck@piper.oerlikon.madduck.net>)
	id 1OWBHp-0003qU-19
	for grub-devel@gnu.org; Tue, 06 Jul 2010 12:46:22 -0400
Received: from clegg.madduck.net ([193.242.105.96]:46691)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <madduck@piper.oerlikon.madduck.net>)
	id 1OWBHo-0003pC-P6
	for grub-devel@gnu.org; Tue, 06 Jul 2010 12:46:20 -0400
Received: from piper.oerlikon.madduck.net (piper.oerlikon.madduck.net
	[IPv6:2a01:198:4e2:0:211:2fff:fe6b:c869])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "piper.oerlikon.madduck.net",
	Issuer "CAcert Class 3 Root" (verified OK))
	by clegg.madduck.net (postfix) with ESMTPS id C97281D4099;
	Tue,  6 Jul 2010 18:46:07 +0200 (CEST)
Received: by piper.oerlikon.madduck.net (Postfix, from userid 1000)
	id DB99816C9; Tue,  6 Jul 2010 18:46:06 +0200 (CEST)
Date: Tue, 6 Jul 2010 18:46:06 +0200
From: martin f krafft <madduck@debian.org>
To: Colin Watson <cjwatson@ubuntu.com>
Message-ID: <20100706164606.GB2773@piper.oerlikon.madduck.net>
Mail-Followup-To: Colin Watson <cjwatson@ubuntu.com>, grub-devel@gnu.org
References: <20100702131348.GX21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-ripemd160;
	protocol="application/pgp-signature"; boundary="uxuisgdDHaNETlh8"
Content-Disposition: inline
In-Reply-To: <20100702131348.GX21862@riva.ucam.org>
X-Motto: Keep the good times rollin'
X-OS: Debian GNU/Linux squeeze/sid kernel 2.6.33-2-amd64 x86_64
X-Spamtrap: madduck.bogus@madduck.net
X-Subliminal-Message: debian/rules!
Organization: The Debian project
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Virus-Scanned: clamav-milter 0.96.1 at clegg
X-Virus-Status: Clean
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Mailman-Approved-At: Tue, 06 Jul 2010 18:17:13 -0400
Cc: grub-devel@gnu.org
Subject: Re: mdadm 1.x device naming
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Jul 2010 16:47:38 -0000


--uxuisgdDHaNETlh8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

also sprach Colin Watson <cjwatson@ubuntu.com> [2010.07.02.1513 +0200]:
> Does anyone object to this simple scheme?
>=20
>   /dev/md/NAME =3D> (md/NAME)
>   all other md device name formats as before

That's what I use in the mdadm package too.

> As far as I'm aware, we don't use slashes in GRUB device names right
> now, so this is a bit novel; but I wanted to minimise the chance of
> clashes and confusion, and I don't believe using a slash should actually
> do any harm.

You could use a dash like LVM too.

And do keep in mind that named arrays still have a super-minor field
with the number, just like the 0.9 metadata ones, so you don't have
to use names. But I agree that it's better.

--=20
 .''`.   martin f. krafft <madduck@d.o>      Related projects:
: :'  :  proud Debian developer               http://debiansystem.info
`. `'`   http://people.debian.org/~madduck    http://vcs-pkg.org
  `-  Debian - when you have better things to do than fixing systems
=20
"common sense is the collection of prejudices
 acquired by age eighteen."
                                                    -- albert einstein

--uxuisgdDHaNETlh8
Content-Type: application/pgp-signature; name="digital_signature_gpg.asc"
Content-Description: Digital signature (see http://martin-krafft.net/gpg/)
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEAREDAAYFAkwzXc4ACgkQIgvIgzMMSnWGMQCfQab5WwUJXFttIto+5oaGRCwZ
Z+YAmwXmO100Z/kuKp9kJEvvJhaX77nY
=/2Yg
-----END PGP SIGNATURE-----

--uxuisgdDHaNETlh8--


