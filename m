Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aa4P2-00006b-1l
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 11:41:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51719)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa4Oz-0008VL-AU
	for grub-devel@gnu.org; Sun, 28 Feb 2016 11:41:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa4Ow-0005Hl-5P
	for grub-devel@gnu.org; Sun, 28 Feb 2016 11:41:01 -0500
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:34740)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa4Ov-0005GQ-U0
	for grub-devel@gnu.org; Sun, 28 Feb 2016 11:40:58 -0500
Received: by mail-lb0-x22b.google.com with SMTP id of3so68310706lbc.1
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 08:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to; bh=5Gh3BdYFt9e9XOl6jOcnIOGVyalX//mx44JE3NVrF3g=;
	b=HQua9haViG/luPAz214DBaKaO0+DkyRVzU7ush5rq7UeKtur/TgOZJHn56h1fvIPIZ
	cx0X+k052lFttGmzSVeHqzpfl7jXD9YynUPld99Cf53cITCQM/Kk3EhmLPtGl5LzW3Gg
	dAlex1EAAuzRhsKi+A0h5ThkG7u3GLDCjGJxFijvFcUKV3rBtjg38ilh4uxURE9UJikp
	THAVk2IQAyUnc9kOMSepeYV+B9DCZm0/4MSn4QknfIewa2V2ql3REjgQ+oHZTcWMzA2F
	e1FORcdUXY7QPVWvu8g7p+jpD0QCNhiK4zWLscsx00LNhgkGY1i0TSh/eHbsycBHpEVq
	ZXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=5Gh3BdYFt9e9XOl6jOcnIOGVyalX//mx44JE3NVrF3g=;
	b=NiuGtzi8msS7/LQs3DzB78GgVf3vzO3esqJ+2EyDFsDNZ+ELR3/uBkx7uPOGC6AimF
	ZO41vwtLWXrewxh1GHa4ffRevcP1+/jGE8Du3fzNN0Jn2ErpGbL9oNVV9eqozKoFSfvZ
	5o4FpKJd9HMr17Ckp18m5tNyvmv/rQ2rpNhdS1JMFrU06MfkDBM9C5ebHRIvilyub7lU
	WLZtcJ0Kuj6M7AjAfiUdcI38+SKr8dmA8pt546UxXJhFYzkOmWP3bSHExysVMYEFr51k
	mzoXjKzgofF2QHo8sAIDSjyseLS6CmfQmr9N5XJ5sm+RBbDTKhCfgguy+RjGX+p56Cfg
	Kxgw==
X-Gm-Message-State: AD7BkJLJfLxl9vTw+pmRgcL4tp+i7N+hewoM4yYxX/sSlQkUUAzCoqqZe+cmLP2+wYLKzQ==
X-Received: by 10.112.91.202 with SMTP id cg10mr4020112lbb.142.1456677656892; 
	Sun, 28 Feb 2016 08:40:56 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159]) by smtp.gmail.com with ESMTPSA id
	k65sm3283137lfe.41.2016.02.28.08.40.55 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 28 Feb 2016 08:40:55 -0800 (PST)
Subject: Re: 2.02~beta3 release
To: grub-devel@gnu.org
References: <56D30278.1090204@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56D32316.5040806@gmail.com>
Date: Sun, 28 Feb 2016 19:40:54 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <56D30278.1090204@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="oe0CTbIdfw54sf4x3AUXPq5xUoX3RhUmU"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::22b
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
X-List-Received-Date: Sun, 28 Feb 2016 16:41:02 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--oe0CTbIdfw54sf4x3AUXPq5xUoX3RhUmU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

You forgot to tag GIT. I think we discussed that release tag should be
signed, not sure if this is achievable.

28.02.2016 17:21, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> Hello, all. I've just released 2.02~beta3. The goal of this release is
> to chase bugs so that we can move to 2.02 release. So from now on if yo=
u
> think that your patch should be included in 2.02 rather than in 2.03,
> please add [2.02] to the beginning of your email subject
>=20
> The tarball is available at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>=20
> Signed with following fingerprint:
>  E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
>=20
> It's also available as a signed tag grub-2.02-beta3 in official git
> repository.
>=20
> If you don't have xz support alternatively you may consider files
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>=20
>=20
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--oe0CTbIdfw54sf4x3AUXPq5xUoX3RhUmU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlbTIxYACgkQR6LMutpd94z6hgCdGjw/xucEsomG877T+RATFAJV
PqQAnRAbnxI0FlfBpasD8WhtJQl6JDXF
=Nv1T
-----END PGP SIGNATURE-----

--oe0CTbIdfw54sf4x3AUXPq5xUoX3RhUmU--

