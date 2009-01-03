Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJAtu-0007Ga-PV
	for mharc-grub-devel@gnu.org; Sat, 03 Jan 2009 13:07:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJAts-0007G0-PE
	for grub-devel@gnu.org; Sat, 03 Jan 2009 13:07:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJAtr-0007Fo-Bo
	for grub-devel@gnu.org; Sat, 03 Jan 2009 13:07:04 -0500
Received: from [199.232.76.173] (port=57138 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJAtr-0007Fl-5o
	for grub-devel@gnu.org; Sat, 03 Jan 2009 13:07:03 -0500
Received: from gateway01.websitewelcome.com ([69.56.142.19]:56078)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1LJAtq-0007qJ-MC
	for grub-devel@gnu.org; Sat, 03 Jan 2009 13:07:02 -0500
Received: (qmail 32296 invoked from network); 3 Jan 2009 18:29:05 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway01.websitewelcome.com with SMTP; 3 Jan 2009 18:29:05 -0000
Received: from [67.185.177.95] (port=36830 helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1LJAtl-0003vD-QQ; Sat, 03 Jan 2009 12:06:57 -0600
Date: Sat, 3 Jan 2009 10:06:56 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090103100656.1cfa6d3c@gibibit.com>
In-Reply-To: <ca0f59980901030953p45c5345el2c323a7c9cf3f62f@mail.gmail.com>
References: <ca0f59980901030953p45c5345el2c323a7c9cf3f62f@mail.gmail.com>
X-Mailer: Claws Mail 3.7.0 (GTK+ 2.14.5; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/hbV0MU_EliajQeszuLg+aie";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: bean123ch@gmail.com
Subject: Re: Problem with fonts in different width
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
X-List-Received-Date: Sat, 03 Jan 2009 18:07:05 -0000

--Sig_/hbV0MU_EliajQeszuLg+aie
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Sun, 4 Jan 2009 01:53:16 +0800
Bean <bean123ch@gmail.com> wrote:

> Hi,
>=20
> Unicode characters are split into two sizes, 16x16 and 16x8, and are
> stored in different files, for example:
>=20
> f16.pcf.gz
> -efont-fixed-medium-r-normal--16-160-75-75-c-160-iso10646-1
>=20
> h16.pcf.gz
> -efont-fixed-medium-r-normal--16-160-75-75-c-80-iso10646-1
>=20
> They can be converted to f16.pf2 and h16.pf2. However, only one font
> can be active at at time. So if we use both full and half width
> characters, some of them is not displayed properly. The pf2 format
> seems to allow different font widths. Perhaps the converter should
> allow multiple input, so that we can merge the two fonts into one pf2
> ?

This would be fairly simple to do.  The font would then effectively be
a proportional-width font since the new font engine+gfxterm does not
handle "bi-width" fonts in a character-cell environment.

I try adding the multiple font input feature when I have a chance.
Vesa wants the convert re-implemented in C, though, which will take
some time.

Regards,
Colin

--Sig_/hbV0MU_EliajQeszuLg+aie
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAklfqUIACgkQokx8fzcGbYfbsQCZAfnYwsM+4onBYK20LOak/VAJ
kJAAn2Vl1uwMFdz3YBM2SvCoC8XNPqoS
=jV9x
-----END PGP SIGNATURE-----

--Sig_/hbV0MU_EliajQeszuLg+aie--


