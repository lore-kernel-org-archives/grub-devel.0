Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vljp7-000662-4j
	for mharc-grub-devel@gnu.org; Wed, 27 Nov 2013 13:26:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vljow-000657-Sn
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:26:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vljoo-0002Qo-Ds
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:26:42 -0500
Received: from mail-la0-x229.google.com ([2a00:1450:4010:c03::229]:54254)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vljoo-0002Qa-3y
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:26:34 -0500
Received: by mail-la0-f41.google.com with SMTP id eo20so5575909lab.0
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 10:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=zm5q4MW7uqNts9V9bn95WWb8LMkn23F62EUil7fcZwc=;
	b=AofN5FB7aHn/VzkUXzAnTK3SjjSjv4DJ30z/j2qgQpUvzyfLDI0ThumpjcVVY24+nf
	cpFnkURgqyykMc+oGP1HUy2sSxgIkam0SNBDkANw8yegpyCQeL65y+zttRJ4KzZhtmHb
	fgUwEbSn79/kquacWbLdf1lRuhaWn4I5FJ9gwiDfWhQ8bkLGkMFiO1M7hCmCx5QU8QzE
	XIQNxT72snPEf3TnOfgdFK22w6+EH6XtkDKVwgW3G68lBGVT72E8R6Y8oDgojv3Ejhgu
	ftCjFLMadVJfQk28viqPYa1j//CfvRuA8SeY5Z5ot6s0pGVr/gemXYm6gbTyan3NFzEc
	EekA==
X-Received: by 10.152.116.46 with SMTP id jt14mr2446314lab.31.1385576793017;
	Wed, 27 Nov 2013 10:26:33 -0800 (PST)
Received: from opensuse.site (ppp91-76-170-113.pppoe.mtu-net.ru.
	[91.76.170.113]) by mx.google.com with ESMTPSA id
	dm10sm46600002lbc.14.2013.11.27.10.26.31 for <grub-devel@gnu.org>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Wed, 27 Nov 2013 10:26:32 -0800 (PST)
Date: Wed, 27 Nov 2013 22:26:30 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Loading OS/X 10.7 by grub x86_64-efi fails
Message-ID: <20131127222630.404b1ca2@opensuse.site>
In-Reply-To: <518CE5A2.3060500@gmail.com>
References: <20130509223205.2ce91646@opensuse.site>
	<518CE5A2.3060500@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/xB+.r=B.LsKb.sIpb2ii=KS";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::229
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
X-List-Received-Date: Wed, 27 Nov 2013 18:26:51 -0000

--Sig_/xB+.r=B.LsKb.sIpb2ii=KS
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Fri, 10 May 2013 14:18:42 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 09.05.2013 20:32, Andrey Borzenkov wrote:
>=20
> > I have MacBook (Pro?) 3.1 with OS/X 10.7. I installed as second OS
> > openSUSE 12.3 using EFI CD boot (worked just fine) and x86_64-efi
> > grub2. I had to manually bless grub on EFI partition to actually boot
> > it. os-prober also found installed OS/X and added to boot menu.
> >=20
> > The problem is, both 32 and 64 menu options crash during boot. Is it
> > supposed to work in the first place? If yes, which diagnostic I can
> > collect to debug it further?
>=20
> I suppose that the bootargs structure may have changed. I'll look into
> it, thank you for reporting.
>=20

Any progress on it? This has been reported by multiple users. If this
does not have chance to be fixed in reasonable timeframe, I'll rather
look at directly chainloading of /System/Library/CoreServices/boot.efi
instead of using xnu.

--Sig_/xB+.r=B.LsKb.sIpb2ii=KS
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlKWOVYACgkQR6LMutpd94wp1QCg0v4T1phPGwh539cwD6zGLO7S
QfcAoKwiOCXyTdfAYnYkGA9mhFh477R8
=0pvM
-----END PGP SIGNATURE-----

--Sig_/xB+.r=B.LsKb.sIpb2ii=KS--

