Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4YDx-0004Ot-0t
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 10:54:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38972)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4YDm-0004OD-HM
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:54:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4YDe-0003e0-3X
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:54:06 -0500
Received: from mail-la0-x234.google.com ([2a00:1450:4010:c03::234]:60708)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4YDd-0003dr-Qx
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:53:58 -0500
Received: by mail-la0-f52.google.com with SMTP id c6so4355300lan.25
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 07:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=7qf34cKUt5i0Hm5ZJSMphofJvOFHuS7dcyS7ph9SsCo=;
	b=np62LbSb+52tZxCMi7ubwVJTtEmLWH8y+mbfjsqir0n2NWmnZRWPJ0MdpGppf5xJJ5
	i7Ve3s98uvHvI/oGvr3eLuUOhFL0aNfTBmR/8fp6zF9DGBsCslzducnt9Zj8LpnCWJqd
	RtjP2E+504PnxHY+3S7V00w9JOtGevt2HzMRuIhdXksfR2MDlFqUtWxwE9J/L7lEOtQ8
	m3tvEPEsWM0UaN+ybhbxST8aEoxfG6ypLLF0JrZdaQ63gCy+0JB1IMj5xrdZhNOvhj7F
	MOKNVG046i4ml5aMN6UKaBv7SG7ZVzAFD9L+KufyKwebccZ2KiYJt/vWubqmKuH3cwGW
	rKKA==
X-Received: by 10.152.116.4 with SMTP id js4mr211068lab.53.1390060436078;
	Sat, 18 Jan 2014 07:53:56 -0800 (PST)
Received: from opensuse.site (ppp91-76-163-241.pppoe.mtu-net.ru.
	[91.76.163.241]) by mx.google.com with ESMTPSA id
	ld10sm11398888lab.8.2014.01.18.07.53.55 for <grub-devel@gnu.org>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 07:53:55 -0800 (PST)
Date: Sat, 18 Jan 2014 19:53:51 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Use _W64 to detect MinGW W64-32 instead of
	_FILE_OFFSET_BITS
Message-ID: <20140118195352.1f1b49e1@opensuse.site>
In-Reply-To: <52DA9C2D.3070501@gmail.com>
References: <1388311800-27081-1-git-send-email-arvidjaar@gmail.com>
	<1389668746-1117-1-git-send-email-arvidjaar@gmail.com>
	<52DA9C2D.3070501@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/vQxYhrym4MLoll2ZCfUAoHT";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::234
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
X-List-Received-Date: Sat, 18 Jan 2014 15:54:15 -0000

--Sig_/vQxYhrym4MLoll2ZCfUAoHT
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 18 Jan 2014 16:22:21 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 14.01.2014 04:05, Andrey Borzenkov wrote:
> > +/* 32 bit on Mingw-w64 already redefines them if _FILE_OFFSET_BITS=3D6=
4 */
> Do you mean 64-bit ?
>=20

No, I mean exactly 32 bit. 'Mingw w64" is project (toolchain) name; it
can produce both 32 bit and 64 bit programs. 64 bit is already covered
by __MINGW64__, but in 32 bit case we need to differentiate between
native MinGW and Mingw w64 building for 32 bit.

--Sig_/vQxYhrym4MLoll2ZCfUAoHT
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlLao5IACgkQR6LMutpd94yG4ACghCZGwKClkTdSXUm9Lw+iq4+B
C28AoJH01ClVf37/n/33LIM1180riWTA
=gkQS
-----END PGP SIGNATURE-----

--Sig_/vQxYhrym4MLoll2ZCfUAoHT--

