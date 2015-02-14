Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YMW0e-0007qE-Mo
	for mharc-grub-devel@gnu.org; Sat, 14 Feb 2015 01:15:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49245)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YMW0c-0007ps-SL
	for grub-devel@gnu.org; Sat, 14 Feb 2015 01:15:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YMW0Y-0003yj-Or
	for grub-devel@gnu.org; Sat, 14 Feb 2015 01:15:18 -0500
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:47124)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YMW0Y-0003ye-Gp
	for grub-devel@gnu.org; Sat, 14 Feb 2015 01:15:14 -0500
Received: by mail-lb0-f180.google.com with SMTP id z12so19133955lbi.11
	for <grub-devel@gnu.org>; Fri, 13 Feb 2015 22:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=a9my+1PqLnECS49hiD3Al0us5jBKMqE35DhmC9PH0lo=;
	b=Z0DNfkFjWI5lp1dTTGQL//0uQ5V/x6UI05wmi27jn5w6KHPz4hW5PaIQEmZNS7mXXo
	5Y99q8DM1tFd7MfOfrp3heI7I1aUIOQrInk6aWcjJCfgggajv2M9VomFzPM7Q+sLY+XJ
	Yz5lvFas42r2zN9mD8bozkbk64vIFfNmhtQlaBbzGo2I7bx1RlThpg1azKXdIaxobZHF
	PuD3kdm04luuPl/vgdjhOwmebSfO0DlGLU5qyK8AxLRQboo5EnBkzvIfdZOYVCACdVQf
	buHuBa8sabhHj4SnYmC/tLbkaalUDOGmiHN/7po+lbSw+XMDs5v6Bj5dKhDemPYIvqoe
	WxVA==
X-Received: by 10.152.44.137 with SMTP id e9mr11598908lam.100.1423894513623;
	Fri, 13 Feb 2015 22:15:13 -0800 (PST)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	kz6sm1742379lbc.19.2015.02.13.22.15.11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 13 Feb 2015 22:15:12 -0800 (PST)
Date: Sat, 14 Feb 2015 09:15:09 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Lunar <lunar@torproject.org>
Subject: Re: [bug #44238] Add support for menu.c32 and vesamenu.c32 in
	lib/syslinux_parse
Message-ID: <20150214091509.7a8cc5d0@opensuse.site>
In-Reply-To: <20150213210904.GH688@loar>
References: <20150213-163409.sv98365.64186@savannah.gnu.org>
	<20150213-190108.sv89796.21318@savannah.gnu.org>
	<20150213202023.GF688@loar> <20150213234024.48b03da1@opensuse.site>
	<20150213210904.GH688@loar>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/MKm+rQCuUQ1L0E9efLs_Lw9";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	The Gluglug <info@gluglug.org.uk>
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
X-List-Received-Date: Sat, 14 Feb 2015 06:15:19 -0000

--Sig_/MKm+rQCuUQ1L0E9efLs_Lw9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Fri, 13 Feb 2015 22:09:04 +0100
Lunar <lunar@torproject.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Andrei Borzenkov:
> > [=E2=80=A6 review and comments =E2=80=A6]
>=20
> Ok, here's another try.
>=20

It looks OK but as someone reported that your patches seem to cause
problems elsewhere let's wait for confirmation.

@gluglug - could you test both update versions? Thank you.

--Sig_/MKm+rQCuUQ1L0E9efLs_Lw9
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlTe5+0ACgkQR6LMutpd94yFsgCgxmx8wCQo03nbb+iBSqNrQTla
LBsAoIXB3oDnIgO473undTDg0F8oF0AG
=mPTN
-----END PGP SIGNATURE-----

--Sig_/MKm+rQCuUQ1L0E9efLs_Lw9--

