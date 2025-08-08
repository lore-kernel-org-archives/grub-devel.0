Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 670BCC87FD3
	for <grub-devel@archiver.kernel.org>; Fri,  8 Aug 2025 03:33:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ukDrC-0005qp-CB; Thu, 07 Aug 2025 23:33:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1ukDrA-0005li-Ds
 for grub-devel@gnu.org; Thu, 07 Aug 2025 23:33:24 -0400
Received: from mail-io1-xd31.google.com ([2607:f8b0:4864:20::d31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1ukDr8-0002oI-1H
 for grub-devel@gnu.org; Thu, 07 Aug 2025 23:33:23 -0400
Received: by mail-io1-xd31.google.com with SMTP id
 ca18e2360f4ac-875c1f8793aso5723639f.2
 for <grub-devel@gnu.org>; Thu, 07 Aug 2025 20:33:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754624000; x=1755228800; darn=gnu.org;
 h=mime-version:references:in-reply-to:message-id:subject:to:from:date
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wuqdC+wZSlfbOIzaKM+JGjSTsgrg7y1Xmtc+a4LsI24=;
 b=elPO+s+Pfa+JFbIYVquPO3koqT+GOmKfjLcCx6iH6khkNYLncCZ4rcdiuCladU9+4P
 1rxcTHPw8WfYdXQrHdVGkpp00QSLeVLd+gJOwZcYi/Z1dwuHLM73vgAiKOCnTTihq1bJ
 iMVHh3ndDa1LEUH9qPI/MReulyDzl304bXR/CyqrIfbsTfNSUEOJg89MFunmT8MK2Grc
 o2eMn2LmZ+GJuC6JULLTDlzsDxGBUFSoBbUwWAP9S1NgIGosDFiCfw7615oBCn8T6pb4
 3dTXFRRsW1LQkLMne5hmCVA+KTVCTqR151lw22lHzj28+CqhZJ1jzBG0Eu7r1mM9jifA
 DknQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754624000; x=1755228800;
 h=mime-version:references:in-reply-to:message-id:subject:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wuqdC+wZSlfbOIzaKM+JGjSTsgrg7y1Xmtc+a4LsI24=;
 b=LZB/QTJvZp0Ut1LhA7QKaysy7AhznRdDLr5KNFuybWpnTTwYgMSjhm7NJ98sZf/LF5
 BP3gquD5NDyXt8pR0r6Wc+hphWHJzDLXp/Rp/6n365/xUtOpcfqUD1YD7ABsCEVJYvZ6
 bUKA/l20yvWi6lXuBMPz/HiueLNEZpvgIXGP9hbyKRZHLbd83EjMf4LzTngWfGBjjdGh
 /+e89fFXA+zaShOUhEveCGNwReOzhGpArDkn67qNz0f82uTnltyhCBQO8i1fp9BxHFAl
 RgD2sLlGwwmXmrsu6u+XEBVWACkRhzq57x45bLirapEvhmw/UjCgcVcIBDMLKIY2kuXl
 4mVg==
X-Gm-Message-State: AOJu0YxkDZ/SN+kCdA5wrVAQ31DHV161DAbfUUnuXfr+ne5KLhd7ZBiV
 aO9Q8JDZ+b81dUPgBJHJcW3vMlzAdS4kX2LER8up95bbLki9wKNKQn6elkU1Bg==
X-Gm-Gg: ASbGncttqoLemYfPOnxhY1CbppHQeT24HupP8pXJy0CpKZ6qvs1ZEfVmJDgv2o6daLY
 TLrK1YYU7a3i5U/RqKwvUYMyZ/r0vhmBQmdPMt/dldO8zNixH0Oo4hWrl9Ro3+iBeiI9CUo+2EZ
 iBYpe4+EQtcmkYdgk1+e3KNGDi5rFSwZSJuSH6BBwzVYo2L3hat3skXXIBruGbG/trL88LD+z0e
 0Og3xa8Kfw04nECETTjxNqa/malZxQyKcDY4YtF61MfEHMTrGMhxMZLkZ6zmid5UixjrTYBE8kN
 0WGKCwAaSlhWTVvcaJW3VCl1asTdAjUHoRohOVIBK3x61dYsh8uuFvmO3fO5kC0LKxeYAT8kj00
 bCE2rBSTDaE255WcIa1ZpingUHNQT3WxNSrhKR14=
X-Google-Smtp-Source: AGHT+IGx2bYcdOer58Y4Fx1XNGXtROMnGzgqbpHQBJQ9YhkL60Qv6zZ3FYmYhwbapvnXbuovn/bsCw==
X-Received: by 2002:a05:6e02:190d:b0:3e4:8c0:5a49 with SMTP id
 e9e14a558f8ab-3e533174002mr9089295ab.6.1754623999797; 
 Thu, 07 Aug 2025 20:33:19 -0700 (PDT)
Received: from kf-m2g5 ([2607:fb91:1183:972:b5b0:f8fc:81d2:9bb])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-50ae9bdc54asm216371173.52.2025.08.07.20.33.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 07 Aug 2025 20:33:19 -0700 (PDT)
Date: Thu, 7 Aug 2025 22:33:12 -0500
From: Aaron Rainbolt <arraybolt3@gmail.com>
To: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Subject: Re: [PATCH v4 2/2] kern/xen: Add Xen command line parsing
Message-ID: <20250807223312.100a8ab4@kf-m2g5>
In-Reply-To: <20250804235009.30e39bd9@kf-m2g5>
References: <20250804234816.3d14f53f@kf-m2g5> <20250804234911.3cc3997c@kf-m2g5>
 <20250804235009.30e39bd9@kf-m2g5>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d31;
 envelope-from=arraybolt3@gmail.com; helo=mail-io1-xd31.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============4779397860251741188=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4779397860251741188==
Content-Type: multipart/signed; boundary="Sig_/nNdR5oRnuudB/zN3nJu_MvE";
 protocol="application/pgp-signature"; micalg=pgp-sha512

--Sig_/nNdR5oRnuudB/zN3nJu_MvE
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Mon, 4 Aug 2025 23:50:09 -0500
Aaron Rainbolt <arraybolt3@gmail.com> wrote:

> Xen traditionally allows customizing guest behavior by passing
> arguments to the VM kernel via the kernel command line. This is no
> longer possible when using GRUB with Xen, as the kernel command line
> is decided by the GRUB configuration file within the guest, not data
> passed to the guest by Xen.
>=20
> To work around this limitation, enable GRUB to parse a command line
> passed to it by Xen, and expose data from the command line to the GRUB
> configuration as environment variables. These variables can be used in
> the GRUB configuration for any desired purpose, such as extending the
> kernel command line passed to the guest. The command line format is
> inspired by the Linux kernel's command line format.
>=20
> To reduce the risk of misuse, abuse, or accidents in production, the
> command line will only be parsed if it consists entirely of 7-bit
> ASCII characters, only alphabetical characters and underscores are
> permitted in variable names, and all variable names must start with
> the string "xen_grub_env_". This also allows room for expanding the
> command line arguments accepted by GRUB in the future, should other
> arguments end up becoming desirable in the future.

Darn. I sent this patch as a reply to the previous patch in the stack,
not as a reply to the cover letter. That's probably not the right way
to do things.

I should just set up git-send-email and stop trying to make Claws Mail
barely work for this kind of thing... Will resend the patch soon-ish,
this time formatted right (unless that would just cause needless noise).

--Sig_/nNdR5oRnuudB/zN3nJu_MvE
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEudh48PFXwyPDa0wGpwkWDXPHkQkFAmiVb/gACgkQpwkWDXPH
kQlsZg//UyTi6GewosMb9Q1V+INPSVwkzf47vrMgEwysTXq1JOLOqjYwe1352Y5D
IYhNxdDpt7vt7k4iRbKIu4iuMrgOmSn8jqzXa88n/tATCU3dz4bXNGr5O/yxl6BA
V5//5ek54GrEBihvd/FFVVPcs6XNw64mStWYR/ZUDmh4ZRlKFpZl+pqoixOaVyN5
4PLJ09OOx4OXhg9t9O4kMGT0G3ce9f6IG9TvQpFxRniYk1acsf7R/PJatcwzgaON
oWyNgL14DRgzqm3V8PmsxgHcmaLhd3SPBmYv0xHndFwgp0tBC+8h0qm6EkqLs+n8
tUpj+Kx+aMi4sCcGLR5cwsJi79h40D15DIgtBFOvwKbPOCxdGLW2pNZi7bIXpqf2
DKKgXeq1VuCI/sIBvLSQNMlL12YfoGSOUaRCZTmIL9M0V5lGw/AkMRjZXVX9ku6g
6zezZSMCxIfVeUYjJzAKxSM7/udWxqoF639YNIge3cxXoMEXA4fD56Ltw2c0GyqR
Kz8US5vn729QiSuu6TcbsEQYILCr8gxcnuPY0+RApB4VOUx3bugH1J3OSxwgqkAm
Mz7u1ickmQX+EnNmuMkEIw5Exez4InCl7wtbvR60QTKErbsxaQFR3mNcxI/KwM4V
CGkjnUk6LW+K3CVW1q/mEyN5ABRIntF+QG5FCy7eoJlAfl1BF0Y=
=/B9Z
-----END PGP SIGNATURE-----

--Sig_/nNdR5oRnuudB/zN3nJu_MvE--


--===============4779397860251741188==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4779397860251741188==--

