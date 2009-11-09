Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7X68-0001Kg-UP
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 11:28:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7X63-0001J4-U8
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:28:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7X5y-0001He-Uy
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:28:02 -0500
Received: from [199.232.76.173] (port=51248 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1N7X5x-0001HA-Og; Mon, 09 Nov 2009 11:27:57 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50690 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-sender-thzx2ayt@aybabtu.com>)
	id 1N7X5x-0003eX-1w; Mon, 09 Nov 2009 11:27:57 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-sender-thzx2ayt@aybabtu.com>)
	id 1N7X5t-0000KI-Um; Mon, 09 Nov 2009 17:27:54 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-sender-thzx2ayt@aybabtu.com>)
	id 1N7X5t-0001P0-Cq; Mon, 09 Nov 2009 17:27:53 +0100
Date: Mon, 9 Nov 2009 17:27:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org, info-gnu@gnu.org
Message-ID: <20091109162753.GA5192@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="1LKvkjL3sHcu1TtY"
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: coreboot@coreboot.org
Subject: GRUB 1.97.1 released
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
X-List-Received-Date: Mon, 09 Nov 2009 16:28:04 -0000


--1LKvkjL3sHcu1TtY
Content-Type: multipart/mixed; boundary="gKMricLos+KVdGMg"
Content-Disposition: inline


--gKMricLos+KVdGMg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


Hi,

GNU GRUB version 1.97.1 has been released.

GRUB, also known as the GRand Unified Bootloader, is a modular, portable
bootloader that supports a number of platforms, including standard BIOS-bas=
ed
PCs, IEEE-1275 platforms (such as the OLPC and some PowerPC/Sparc64 hardwar=
e)
and coreboot, the free (as in freedom) pre-boot initialization framework.

  <http://www.gnu.org/software/grub/>

This is a bug-fix release for a number of problems (excerpt from NEWS file
is attached) that weren't detected in time for GRUB 1.97, including a
security fix, misc fixes for GNU/Hurd support, and a number of improvements
in documentation and error messages (specially coreboot-related).

A source tarball for the new release can be found at:

  http://alpha.gnu.org/gnu/grub/grub-1.97.1.tar.gz

and its GPG detached signature [*]:

  http://alpha.gnu.org/gnu/grub/grub-1.97.1.tar.gz.sig

[*] You can use either of the above signature file to verify that
the corresponding file (without the .sig suffix) is intact.  First,
be sure to download both the .sig file and the corresponding tarball.
Then, run a command like this:

  gpg --verify grub-1.97.1.tar.gz.sig

If that command fails because you don't have the required public key,
then run this command to import it:

  gpg --keyserver keys.gnupg.net --recv-keys DEA2C38E

and rerun the `gpg --verify' command.

This release was bootstrapped with the following tools:
  Autoconf 2.61
  Ruby 1.8.7

GCC 4.4 is the recommended version for building it, although any version
starting with 4.1.3 is supported in this release.

--=20
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."

--gKMricLos+KVdGMg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=NEWS

New in 1.97.1:

* Security fix in password-checking functionality.

* Fixes for GNU/Hurd support.

* Fix build problem on MacOSX.

* Misc improvements in documentation and error messages.

--gKMricLos+KVdGMg--

--1LKvkjL3sHcu1TtY
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBCgAGBQJK+EMJAAoJELd1onhloKnO1REQALE+QEjedF5Hql9KsEymoeNu
aYwbK/HAxfk/Q7+1VBcov6U3pfZ4u5Se6ISANx2nPSN6sEDYzNpJor72Dqjod+rP
1jeNhyduu3gwAJ7b8v79ZDQZH4GtsgTL1P/3B6HDy9oHatITE2ZPvW6TDjvZvqeW
Dt+5dbvVANVA5mXBlyp+GKaJDIuDV/nEigTdJM0NU/CGFfeaZ70NSlq6chjyf1He
Q/Bj8SzbcgVfrIEONID7QfVUmcf/ldtlRxTGfdoNzYQIuhj2HMMud4gaeR6EJ3Mu
/nk9lykwxrNcLeVy++dyrAcAtP1QP5m5qRA8Kr+k46XL5raR94JTUdp2oKUztadS
ca325O8dAV34yiP6btOOWaLsxeLtPbIf/qhUNnYIHBh/iTOJgqkD50MpdQNSr43A
uBUrMI/tA9JVc2DumT+RwyOzdK1mdPK8/OH50CwKyMF1OnChINv4Gq2z6fBDn0Fz
QN1iu3q+isE9r4SK4d88BQNoclM3/JGUi0J5M8Gi4WeQ5k4SYoyb9mUL+1p5Sow0
w5TI8re4n7XujtZ0rjjbnjbc3QN2/TpIydsp+N0gExGn69OSwFz12r3acTG9/5FR
bp+M53mUPlVH6iz8SE8MPB3uD3Qhrs5m70TKf8kNr3vRPwvBU8iSv2Qo8N6LQwnb
jdUNFo734uoiO3/layhN
=LRR4
-----END PGP SIGNATURE-----

--1LKvkjL3sHcu1TtY--


