Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C083EE49A5
	for <grub-devel@archiver.kernel.org>; Sun, 20 Aug 2023 02:15:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qXXy4-0007Uy-5Q; Sat, 19 Aug 2023 22:15:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qXXy3-0007Uq-CJ
 for grub-devel@gnu.org; Sat, 19 Aug 2023 22:15:03 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qXXy0-0002eZ-UQ
 for grub-devel@gnu.org; Sat, 19 Aug 2023 22:15:02 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2b95d5ee18dso34723411fa.1
 for <grub-devel@gnu.org>; Sat, 19 Aug 2023 19:15:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692497699; x=1693102499;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=U2pbIz14q0lMNEDlhUO27T16X2+Ln8SLZtZRZSMkQz0=;
 b=l6OnQn7nAF0rTC7vPrZ6mUdGaIqr/AMWAY/8mExwG7mt24GDMPeHqstD8Pd7nqIB1g
 rqULUPpIWbrZ3sN7SsYOrPpo/xxupLzPr206L9gxmSIr4PTAgaVITmq3Xr5Xn+kmVCNO
 Xzqp9tud8FqCeYaaaE9UbTNeL7LPFdFWFYeetD/q7K3zIXqT+y10mw9wpr+5oxEVSWmR
 5dsNj4gK6jXk8T4tIBh3Ii9VxUT9Sl9r/YaOSjcA6Ojr7wWo5KRGw5sF2PhND9tuMc3Z
 fJpYG/Xqy+ly0Thi4mua3kFCpPUi6FfblnPJ2WnOAwCJAgqTHTM/Y2kYWmO1IYJcWFCH
 h3Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692497699; x=1693102499;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=U2pbIz14q0lMNEDlhUO27T16X2+Ln8SLZtZRZSMkQz0=;
 b=RIgdvJFj+IqNu03VSCkJUSo+STFAHMuxMztO30fbu6YqesKr/uSxRe+VCULGm+rDQs
 ojPTGUXYthQaVh1ierQsTk57uxxQqcA8D5kEmV2gIcjN68ceGg8opcPrB7Abhjd5l8Gp
 6yEe72G5GJHa2yW2ft52wLKBRNHXkIVCkZgMvBKI9UZuEzkY63HAu+m0/8Flf/dLnyxL
 pLhYsjMJEotpHeQdEH3Pm8SlFVEY14usdOp2t6fzd+JYfrjmRkIj8f9ZHQm8k+w6BQEt
 9vZLwiBtBUPxRj6KfeTN0lBxvP9p4Th2T3saFBXxCICpEUKFOiG61tEQjWNm8dfJ1u3i
 oP1Q==
X-Gm-Message-State: AOJu0Yyx0S62hvQJ83LWAwNTMHOUNkgOzD3+6FXW7sw7hBp+0bflMo3Y
 JJsz36Ed/wA79OyE2ZL3kfUFqPyKC8w=
X-Google-Smtp-Source: AGHT+IG1ABn9qW4xyC/M03D6QbIFvcbH8j4QDGDbzNFST1bJMgKbsN/fzGV3t8AyPPwybjb9r5G79Q==
X-Received: by 2002:a2e:888f:0:b0:2b9:cd79:8f94 with SMTP id
 k15-20020a2e888f000000b002b9cd798f94mr2229417lji.39.1692497698412; 
 Sat, 19 Aug 2023 19:14:58 -0700 (PDT)
Received: from dj3ntoo (161.sub-97-139-114.myvzw.com. [97.139.114.161])
 by smtp.gmail.com with ESMTPSA id
 k26-20020a1709062a5a00b00997cce73cc7sm3755197eje.29.2023.08.19.19.14.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Aug 2023 19:14:57 -0700 (PDT)
Date: Sat, 19 Aug 2023 21:14:52 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Subject: Re: [PATCH 2/2] docs: Add menu to prevent older makeinfo versions
 from failing
Message-ID: <ZOF3HAXypjublPUm@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
References: <cover.1692426184.git.development@efficientek.com>
 <bb2ddd02946086678ce5716587cbc5d451f1d3dc.1692426184.git.development@efficientek.com>
MIME-Version: 1.0
In-Reply-To: <bb2ddd02946086678ce5716587cbc5d451f1d3dc.1692426184.git.development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Content-Type: multipart/mixed; boundary="===============4105533547264376474=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============4105533547264376474==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="7T+QTOlhiuAjIfhz"
Content-Disposition: inline


--7T+QTOlhiuAjIfhz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Aug 19, 2023 at 01:25:17 -0500, Glenn Washburn wrote:
> It has been reported that makeinfo version 4.13a complains and returns
> error when menus for chapter structuring commands are not present. It
> is also known that newer makeinfos, such as version 6.7, will create
> default menus when needed. Since the menu will be created regardless,
> explicitly create it to support older makeinfo versions. This also
> enables building to be successful when an older makeinfo is installed
> because in that case info files are attempted to be generated with the
> "all" target.
>=20
> Reported-by: Olaf Hering <olaf@aepfle.de>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>

- Oskari

--7T+QTOlhiuAjIfhz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZOF3EwAKCRCp8he9GGIf
EexOAP9jI7VhYLAilGQbUxS+99tiNaadPma+i0Fc/2tbTDazAwD/WGYf9DTpd3EL
LCN7WVEZ90fu78gtpbfUfoQizoU1SgQ=
=lT//
-----END PGP SIGNATURE-----

--7T+QTOlhiuAjIfhz--


--===============4105533547264376474==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4105533547264376474==--

