Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD94CEE49A0
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 06:00:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYguv-0005Vr-G0; Wed, 23 Aug 2023 02:00:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qYgut-0005HC-JE
 for grub-devel@gnu.org; Wed, 23 Aug 2023 02:00:31 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qYgur-0000lo-AF
 for grub-devel@gnu.org; Wed, 23 Aug 2023 02:00:31 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-997c4107d62so695759366b.0
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 23:00:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692770427; x=1693375227;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Mqlngya9HtsmeayObO3mAnPV8zlKQzx4u8ztAQ6O01U=;
 b=eOtQSgEqmu4eXhbU4hrY8Hg1XYjJpyt/PV0IfIm2B7XrXL9ftty7yrcHk09ehj0d3p
 a/iq1a12vsdUDvwNBzhCWw6Ybi5GFc3kKdQcwxLv6piAfNLXc8FxZyw9ngLOq0Q2xPB7
 2YIjes4jNWhxZVCsYmqeUJWMo4ZfIbET5kLGaNaSpylY0zpzCgJWL7WTF6elYZaPDcAa
 6Sd5IsVxSt8SKSkbqiezAqmRMe5XMJOA2VQ3xhciI2jiGOg4pN8i8FIVWCZAnIa3uw9G
 l8FrIXX22zudJZK7PSwtGK6f2+eBBAfHW92ADw6chq5IwoomjyU2b2cejXA4YV//0TyM
 Ewpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692770427; x=1693375227;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Mqlngya9HtsmeayObO3mAnPV8zlKQzx4u8ztAQ6O01U=;
 b=T1SFM9gAhVspjeQkg5BmeNmwNdhCuX5nAKIPOXILcmEpkFR2qt9eym4rNnfedbPX13
 ABFgjQdz7JQ3r8n0TwHna11sy/sr/d6KfaaeQ0VQwLLApeSMj7ZmxPpo6/qmrK3qoaNW
 wkKSd5a2ImFsBRj/Fd07rvBgvZLjaypR03MFCjVQvcjhnaPviBuJq258fmuxYHQpKnFA
 b5Fot2F1jgnRRxqXAzGd30w1TbNxHOWn4cZnF4QXcbfdQv5dkHAu64zuGlvq6HkbxOVk
 STl7rtgCR4uPEp0RhIbioumeRMJknwkG/N0COrIahTeVmBEaShJrvSWOnvnG+s9SMT7V
 +S4w==
X-Gm-Message-State: AOJu0YxvkThFC2BnRqzWR6cyhg9wamlCjaOiYlWLb4a/S4R1bC2UWG5l
 fy6GJcD/eovyELIEQPHlo0U=
X-Google-Smtp-Source: AGHT+IHUQ5ubg3jJDq2mtcXOAORyHeOMQ+hX16PMDufniTZvJc+iLiZLNAZq5DMhvOuWjyUpjxmoAw==
X-Received: by 2002:a17:906:5dd9:b0:99e:112e:7708 with SMTP id
 p25-20020a1709065dd900b0099e112e7708mr8657169ejv.76.1692770426885; 
 Tue, 22 Aug 2023 23:00:26 -0700 (PDT)
Received: from dj3ntoo (161.sub-97-139-114.myvzw.com. [97.139.114.161])
 by smtp.gmail.com with ESMTPSA id
 e21-20020a170906249500b0098e2969ed44sm9283653ejb.45.2023.08.22.23.00.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Aug 2023 23:00:26 -0700 (PDT)
Date: Wed, 23 Aug 2023 01:00:11 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Subject: Re: [PATCH v2 0/2] Fix documentation issues reported by Olaf
Message-ID: <ZOWga0XzoR7EDZqA@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
References: <cover.1692728553.git.development@efficientek.com>
MIME-Version: 1.0
In-Reply-To: <cover.1692728553.git.development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-ej1-x631.google.com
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
Content-Type: multipart/mixed; boundary="===============1883179973432267961=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============1883179973432267961==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="dZw7c0I7N9tj6j3I"
Content-Disposition: inline


--dZw7c0I7N9tj6j3I
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Aug 22, 2023 at 13:26:27 -0500, Glenn Washburn wrote:
> Updates from v1:
>  * Use @ref instead of @pxref as suggested by Oskari
>=20
> Olaf, would you see if this updated patch series fixes your issues?
>=20
> Glenn
>=20
> Glenn Washburn (2):
>   docs: Use @ref instead of @xref
>   docs: Add menu to prevent older makeinfo versions from failing
>=20

Both patches LGTM at least.

Reviewed-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>

- Oskari

--dZw7c0I7N9tj6j3I
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZOWgZQAKCRCp8he9GGIf
EZiXAP9PvgubrllD2ryB1+2vVvzsZWoa0UCglstZO36Y6PC9iAEAtncA1IvFIBn7
JYHU6R7LAjmJOCnLnS2EpG/nIK82JQU=
=2uA/
-----END PGP SIGNATURE-----

--dZw7c0I7N9tj6j3I--


--===============1883179973432267961==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1883179973432267961==--

