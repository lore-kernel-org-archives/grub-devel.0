Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LO3A7-0001PN-NH
	for mharc-grub-devel@gnu.org; Fri, 16 Jan 2009 23:51:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LO3A4-0001Lz-8e
	for grub-devel@gnu.org; Fri, 16 Jan 2009 23:51:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LO3A1-0001JL-UN
	for grub-devel@gnu.org; Fri, 16 Jan 2009 23:51:54 -0500
Received: from [199.232.76.173] (port=43045 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LO3A1-0001JI-SA
	for grub-devel@gnu.org; Fri, 16 Jan 2009 23:51:53 -0500
Received: from gateway13.websitewelcome.com ([67.18.70.11]:38495)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1LO3A1-0003Gy-CS
	for grub-devel@gnu.org; Fri, 16 Jan 2009 23:51:53 -0500
Received: (qmail 770 invoked from network); 17 Jan 2009 05:06:48 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway13.websitewelcome.com with SMTP; 17 Jan 2009 05:06:48 -0000
Received: from [67.185.177.95] (port=44603 helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1LO39p-0007xA-QJ; Fri, 16 Jan 2009 22:51:42 -0600
Date: Fri, 16 Jan 2009 20:51:45 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090116205145.4e3dbb03@gibibit.com>
In-Reply-To: <87fxji62u2.wl%neal@walfield.org>
References: <87fxji62u2.wl%neal@walfield.org>
X-Mailer: Claws Mail 3.7.0 (GTK+ 2.14.7; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/v3kvqH/KXmKPgqc_72/B0qT";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: neal@walfield.org
Subject: Re: customizing grub-mkrecue images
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
X-List-Received-Date: Sat, 17 Jan 2009 04:51:56 -0000

--Sig_/v3kvqH/KXmKPgqc_72/B0qT
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Sat, 17 Jan 2009 04:14:45 +0100
"Neal H. Walfield" <neal@walfield.org> wrote:

> Hi,
>=20
> grub-mkrescue is quite useful, however, I'd like to be able to
> customize the image it creates a bit more than it currently supports.
> In particular, I'd like to load another config file at boot time.  The
> attached patch enables this by way of a new option, --configfile.
>=20
> A more general solution to the customization problem would be to load
> a config file at image compilation time.  This could be used to solve
> my problem.  However, as it is an additional level of indirection,
> perhaps both options would be useful.
>=20
> Thoughts?

You can already do this with the --overlay=3DDIR option.  I do this to
add fonts, images, and graphical menu themes to the resulting ISO image
in addition to my custom grub.cfg.

Your option --configfile option does make the case when you only want
to include your own grub.cfg file easier, by not requiring you to
create a directory hierarchy of DIR/boot/grub/ to contain grub.cfg
first.

Regards,
Colin

--Sig_/v3kvqH/KXmKPgqc_72/B0qT
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAklxY+MACgkQokx8fzcGbYcPlwCgn8PJ2tPJ65T2sUzFa9Yh9QEs
9YAAn1XIfaYCpa8glZX+RM6d5CfyqcBF
=1RI3
-----END PGP SIGNATURE-----

--Sig_/v3kvqH/KXmKPgqc_72/B0qT--


