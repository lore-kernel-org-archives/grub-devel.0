Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04BD2C41535
	for <grub-devel@archiver.kernel.org>; Fri, 22 Dec 2023 06:46:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGZIN-00027z-BZ; Fri, 22 Dec 2023 01:46:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGZIK-00027i-13
 for grub-devel@gnu.org; Fri, 22 Dec 2023 01:46:05 -0500
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGZII-0001Kw-Iq
 for grub-devel@gnu.org; Fri, 22 Dec 2023 01:46:03 -0500
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-5534abbc637so1778442a12.0
 for <grub-devel@gnu.org>; Thu, 21 Dec 2023 22:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1703227560; x=1703832360; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=NKrqBbw16y76iRSbgFCAD/E8kqxDqy261I5x+izNeig=;
 b=HWHpaiVB2v9fcgFO5bbozj7sg/wVxZmK9K1zQOyVvXcTq1u47Qd3Bw5DtNYJj7kO9i
 1WKCQEJfuaIpVDXt1XFMAUR8omq+29VU1pNx8VpXKB96xbVqF/WRmacsgN73tLeIEDvz
 L7ayVVWFj0UB6d4cy4IVGN0MIMyA6x+FsMCRVhBCenqvn0vDYJ6+Gol8EQY8lRa1DFpi
 tI8l4oTGeOO7ealJQbsBvIjVcmLstGAnyA7vpUCcUWTKY25bP9ZK51t+TLoBvSTsfNN+
 96Ef6tB5KU4w9fUA/eLSDJbJVLtwKYt01IMf2815K6NB1+612+hrQMpdLpF0mlGlBN8r
 +h/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703227560; x=1703832360;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=NKrqBbw16y76iRSbgFCAD/E8kqxDqy261I5x+izNeig=;
 b=YWHjqHpIJ2KkHgTAlNULKPfQnk8+hYSzsZbuitm//fghNrU5uvyLwxCdjYNrhhBwX4
 ABD42QyZIH/UovrTEhfq8XK+VAs0rlrSwDWwP8pt0xQxzhgCDxMiWHqWCgpabSqWuLg2
 XmwN2Qa7Rj9DlNLwwGqJC1SBJrxflQ3pnlbyhnXzR/RcGMMgHSMy6x3IIi47fH4Yr/Jv
 eIBxG4DgRLJ7rqaIrdoAQoQ/MEiC0fBHia4FJu0xAOF2VRlST2DHTuZNU8jVcvhUgecm
 8QvDM/XueTA13VNLhYOfY3AyYBU0lXkO6B094XRpn2BH3ZkIsPlVAU0lUdf1Bm5wCpOm
 Jk8Q==
X-Gm-Message-State: AOJu0YxPBfCQdJayXP2vhklkGwaijAwywwBi+ytCtvDllOoTRYSZib3E
 wALiegPcCO9vZrSqpLZrSXauNjLtwNIiRw==
X-Google-Smtp-Source: AGHT+IFJbfoeHd/YB6jPO0SwQVCMz4McTbw5JQCNMtQmXOrWORb9RJbaPG6U8P6VinXipMrsFXgK8Q==
X-Received: by 2002:a17:906:5186:b0:a26:a631:f552 with SMTP id
 y6-20020a170906518600b00a26a631f552mr527283ejk.36.1703227560191; 
 Thu, 21 Dec 2023 22:46:00 -0800 (PST)
Received: from dj3ntoo (70.sub-97-147-62.myvzw.com. [97.147.62.70])
 by smtp.gmail.com with ESMTPSA id
 e2-20020a170906374200b00a1d2b0d4500sm1750442ejc.168.2023.12.21.22.45.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Dec 2023 22:45:59 -0800 (PST)
Date: Fri, 22 Dec 2023 00:45:53 -0600
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Oliver Steffen <osteffen@redhat.com>
Cc: Olaf Hering <olaf@aepfle.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 dkiper@net-space.pl, mate.kukri@canonical.com
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
Message-ID: <ZYUwoR5PHYCiKBuy@dj3ntoo>
Mail-Followup-To: Oliver Steffen <osteffen@redhat.com>,
 Olaf Hering <olaf@aepfle.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 dkiper@net-space.pl, mate.kukri@canonical.com
References: <ZYPmj-z84DpRk7OQ@dj3ntoo> <20231221101224.61f9121f.olaf@aepfle.de>
 <CA+bRGFrTfMU9mi6oo4rob5AEsPszY8zta01R=ZqeQRN=t=waNw@mail.gmail.com>
 <20231221115049.62388c0b.olaf@aepfle.de>
 <CA+bRGFqF2M_W0D17DgaDDeVr_c1Utp49=LfiigspopcSXa79sw@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CA+bRGFqF2M_W0D17DgaDDeVr_c1Utp49=LfiigspopcSXa79sw@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-ed1-x530.google.com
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
Content-Type: multipart/mixed; boundary="===============8731487717782435847=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============8731487717782435847==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="VqHotEh7zxLyCNHa"
Content-Disposition: inline


--VqHotEh7zxLyCNHa
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 21, 2023 at 03:07:16 -0800, Oliver Steffen wrote:
> Quoting Olaf Hering (2023-12-21 11:50:49)
> > Thu, 21 Dec 2023 02:42:46 -0800 Oliver Steffen <osteffen@redhat.com>:
> >
> > > Although its name suggests that it is a generated file (.lst ending!),
> > > extra_deps.lst is actually tracked in git and is not generated by the
> > > build system.
> >
> > I think a simple "echo 'content' > extra_deps.lst" in a Makefile would =
do.
> >
> I am fine with getting rid of this file. My intention was to track the
> module dependencies in an obviuos place and not lose it in one of the
> endless Makefiles.
>=20

I wonder if adding machinery which allows you to explicitly declare
module dependencies in Makefile.core.def would be the best move going
forward.

- Oskari

--VqHotEh7zxLyCNHa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZYUwmwAKCRCp8he9GGIf
EVIzAQDiG+THZzcrDq/crxRJH/K7fpIFVPYwiIikA0pMXmD6RwEAkIfFbDK1cDG1
BK9o5XqP0P33Dk/iUxxvqACKbgLluAo=
=ZhrN
-----END PGP SIGNATURE-----

--VqHotEh7zxLyCNHa--


--===============8731487717782435847==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8731487717782435847==--

