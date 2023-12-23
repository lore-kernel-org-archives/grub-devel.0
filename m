Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6AB4FC3DA6E
	for <grub-devel@archiver.kernel.org>; Sat, 23 Dec 2023 03:44:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGsve-0000Wt-Sl; Fri, 22 Dec 2023 22:43:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGsvc-0000Vu-Kq
 for grub-devel@gnu.org; Fri, 22 Dec 2023 22:43:56 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1rGsva-0001UW-GB
 for grub-devel@gnu.org; Fri, 22 Dec 2023 22:43:55 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-40d3bf30664so23996595e9.0
 for <grub-devel@gnu.org>; Fri, 22 Dec 2023 19:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1703303032; x=1703907832; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3tONySSt5mLNNDhBBDM7XuUvf1DW4iRMGvl3BS2xI7Q=;
 b=V+wxvc/itFZ+rJhZHXIcstmrXhOM271uc1hImDk2Rl4PT31pBoscmooWLiyhLShEIX
 V857GWqrzEXAyOkP362Qpx1Jaj1JVJmRy51FVMkc3CQfSFjWsJU2ZdHz67WyF/hicTWD
 +Eg88p5IMyCYlKmBidexIjkDltstb9BH1/Ojq0oJ5Uxyittq9ZgCccGAP/o/JqAGocmY
 sI4R1cpVmsvOLDzuHseaCza/oZ+kT6FCkdXZhvAxKsf6+qM+74hk43AlhGVaiKOJLTeQ
 y7rGMOp2hrd+P5BJuncuiMIUgA/r5Z0gVXl8W4NG3FSeyeNe8/eyOBGMF1+YacHGG3Er
 gKag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703303032; x=1703907832;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=3tONySSt5mLNNDhBBDM7XuUvf1DW4iRMGvl3BS2xI7Q=;
 b=vEh8wSpOiO6kBXGvxVyrcm0rvOO+8QqQRLUeqomfxv/8yt6HOW3HjZ5+8eM/Dhv3/F
 PbVc8Izm2DA19puMYJ/zFSExLgjZBQQ0yg9Yte/PWTqhR+Cj7m8cXDk055NB/6wWQmo0
 zJrckyEEStdsP67pdqca4xCiQSePrKFa8jHz6HFQBxBJbZkDOA+6VhqFiAUv9bI8D0mD
 jcIeJBPLSGJ1Z5hh11w/b14K7r2rUQl7fwwgA8AO57Z5MamTABHespBL9oX/QOTUasvi
 VJpA11HvRTT7UTTosg+rawAPsdQChDW9u+Z8sbBri006veu+S311OJvBhrdWm3lPfnDC
 Qzsg==
X-Gm-Message-State: AOJu0Yw8hPh+T55AFafIQgQABFa+f7WfUFljO1HAcJ7pI2P4tP6I3qlJ
 NoTw8/rFkMwv0Zlznb9mH1uzGrsBV+k=
X-Google-Smtp-Source: AGHT+IFdrAXsTUMc9Yqyuyl8H0m7IeVV6SQVt9hWlQ+QDeKX67Upip49BiBuf8fBS51HIcpq9k026w==
X-Received: by 2002:a05:600c:4455:b0:40c:32f1:8167 with SMTP id
 v21-20020a05600c445500b0040c32f18167mr1272815wmn.69.1703303031769; 
 Fri, 22 Dec 2023 19:43:51 -0800 (PST)
Received: from dj3ntoo (70.sub-97-147-62.myvzw.com. [97.147.62.70])
 by smtp.gmail.com with ESMTPSA id
 v14-20020a05600c444e00b0040c58e410a3sm16739176wmn.14.2023.12.22.19.43.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Dec 2023 19:43:49 -0800 (PST)
Date: Fri, 22 Dec 2023 21:43:35 -0600
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: State of Argon2 support
Message-ID: <ZYZXZ5QHcEoEGCKK@dj3ntoo>
Mail-Followup-To: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>,
 grub-devel@gnu.org
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-wm1-x32d.google.com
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
Content-Type: multipart/mixed; boundary="===============2901147883040157203=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============2901147883040157203==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="zVQu8lnishTNRhR5"
Content-Disposition: inline


--zVQu8lnishTNRhR5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 22, 2023 at 12:29:22 -0500, Nikolaos Chatzikonstantinou wrote:
> 2. libgcrypt does not have support for Argon2. Possible solution is to
> use the reference implementation, licensed under CC0. This is bringing
> up issues (that I don't fully understand), would be preferable if the
> authors released under GPLv3. Has there been a follow-up on this?
> <https://lists.gnu.org/archive/html/grub-devel/2020-03/msg00170.html>
>=20

Libgcrypt supports Argon2 as of 1.10 (March 2022). The version of
libgcrypt that is bundled with GRUB is older than that.

- Oskari

--zVQu8lnishTNRhR5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZYZXYQAKCRCp8he9GGIf
EUmoAQD2Iuy/PbOmZVQdNzrxMvRAv4IydcVFpALRWbSyNf/LSwD9FgFxNN7nm22O
9wy+/KXpWzq6kMyPTQbJeBPzb6ybngI=
=fp4g
-----END PGP SIGNATURE-----

--zVQu8lnishTNRhR5--


--===============2901147883040157203==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2901147883040157203==--

