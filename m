Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNqPr-0006z1-H3
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 11:19:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNqPm-0006x5-Dy
	for grub-devel@gnu.org; Thu, 24 Dec 2009 11:19:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNqPi-0006wd-0w
	for grub-devel@gnu.org; Thu, 24 Dec 2009 11:19:50 -0500
Received: from [199.232.76.173] (port=48230 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1NNqPh-0006wa-S4; Thu, 24 Dec 2009 11:19:45 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47013 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>)
	id 1NNqPL-0002ds-60; Thu, 24 Dec 2009 11:19:45 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NNqMw-0006PU-1K; Thu, 24 Dec 2009 17:16:54 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NNqMv-0002AN-Bw; Thu, 24 Dec 2009 17:16:53 +0100
Date: Thu, 24 Dec 2009 17:16:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091224161653.GA16153@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xHFwDpU9dbj6ez1V"
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: info-gnu@gnu.org
Subject: Multiboot 0.6.96 released
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Dec 2009 16:19:50 -0000


--xHFwDpU9dbj6ez1V
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


Hi,

Version 0.6.96 of the Multiboot specification has been released.

Multiboot is a specification document which attempts to unify bootloading
across Operating System kernels.  Its  reference implementation, GNU GRUB,
is the most widely deployed free  software bootloader, as a consequence of
this and its clean, legacy-free design, it is a widely adopted specification
for new OS kernel projects.

Among a number of editorial improvements, this version of Multiboot includes
a rewrite of the `multiboot.h' header,  which has been  imported  from GRUB
sources.  This header is more  complete than the previous  version, and is
licensed under permissive terms as a compromise to foster the development of
Multiboot-compliant kernels.

Previous versions of Multiboot were released with the same source  tarball
as  GRUB Legacy.  However,  as GRUB  Legacy is  obsolete (we  have moved
development to GRUB 2 for several years), and no future release is planned,
Multiboot is now provided in a separate source tarball.

A source tarball for the new release can be found at:

  http://alpha.gnu.org/gnu/grub/multiboot-0.6.96.tar.gz

and its GPG detached signature [*]:

  http://alpha.gnu.org/gnu/grub/multiboot-0.6.96.tar.gz.sig

[*] You can use either of the above signature files to verify that
the corresponding file (without the .sig suffix) is intact.  First,
be sure to download both the .sig file and the corresponding tarball.
Then, run a command like this:

  gpg --verify multiboot-0.6.96.tar.gz.sig

If that command fails because you don't have the required public key,
then run this command to import it:

  gpg --keyserver keys.gnupg.net --recv-keys DEA2C38E

and rerun the `gpg --verify' command.

This release was bootstrapped with the following tools:

  Autoconf 2.61
  Automake 1.10.1

--=20
Robert Millan

  "Be the change you want to see in the world" -- Gandhi

--xHFwDpU9dbj6ez1V
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBCgAGBQJLM5P0AAoJELd1onhloKnO7bIQAJb0Msi76HqHTA9PZlRk5uxf
oytBAMLO5F16xbAqleeC8dYes/GBkvbBmEHdkF7RG3/+FCwitJU761WPq7rOEYZG
VjtvLpCXwJnQJI9A7CBxS5b7aMd0gQuEponTRTZX349xNYMncfMF7BC4FNCcp7K+
Aa/ZAED8Huqr3vfHdOdy68muFnKXFZKCEIq1zLiFnHhjdg+ChsTsU0jD5tNaodPX
qJfHAhRF5z+QvLwFFZYeRfdTisWYswKqAa6z3ZrPwP8VE3uNSdInF1emox0Do+Pk
ROD/rlRRQFHKZNvmH0LiAfRGJWhUHlh0eyphoqcs0hezckGxKG3kpvnVw5dTIgEp
S2ay8RLMyuUq53hUaBv5+Bn/g28PIYi8T9/koKW23DjiuCM/iiJyZ0QigN6fv8vK
fYuNODcUFIZu80tAcIbkYY2MFJKxLnBH1K5GaJpYYTxXtoUjF8DgP8eH+rrEClUw
EozArDH7uRE8OUJGHmGtuXE8lHsfwXI6ykREC2kVKmrvJDHB9aT5TMx5uPcA2Md4
udND9NM4nY5UWEb/+1ZzoKk9zS3M3jgLeOgZPDkvuoNuMZKSpErbiBJGx2QvdP9n
EEroId6Jyp+IO+1rne2DIbkKGMr52UaQJC4la8mub1ZgiGzXZrqYq4Umoo5sSpOo
vPm/E//vG9r9vDyXAoUn
=9HZp
-----END PGP SIGNATURE-----

--xHFwDpU9dbj6ez1V--


