Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7B58C35274
	for <grub-devel@archiver.kernel.org>; Thu, 21 Dec 2023 07:30:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGDVZ-0008PE-Ch; Thu, 21 Dec 2023 02:30:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGDVX-0008JL-3g
 for grub-devel@gnu.org; Thu, 21 Dec 2023 02:30:15 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGDVU-0006tr-3E
 for grub-devel@gnu.org; Thu, 21 Dec 2023 02:30:13 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-40d31116dbeso5528085e9.3
 for <grub-devel@gnu.org>; Wed, 20 Dec 2023 23:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1703143810; x=1703748610; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=LsnRnuG6MNQqK1/WvU+2XgYpVSgW7gpUXYdQuBFBM2c=;
 b=EPItOBFTFkO9nD4vqmSf5DhrVnqE9bGaH6w5VMoMioN3omSYJfM7cDWIl3sufIdL7k
 xPzBFA7XZn6IcVxgSdMu7NAbC7eqvUB0m/2yqLQTn5vJXo7QXv0sZuFk3WqKcAyya4/u
 p//UcTTI6ipw0gZ7QTeklAFh0hoHyewniDuoi6z9WuY7dmnQK9E72uH4iJi/fP0+m0QG
 FOwTmQz+S7FJ5qk1fkR3xs4TfNsqFKW7RHb2cIUyLgGbrTrS53ciCFDQOFXzYQT6JVeq
 ZXtdU0P4a1iZfsbtoJPwEB9ffujGqaTyhlqDxvSBCpNA4aEk7CD0qSUXCog7/fjlGV/A
 e02g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703143810; x=1703748610;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=LsnRnuG6MNQqK1/WvU+2XgYpVSgW7gpUXYdQuBFBM2c=;
 b=Q5EmBi6r6z+Bf2pGkV04pwh9Kw9iZjrslIRFkC0Xp/5WsQRF39ESTzO8NoAtXKlOai
 XunRlnhMmhEQ3IxlHd1VG3K+Ld5VNU065xiDDFaD/YRKuTGgePU1veYrSolEanAj7jHo
 o+9VNeU9ZnbOuOvnvB0O0WQ15UcxdxjTdCAahagGf3F0ub1Px+SZo0VtLszL2vee2Vrb
 a8AHJcoiVmspgo2KCMIIfQ792/0wV6b23yQLgiGtf0i4l9ri+uhQHc8K1I8q+sAtibru
 uIvHkKs+V5ocDvY0V+Sk42mzyfeyFS68PybQvTc2xHJvzjZiYXjQel7eWNNcHWYuWaR6
 d2KA==
X-Gm-Message-State: AOJu0Yxn7So3z+uQ41/aXNiz24GLK4isNklD6Nxho/YSgGviFnWUgPBS
 URbCSnhYCBSy+eeWWST6EOM=
X-Google-Smtp-Source: AGHT+IGrFXsyJzbqgJSwwXUfmNyREjXzh+pa3AylhhpQcTKnjpHgyiOKx4AnARium77v5+AmvoikqQ==
X-Received: by 2002:a05:600c:198c:b0:40d:13ee:3c57 with SMTP id
 t12-20020a05600c198c00b0040d13ee3c57mr423630wmq.69.1703143810254; 
 Wed, 20 Dec 2023 23:30:10 -0800 (PST)
Received: from dj3ntoo (70.sub-97-147-62.myvzw.com. [97.147.62.70])
 by smtp.gmail.com with ESMTPSA id
 m20-20020a05600c3b1400b0040b4c59f133sm2208195wms.1.2023.12.20.23.30.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Dec 2023 23:30:09 -0800 (PST)
Date: Thu, 21 Dec 2023 01:30:03 -0600
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: GRUB 2.12 released
Message-ID: <ZYPpezkAFb3us9D2@dj3ntoo>
Mail-Followup-To: Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org, alexander.burmashev@oracle.com,
 phcoder@gmail.com
References: <ZYMgIWh22neEPu2y@tomti.i.net-space.pl>
MIME-Version: 1.0
In-Reply-To: <ZYMgIWh22neEPu2y@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1770097970248832358=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============1770097970248832358==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="HPclDxJPpjBNpXyh"
Content-Disposition: inline


--HPclDxJPpjBNpXyh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 20, 2023 at 18:10:57 +0100, Daniel Kiper wrote:
> Hi all,
>=20
> GRUB maintainers are proud to announce GRUB 2.12 that has been just relea=
sed.
> You can find list of new features and major fixes since release 2.06 in t=
he
> NEWS file.
>=20
> We would like to thank all the people who have contributed to the project.
>=20

First of all, congrats on releasing. It's been a long time in the
making. But...

> The tarball is available at https://ftp.gnu.org/gnu/grub/grub-2.12.tar.xz
> and its signature at https://ftp.gnu.org/gnu/grub/grub-2.12.tar.xz.sig
>=20

The release tarball fails to build because the grub-core/extra_deps.lst
file is not included in it. I just sent a patch which fixes it (at least
on my end).

Hopefully it works for others too and a new release can be made.

- Oskari

--HPclDxJPpjBNpXyh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZYPpdgAKCRCp8he9GGIf
ETNcAP0fb6zDzRzaepsHv2kIwH8TBGZhnQ4L/SwT6ffV8n3TVQEA9dIOIrgeqCMm
7BwS6NBwwNJdEyqLdDhjiUYsIj6bfwQ=
=LhfX
-----END PGP SIGNATURE-----

--HPclDxJPpjBNpXyh--


--===============1770097970248832358==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1770097970248832358==--

