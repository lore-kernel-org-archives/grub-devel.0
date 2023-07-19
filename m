Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qM9Ty-00073F-Q4
	for mharc-grub-devel@gnu.org; Wed, 19 Jul 2023 11:52:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qM9Tx-00071p-4p
 for grub-devel@gnu.org; Wed, 19 Jul 2023 11:52:53 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qM9Tu-0006Pc-Ah
 for grub-devel@gnu.org; Wed, 19 Jul 2023 11:52:52 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 474F73F15D
 for <grub-devel@gnu.org>; Wed, 19 Jul 2023 15:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1689781964;
 bh=4+3tICg1XufEa5l+9wXuxQBOycZx/6a/nDVRM0xEIdg=;
 h=Date:From:To:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=UYGvy4P6cn1a21AQw2+zR369XJyU0hWH8qNOEf+VyAnos1EIbRw2k1WaZ+9gWMEE1
 v7SuJHgE5XFCee3pdfkdxqC3OFlbKlg5yFvp/hWvm40jdAYCP/lGXCnRfiolK5L+5n
 AlKqbZb+QoF86L66Xg5OZxgc5vh0CTqUvtpN1l1iUmTf9ypqz/TnP7eIp1sbGsLm0i
 FBdPPnDs2J0QIlh7M5spumXB6bYNSD5CicCb5ZuJRGM4HAlwile1KDIHBMgy1RRDty
 J9pS6CVoDNfGGXHd33gErVtF/06Y3zlX+F2xdGqdVSXij61poYtuQISS/C0xv79UIr
 BjPtvbqCzsS9Q==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-3fb416d7731so39985415e9.2
 for <grub-devel@gnu.org>; Wed, 19 Jul 2023 08:52:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689781963; x=1690386763;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=4+3tICg1XufEa5l+9wXuxQBOycZx/6a/nDVRM0xEIdg=;
 b=hQeJqRRTscZsgMD5R0/CBhXnaF4nEFwUNt7PtEZrkH6cWFN8vb9t/7EurR4NlMspBY
 cJHqIB9pbSVuc6TClJTaHgEyn27MU0GOPxi+qizwxlNeTvhgKs6437KtbDH7h/Zs8bvq
 ZSmwy9KsUNDSZ27lgMKQ8RWhzDjRgqWgopdKPy6IvHddWQS10Avm1q2e34Ln/cAYn0jt
 knjw9axGwaiAd9jE90je1eJMRB8yWluoFUcQFhKmxc38jbv70Rnm4RW++SaDSD5+NjXU
 fKrJY74JTrDNKPQGSy5HGslgGS2CANUXeeIGUDSn3UW85Emj1ToVsGW82lmHgtMFmF53
 us7g==
X-Gm-Message-State: ABy/qLYvE7Zg4fKKWzSIlK+4RT7td0eNc79b8mxLbk7nYhze3xbvmQUH
 hHC+5m3gLvivYhW3LNMAVMdur87wKHsX134YLPZW935qmMpH5ChtLaxg67yW/HRHcrIkWz32sWQ
 O/qMs8+1gAJ1zLq1u3yPRGVyFxRDYWnXxquw+
X-Received: by 2002:a7b:c387:0:b0:3fb:c217:722e with SMTP id
 s7-20020a7bc387000000b003fbc217722emr2234987wmj.33.1689781963667; 
 Wed, 19 Jul 2023 08:52:43 -0700 (PDT)
X-Google-Smtp-Source: APBJJlHecAHRkRmAN/Cfgv8QevBdz/RsXqQPptk9qL/Z0LHaFx718XvJB5e83eIOMKK4ZEmizk2gOw==
X-Received: by 2002:a7b:c387:0:b0:3fb:c217:722e with SMTP id
 s7-20020a7bc387000000b003fbc217722emr2234978wmj.33.1689781963287; 
 Wed, 19 Jul 2023 08:52:43 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::34d9])
 by smtp.gmail.com with ESMTPSA id
 n10-20020a5d51ca000000b00314398e4dd4sm5635257wrv.54.2023.07.19.08.52.42
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jul 2023 08:52:42 -0700 (PDT)
Date: Wed, 19 Jul 2023 17:52:41 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.12~rc1 released
Message-ID: <20230719155241.ibonp6m5fjabnycp@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ovtwic4ylvf5kbok"
Content-Disposition: inline
In-Reply-To: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Jul 2023 15:52:53 -0000


