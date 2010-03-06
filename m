Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1No1QR-0003km-33
	for mharc-grub-devel@gnu.org; Sat, 06 Mar 2010 16:20:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1No1QO-0003ke-RC
	for grub-devel@gnu.org; Sat, 06 Mar 2010 16:20:41 -0500
Received: from [140.186.70.92] (port=42745 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1No1QN-0003kF-9L
	for grub-devel@gnu.org; Sat, 06 Mar 2010 16:20:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1No1QL-0005YA-Ua
	for grub-devel@gnu.org; Sat, 06 Mar 2010 16:20:39 -0500
Received: from mail-fx0-f222.google.com ([209.85.220.222]:48890)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1No1QL-0005Y2-Q8
	for grub-devel@gnu.org; Sat, 06 Mar 2010 16:20:37 -0500
Received: by fxm22 with SMTP id 22so889812fxm.26
	for <grub-devel@gnu.org>; Sat, 06 Mar 2010 13:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:x-enigmail-version
	:content-type; bh=jZM+7bMblEe6Xs1O//v1/0V3fIQB7ghBcGUeLC4isqg=;
	b=maV/egDGzK694qerKBnGi9vlt71qAcKeuYljGbWAn4TwwPv8dVw4V2IAuVp872ctls
	MsG/0EuXsiF9fFkHO9ekPMoFD7dAajGrXeBwRn8SIMPqJkFwtTKCoWHv5M3AYLH/9/Gf
	4oKRhf2QkJk0VZZjy7TeTN2OrK4aRUpx8G00Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:x-enigmail-version:content-type;
	b=TIIOaYDI7UqTHpHpCFWVCFLNt8wXbgUkO6ah5SoEQga/4flfoagiYi8erMfgFE2x8R
	tbFnDvP7fkEiorT9hYoknjPojlCmCWlGYDBXQT/2D0R4uqZj9w9AjsUYDbL9bLJOUVsG
	5LrvdYkskI8V9DOnH4j0J9/6hL52AFz0Ouhv4=
Received: by 10.86.236.26 with SMTP id j26mr5068479fgh.77.1267910434680;
	Sat, 06 Mar 2010 13:20:34 -0800 (PST)
Received: from debian.bg45.phnet (44-56.203-62.cust.bluewin.ch [62.203.56.44])
	by mx.google.com with ESMTPS id 3sm2636009fge.20.2010.03.06.13.20.33
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 06 Mar 2010 13:20:33 -0800 (PST)
Message-ID: <4B92C716.3050204@gmail.com>
Date: Sat, 06 Mar 2010 22:20:22 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCD326B748D0007D017BCE7DE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Felix Zielcke <fzielcke@z-51.de>, Colin Watson <cjwatson@ubuntu.com>,
	Robert Millan <rmh@aybabtu.com>
Subject: GRUB 1.98 released.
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
X-List-Received-Date: Sat, 06 Mar 2010 21:20:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCD326B748D0007D017BCE7DE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all

I'm proud to announce the release of GNU GRUB version 1.98.

GRUB, also known as the GRand Unified Bootloader, is a modular, portable
bootloader that supports a number of platforms, including standard BIOS-b=
ased
PCs, IEEE-1275 platforms (such as the OLPC and some PowerPC/Sparc64 hardw=
are)
and coreboot, the free (as in freedom) pre-boot initialization framework.=

This is the first time that we include Yeeloong support. Yeeloong is free=
 (as in freedom)
Loongson-2F-based (MIPS compliant CPU) laptop. This release can only be c=
hainloaded from PMON
but on PLCC version is on its way.
This is also a first time that widget-based menu is included into officia=
l release.
Other major improvements include (extract from NEWS file):

* Multiboot on EFI support.

* Saved default menu entry support, with new utilities `grub-reboot' and
  `grub-set-default'.

* Unit testing framework.

* Support for multiple terminals.

* Encrypted password support, with a new utility `grub-mkpasswd-pbkdf2'.

* `grub-mkfloppy' removed; use `grub-mkrescue' to create floppy images.

* Add grub-probe support for GNU/Hurd.

* Add support for gettext.

  <http://www.gnu.org/software/grub/>

A source tarball for the new release can be found at:

  http://alpha.gnu.org/gnu/grub/grub-1.98.tar.gz

and its GPG detached signature [*]:

  http://alpha.gnu.org/gnu/grub/grub-1.98.tar.gz.sig

[*] You can use either of the above signature files to verify that
the corresponding file (without the .sig suffix) is intact.  First,
be sure to download both the .sig file and the corresponding tarball.
Then, run a command like this:

  gpg --verify grub-1.97.tar.gz.sig

If that command fails because you don't have the required public key,
then run this command to import it:

  gpg --keyserver keys.gnupg.net --recv-keys E82E4209

and rerun the `gpg --verify' command.

This release was bootstrapped with the following tools:
  Autoconf 2.65
  Ruby 1.8.7

GCC 4.4 is the recommended version for building it, although any version
starting with 4.1.3 is supported in this release.

I hope you enjoy using GRUB as much as we enjoyed developing it.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigCD326B748D0007D017BCE7DE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuSxyAACgkQNak7dOguQgkTTgEAumJCCrA+1jubF2POho2Dlb4C
U+Kml4FkbK7+s3KCL8EA/RqHpLUC6nFkspYFVJCnT2B1VscLFAoCpFx5+Pm6K/yW
=dzKC
-----END PGP SIGNATURE-----

--------------enigCD326B748D0007D017BCE7DE--


