Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4jnH-0000lv-Kr
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 23:15:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4jn7-0000lc-QL
	for grub-devel@gnu.org; Sat, 18 Jan 2014 23:15:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4jmz-0000Kd-CX
	for grub-devel@gnu.org; Sat, 18 Jan 2014 23:15:21 -0500
Received: from mail-lb0-x22f.google.com ([2a00:1450:4010:c04::22f]:60145)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4jmz-0000KT-5d
	for grub-devel@gnu.org; Sat, 18 Jan 2014 23:15:13 -0500
Received: by mail-lb0-f175.google.com with SMTP id p9so1726184lbv.20
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 20:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=ipM+FVNnO1H9jCCi0/BJY0duGQJxFE8ZtxfCT032diI=;
	b=LEnstLQxh2oHz2Wj6baxoWB4mMdhUmoyqTlHalsFoOD9qOiwH/tPLE9ORFjZUEaap5
	vTxeaIeNqCIBYvrlT3xANN0nnRAu3KLSJNoBiY7Zw96TpFC7I+ptLfrktRhE1KlCD7K2
	9HjydKE+/RurojtdW0qfVqUEqOIWM2HVaJG8yg4GklvXtmD9hZzNSTAUbi3F+uzIvFaN
	Se3s5Od5byJ4a7/QTOpm1uAhSfP8cwDlsNVMvgrqW4/spyqUOxz7C1NEkhajiNY81Erx
	V+eMdcMncG7sGpH7g2xhXs9EInRpyGc/GsvvC6tRH+4bXDD5sW8jU+gjjirHzHCySTGX
	tBXQ==
X-Received: by 10.152.20.6 with SMTP id j6mr6456561lae.8.1390104911827;
	Sat, 18 Jan 2014 20:15:11 -0800 (PST)
Received: from opensuse.site (ppp91-76-163-241.pppoe.mtu-net.ru.
	[91.76.163.241])
	by mx.google.com with ESMTPSA id z3sm12863883lag.10.2014.01.18.20.15.10
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 20:15:10 -0800 (PST)
Date: Sun, 19 Jan 2014 08:15:09 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] add GRUB_WINDOWS_DLLS to make windowsdir to allow
	shipping runtime files
Message-ID: <20140119081509.1db69b7c@opensuse.site>
In-Reply-To: <52DB291D.5050800@gmail.com>
References: <1390062368-17349-1-git-send-email-arvidjaar@gmail.com>
	<52DB291D.5050800@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/.3cxp5ms2ISoTMYtFNbZ9Hj";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22f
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
X-List-Received-Date: Sun, 19 Jan 2014 04:15:30 -0000

--Sig_/.3cxp5ms2ISoTMYtFNbZ9Hj
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 19 Jan 2014 02:23:41 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 18.01.2014 17:26, Andrey Borzenkov wrote:
> > export GRUB_EXTRA_DLLS=3D"/path/to/liblzma.dll /path/to/libintl.dll"
> > make
> > make windowszip
> Perhaps a better name to indicate that you could use it to add any extra
> files to zip. Perhaps GRUB_WINDOWS_EXTRA_DIST ?
>=20

I thought about it, but was not sure - *DIST would imply arbitrary
file location inside archive and that becomes far too complicated. But I
do not have strong preference.

--Sig_/.3cxp5ms2ISoTMYtFNbZ9Hj
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlLbUU0ACgkQR6LMutpd94y5RgCfSX9gF8d67YmVk6G/8cfSPsDm
ckUAnA2FPZxwK0HWtwdZfJowWZsfMnoK
=XUlo
-----END PGP SIGNATURE-----

--Sig_/.3cxp5ms2ISoTMYtFNbZ9Hj--