--ovtwic4ylvf5kbok
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Jul 10, 2023 at 06:35:50PM +0200, Daniel Kiper wrote:
> Hi all,
>=20
> The GRUB maintainers are proud to announce the GRUB 2.12~rc1 that has bee=
n just released.
>=20
> We would like to thank all the people who have contributed to the project.
>=20
> The tarball is available at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.=
tar.xz
> and its signature at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.xz.=
sig
>=20
> Release is signed with the following fingerprint:
>   BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
>=20
> It's also available as a signed grub-2.12-rc1 tag in official git reposit=
ory.
>=20
> If you do not have xz support alternatively you may consider file
> https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.gz and its signature at
> https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.gz.sig
>=20
> If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi
> flavors) it is available under https://alpha.gnu.org/gnu/grub/grub-2.12~r=
c1-for-windows.zip
> and its signature at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1-for-win=
dows.zip.sig
>=20
> Translators can use http://alpha.gnu.org/pub/gnu/grub/grub-2.12~rc1.pot f=
or translation.
> The pot signature is available at http://alpha.gnu.org/pub/gnu/grub/grub-=
2.12~rc1.pot.sig
>=20
> Please test this release candidate. If we do not spot major issues we are=
 going
> to release 2.12 in a month or so.
>=20
> In the meantime we will be looking mostly at the patches fixing tests and
> documentation posted on grub-devel up until now. If time allows we will a=
lso be
> looking at the patches which introduces new interesting features which sh=
ould be
> merged after 2.12 official release.


Summary of my experience so far:

- The test changes to error out instead of skipping when not root or
  tools unavailable break distro builds (who wants to build as root?),
  see the other thread.

  I'll probably end up reverting that in the Debian+Ubuntu tree.

- All the tests/iso9660_*.iso.gz files are missing from the tarball,
  hence it is not possible to pass the test suite either way.

- The secure boot fallback on x86 does not work when mokutil
  --disable-validation is used, see my patch.

Apart from that, I was able to rebase the Debian patch set on top of
2.12~rc1, build packages and verify correctness on amd64 qemu.

I patched on our custom peimage relocator/start_image/load_image
implementation to get working secure boot with PE entry points in
the loader (without having to wait for shim support or continuing
with the rhboot patches), currently waiting for review on that
and some minor tweaks needed and then will push to Debian experimental.

--=20
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

--ovtwic4ylvf5kbok
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEET7WIqEwt3nmnTHeHb6RY3R2wP3EFAmS4BscACgkQb6RY3R2w
P3H2kg//SBSnqX3X4lHUUzDqbn6svP9/UUFKB7PyH8vM64Qx1MK3uMzPf4cJLpfd
OaAxoZAmiU8mmcBGu/zyvX+v4GUwf3a2cwRQTs/gVIvMv75KmY6pfHkHlwVoRZ3n
5itiyHyUV6DHFcz61cs5s9PD6pUQpFDZV3hxVXPqyhoezf9k44dvffcCNxfjDVax
jnQFPIRXx8yI34hpEj915WzOqE9/3eR6SHfi9ejUg6aD+8nubQ42nIrZMSP+2QLc
STgfBj3BhAaOAgHDniUB1CeJk6siFcCtlZPJaQEUtqv9k7MGhfxt76MgSHJNx4kf
Ib4CisPpcDBQqB4h9/Thvpnzd5yBR5duFXmoti+YHvHM4uMi0rYHYBaKB74z6Ubb
wQBt/Qhm8MXsoLCsq7uJbkN0vIaiJQc0u+4wLellWKtOy0z2ECuEfpNhKi30ivW2
zqAClOz79+anMkk+5nVH6lx5DXDq5F5rrRToxOdRVE0Q7livdI9Xnz5GBGoOIhv4
nJKapk+1Rc4uCMQBrD/wuqwU5KYJ7cCg/DjLTbLtx3AzRwDWGTJ2pp2p4T+FKOB3
z3uvgk/PDQa9UvxjXXW9lMSZQt0DfnzDUKBPvTULdVg8RJ9G2/tqhjEULQOkVQ/o
IjpmB5hFh7RL3F9DNhWsgIznmr4rckEBlj4wBlzCUeRZ2IyJXfU=
=0nSQ
-----END PGP SIGNATURE-----

--ovtwic4ylvf5kbok--

