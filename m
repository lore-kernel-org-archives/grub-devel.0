Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YulKy-000274-L6
	for mharc-grub-devel@gnu.org; Tue, 19 May 2015 13:29:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51413)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YulKv-00026S-PB
	for grub-devel@gnu.org; Tue, 19 May 2015 13:29:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YulKs-00007b-H0
	for grub-devel@gnu.org; Tue, 19 May 2015 13:29:49 -0400
Received: from mail-la0-x22c.google.com ([2a00:1450:4010:c03::22c]:35144)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YulKs-00006v-91
	for grub-devel@gnu.org; Tue, 19 May 2015 13:29:46 -0400
Received: by labbd9 with SMTP id bd9so35888951lab.2
	for <grub-devel@gnu.org>; Tue, 19 May 2015 10:29:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=nq318kYSyA9fcxA8pHZiYke4AFO8Mc6Mk/8lG1J3NVM=;
	b=is0KTraDZHs/es2u9z72rFDvBbdek1TJTSX0i6itKOSybku72WbdxGSY9NVqPOZeJa
	nE+lBW7lRGZ+oDzrxYoMrPr3G0pRtCY66iJORw4MmAVZhe3r4Lj3uqVapthws8djVBBc
	3XIuLwY84BEDldFw6hZIlcki8YQNErT68ECga/Iy1jqQN2D0D3SPdWM6SJEHuch1xcXN
	iSZQqFqs31dtFoZlTyc3QzWbTfq6H1jJqCv1gbeEYIswzIiLsLDPSE0CEuMEzOdWu08y
	wbBmfhS/XrZUhXk+rwU3viIx7PtTWDuSThiwrBiq++8qx32TAOq+jTYhyJL4R7YGS5Vy
	N5eQ==
X-Received: by 10.152.8.6 with SMTP id n6mr22825871laa.116.1432056585375;
	Tue, 19 May 2015 10:29:45 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	ew6sm3861569lbc.40.2015.05.19.10.29.43
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 19 May 2015 10:29:44 -0700 (PDT)
Date: Tue, 19 May 2015 20:29:42 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Paul Menzel <paulepanter@users.sourceforge.net>
Subject: Re: [PATCH v2] cb_timestamps.c: Add new time stamp descriptions
Message-ID: <20150519202942.520082a7@opensuse.site>
In-Reply-To: <1431720714.12985.18.camel@users.sourceforge.net>
References: <1431704627.3849.168.camel@users.sourceforge.net>
	<1431720714.12985.18.camel@users.sourceforge.net>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/YLmdV=5h9++iNfkQu1rIIiG";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22c
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Tue, 19 May 2015 17:29:50 -0000

--Sig_/YLmdV=5h9++iNfkQu1rIIiG
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Fri, 15 May 2015 22:11:54 +0200
Paul Menzel <paulepanter@users.sourceforge.net> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:

> Date: Fri, 15 May 2015 17:35:00 +0200
>=20
> Add the descriptions of the =E2=80=9Ccore=E2=80=9D, that means no vendorc=
ode or payload,
> coreboot time stamps added up to coreboot commit a7d92441 (timestamps:
> You can never have enough of them!) [1].
>=20
> Running `coreboot_boottime` in the GRUB command line interface now shows
> descriptions for all time stamps again on the ASRock E350M1.
>=20
> [1] http://review.coreboot.org/9608
> ---
> v1 =E2=86=92 v2: Correct command `coreboot_boottime`
>=20
>  grub-core/commands/i386/coreboot/cb_timestamps.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/grub-core/commands/i386/coreboot/cb_timestamps.c b/grub-core=
/commands/i386/coreboot/cb_timestamps.c
> index 07fbb02..e72f38d 100644
> --- a/grub-core/commands/i386/coreboot/cb_timestamps.c
> +++ b/grub-core/commands/i386/coreboot/cb_timestamps.c
> @@ -39,9 +39,17 @@ static const char *descs[] =3D {
>    [2] =3D "before RAM init",
>    [3] =3D "after RAM init",
>    [4] =3D "end of romstage",
> +  [5] =3D "start of verified boot",
> +  [6] =3D "end of verified boot",
>    [8] =3D "start of RAM copy",
>    [9] =3D "end of RAM copy",
>    [10] =3D "start of ramstage",
> +  [11] =3D "start of bootblock",
> +  [12] =3D "end of bootblock",
> +  [13] =3D "starting to load romstage",
> +  [14] =3D "finished loading romstage",
> +  [15] =3D "starting LZMA decompress (ignore for x86)",
> +  [16] =3D "finished LZMA decompress (ignore for x86)",
>    [30] =3D "device enumerate",
>    [40] =3D "device configure",
>    [50] =3D "device enable",

applied.

--Sig_/YLmdV=5h9++iNfkQu1rIIiG
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlVbcwcACgkQR6LMutpd94zB7ACfRoyAOgSdsGAq60//VwOmDdJb
1M4AoLwPEF96tvJahqAfHi+1RaiSGqUX
=kDJX
-----END PGP SIGNATURE-----

--Sig_/YLmdV=5h9++iNfkQu1rIIiG--

