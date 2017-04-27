Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d3oBs-0002O5-T9
	for mharc-grub-devel@gnu.org; Thu, 27 Apr 2017 14:30:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53222)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1d3oBq-0002Nv-AN
	for grub-devel@gnu.org; Thu, 27 Apr 2017 14:30:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1d3oBn-0003Ls-86
	for grub-devel@gnu.org; Thu, 27 Apr 2017 14:30:54 -0400
Received: from mail-lf0-x235.google.com ([2a00:1450:4010:c07::235]:36020)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1d3oBn-0003LN-0B
	for grub-devel@gnu.org; Thu, 27 Apr 2017 14:30:51 -0400
Received: by mail-lf0-x235.google.com with SMTP id c80so22254601lfh.3
	for <grub-devel@gnu.org>; Thu, 27 Apr 2017 11:30:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to; bh=Rw7qz6DYODwL6cBkQE5RbcLtqxLK4kDvWRWBb2sMRoc=;
	b=bG4V9AUKTk+OVoJwUCI63HZcQaH5GKqaJ3lLBc7AzFvo0l5ahTrJYuYaDAvoVS/OJS
	0T+k21kioT5k5KpWuqk90XFs7gHYv35oAyPviEMcRZ3KMltr/SK8giyQsLDZmBtZcToV
	xeWMKVvAoAwflhJqpSKDj5KLSfNc+rFs+n7Y6tY5gayWO/1CFCU96iISwls4UwjVo3j6
	rzU0loXEVt/Kh2y7JfK6bZxRYOUpNsvhg4AhbEPTVfbleUW4FBsoVHWulQb3K7SMf/S4
	f/eWgwKx2Am++YkuO4q1Fgp9YRr2/8YIQbmV5S8VaXq5CCFjpduIJeqfh+HGlDRXwTOt
	SAyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=Rw7qz6DYODwL6cBkQE5RbcLtqxLK4kDvWRWBb2sMRoc=;
	b=DZlMUAIjodyR//X6oj3uVB6K/BcUEKYH+KPpqItZLQln3v1fJreYRdTDRSGaga/TK4
	HZgmQGM1z8Fu6YAANtHZds4HMAdmBnI/j0C2FfZAeQpHz0x8/+5z8VTydg0e+96OYigL
	fSW1JVp4X4zkmgFoGP5fpBI8wyWEUITxIDw+17zgwA9QUoGRRzQ0Vq7HrmlGnmK52y9/
	3e62hUlDW59PaPjI2A4t8rfcWbwOR8gZiwAdnAGJIEZwxH6wD80mCFoJIovwMBTaPQ8i
	7sX7nk7itqUFoVoD8ZH4BgUlz7GtNFOSY4VkxfVbdp2nQ36GaLQfei6G4arhGDGeyIgV
	nxEg==
X-Gm-Message-State: AN3rC/6glBBoi8CtD25GogzJC/Y3KoRBeSge19HdC/KvING05EF9FRlB
	L+H1xSVnPgZL1Fw4
X-Received: by 10.46.88.6 with SMTP id m6mr2682121ljb.91.1493317849247;
	Thu, 27 Apr 2017 11:30:49 -0700 (PDT)
Received: from [192.168.1.2] (ppp109-252-90-100.pppoe.spdop.ru.
	[109.252.90.100])
	by smtp.gmail.com with ESMTPSA id q24sm617325lfg.49.2017.04.27.11.30.48
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 27 Apr 2017 11:30:48 -0700 (PDT)
Subject: Re: GRUB 2.02 release
To: grub-devel@gnu.org
References: <CAEaD8JM_qQ4OtdU1NSVH=ePOF5SOFxsxFkaTaWJKByigDWJCFg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <8908d18f-92cd-b3d4-80ea-baa0d3a77b55@gmail.com>
Date: Thu, 27 Apr 2017 21:30:43 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JM_qQ4OtdU1NSVH=ePOF5SOFxsxFkaTaWJKByigDWJCFg@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="TNXHPPDuxmQJhNJrivTVSReB00lH2GMxX"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 27 Apr 2017 18:30:55 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--TNXHPPDuxmQJhNJrivTVSReB00lH2GMxX
Content-Type: multipart/mixed; boundary="DRBkN3PfB3mS7akiVTDXMww1dFxjjOcQX"
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Message-ID: <8908d18f-92cd-b3d4-80ea-baa0d3a77b55@gmail.com>
Subject: Re: GRUB 2.02 release
References: <CAEaD8JM_qQ4OtdU1NSVH=ePOF5SOFxsxFkaTaWJKByigDWJCFg@mail.gmail.com>
In-Reply-To: <CAEaD8JM_qQ4OtdU1NSVH=ePOF5SOFxsxFkaTaWJKByigDWJCFg@mail.gmail.com>

--DRBkN3PfB3mS7akiVTDXMww1dFxjjOcQX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

26.04.2017 14:27, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
> Hello everyone. GRUB maintainers team is proud to announce GRUB 2.02 th=
at
> we have just released. This release contains fixes for bugs uncovered i=
n
> 2.02~rc2 and updated translations.
>=20
> Full list of new features since release 2.00 is available in NEWS file.=

> This includes improvements to GUI system originally introduced several
> versions ago. You just need to enable gfxmenu. We also introduced new
> platforms like arm, arm64, Xen and improved coreboot support.
>=20
> We would like to thank all the people who have contributed to the proje=
ct.
>=20
> The tarball is available at http://ftp.gnu.org/gnu/grub/grub-2.02.tar.x=
z
> and signature at http://ftp.gnu.org/gnu/grub/grub-2.02.tar.xz.sig
>=20
> Release is signed with the following fingerprint:
>  E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
>=20
> It's also available as a signed tag grub-2.02 in official git repositor=
y.
>=20
> If you don't have xz support alternatively you may consider files
> http://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz and signature at
> http://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz.sig
>=20
> If you want a binary version for windows (i386-pc, i386-efi and x86_64-=
efi
> flavours) it=E2=80=99s available under
> http://ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip
> and signature at
> http://ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip.sig
>=20
>=20

I updated documentation on https://www.gnu.org/software/grub/manual/


--DRBkN3PfB3mS7akiVTDXMww1dFxjjOcQX--

--TNXHPPDuxmQJhNJrivTVSReB00lH2GMxX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlkCONcACgkQR6LMutpd94wXygCgkaCay9WKLAWM68XhvSNEsLQj
YwMAnj8Y+8ZV2JDroHn2oGZcF++ck0VC
=TXWJ
-----END PGP SIGNATURE-----

--TNXHPPDuxmQJhNJrivTVSReB00lH2GMxX--

