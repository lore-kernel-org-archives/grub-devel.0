Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D8B606A31D
	for <grub-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7vSJWwH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xaupO-00078q-Mu; Tue, 08 Dec 2026 08:01:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kavishoffical20@gmail.com>)
 id 1xaupL-00077q-OJ
 for grub-devel@gnu.org; Tue, 08 Dec 2026 08:01:51 -0500
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kavishoffical20@gmail.com>)
 id 1xaupK-0000EJ-4P
 for grub-devel@gnu.org; Tue, 08 Dec 2026 08:01:51 -0500
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5c39f43238fso1282289e87.3
 for <grub-devel@gnu.org>; Tue, 08 Dec 2026 05:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796734907; cv=none;
 d=google.com; s=arc-20260327;
 b=a3sS5ZFR/dKmTZGoVuYesL1XqefshmIJpPWK0/FBoA43b4R+YP35oWHOEuWnw6C+bh
 rSf2CADgOsIHN/uhn5F7n7ZJpJQ9zgWnFYkdRMDjSfJT3oC056jJwkCE0GCoWPy3HJNB
 h3wrDgGt0eECFEFVL/lmAzuRGIsI+cnS5rgDlav9jiRJfurDd9DbR92+aLGZodooNEiC
 oSUup44zw/a5/oaHiOv1Mhya+OoVAed2WJ0BJyYIB1SkPEJ20XiSaI5qbShEmQbuMJt2
 UdAUHyoo4M9MJfIrUjKdInWgLAFXvcuhJ55R2Q+zIUd+F/YYrGRuolIPzxoJI7ln+PjR
 Erig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=nCE/UCzPPfVRZOccl3OW8tusTRJhbJVF8m1C7gGn6nI=;
 fh=R8wg+9AcNywpqTn/dTv/QyXRBdQsE6dZBBqR/5pVoYU=;
 b=Cfbfk50mzj/p9X51t+CQXdtGXnkMNumZ+7GI5FAu4E8JcEEKNmSS1FlmgtsSp2/4fa
 H6rxmZAmtcrVRKjSP+IPPVdDsQ8qPbaKMIdBKkNUwm8qE7jgVAsGb8thl9ZrDKvshsLw
 QUcbQ+DbNMEFvKROwjdPaCB0hjn8mAkRXQ/Wtu/82xDO2Hxrg0va8Cl6j/qobLFMZN6T
 utHeRLoIDS5JkpBcFd+564nAgN1h8BLdZGcT0zPmwOtejLgl99IaYKKca1pVtn0moSxg
 uXPWYaR5tx9uetTS0GxS0ROBEfzgFWlE7AtzcfsFA3j/3ZRqGT8ajeVJCjBKqweADOMf
 zqEg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796734907; x=1797339707; darn=gnu.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nCE/UCzPPfVRZOccl3OW8tusTRJhbJVF8m1C7gGn6nI=;
 b=z7vSJWwH2oiNr+NdWjBcDDCB0yv4QJAMDO3k6Qg0FvFvJPRqrUGGx05+Y8LBzSOvqU
 F6qTf+R80nK9yybmxFrq9dPWcuMs0d3Q9WIly+LZ1h3xGnKP/pgzB2KXIUv7rlHJkWHN
 HUGBYAfao5iS7qaqjqYZZp7YiJY0hcj7F4ylyUsplVZOT+zcfxIXiBGiYyC4gvQKYFDy
 AOLFbwwmtVP0JtG6AbApD9xBP8FzdbfhL3eYYqkaHPRMnM7m6V4HlRXb+0v1dryzX20m
 s5wfhdoH56gloua3qE4SX3ZpFnZl8jo+eUDgUMGcubooQBwdASPhbqAULisBgXs6I2jE
 B5QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796734907; x=1797339707;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nCE/UCzPPfVRZOccl3OW8tusTRJhbJVF8m1C7gGn6nI=;
 b=xOgkyzCWclk9nr2XP+6n2bBwaNFBYmLIVszmkXpSW6RihfgfTRiHCJRtLMmJxOT4dS
 bjPX3t1oKkjcMz/y/W+OpV9CAzVZgxjGaeVmyVK9Ucu2Y56OOjfXn5PkZxedaTp7vpYE
 HyGrSZup5u9TMkRO2WwD55QHkPfFGjYS8vuNQagurZjAsecEZC21Y3nMJltRHpA53cuR
 uoKc+ulzzm85NOmLvz+kGumwI9AHfspnVxHqBBMmJiu55IOvSr1tGvEJicAyR8TGfUS9
 pZRwPHA0UVUcUNPPt9jxC2WfPxI9vKjiNRmG5oTVHTuQ6JCJQDU+3B317jrBAOZS+07j
 7ZrQ==
X-Gm-Message-State: AB4q+uGUOC9Dr82WbmiIbcDZYnU14K9HJTqEnmUo3Am/VXb49n+Jqg79
 Rxk+dk1V4+lG8jTr+uWRUCaVlUeygMRR7FKdm26/8Rn3Z2HL/wld8O2N6Ll/EEpOt1g6BlgXu53
 VizW5oKsgEzPCAWZ2IhdkugAohDQMgejI5w==
X-Gm-Gg: AZFdTZe5x867Swnf31ZhFhgFXhO9SR+Me7FX2jYIFdoADDQ2CzjgB+DffoktjP3n+9L
 vFlOF7laH5nPCKS3qhNQBQK2kkXAZBAQYCpRiLRa0Du2TkVFFPMcMR1PxDlKgfpc8OPIHgCYDhz
 W9sEmm255qm+2Di1yAFez5yhGje3pqrtGo2j39u655IKwmH15Wd0LcuazQXT+8nUyiR8AUaAIDr
 LjCbjd+tn6cJuGcLNxp8x54wwWz8pHHqx9igrg0p2H3E5SBGOwOkIlHfMSRfTMiiphcX2Hw0Su+
 PRwh9WGL84A509fv06knyiyDFBHYU+Z+D6SdMXB9GKuPp8/OpYfg+Z7G7a3aFl8K2sqDmXDKXzI
 /XCbIIQ/TuklHMjtCO9ptaToYVGDtwPOGd6UfTQvha+oEOpnQUy7QHLzjAfnWxRTWuBpRtQ==
X-Received: by 2002:a05:6512:2355:b0:5c3:a81b:db52 with SMTP id
 2adb3069b0e04-5c3a81bdd1amr847174e87.28.1796734904951; Tue, 08 Dec 2026
 05:01:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Kavish Jain <kavishoffical20@gmail.com>
Date: Tue, 8 Dec 2026 18:31:32 +0530
X-Gm-Features: Aa3M54qggwAQjF_anRTQTJjpWgJvRHOat1fESFHcV0LYdgVq3_1cflgx3r46U_c
Message-ID: <CAByapDUqVhe39YKAGySXtBC45V_goGo39LFbZ8FUhrW-CeULnA@mail.gmail.com>
Subject: Thanks for fixing GRUB2
To: grub-devel@gnu.org, 
 "infinityos.systems@gmail.com" <infinityos.systems@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=kavishoffical20@gmail.com; helo=mail-lf1-x131.google.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, FREEMAIL_REPLY=1,
 HTML_MESSAGE=0.001, HTML_OBFUSCATE_05_10=0.26, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============7916878966054349655=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=2.2 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: **
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7916878966054349655==
Content-Type: multipart/alternative; boundary="000000000000c3e6e406621ef1fe"

--000000000000c3e6e406621ef1fe
Content-Type: text/plain; charset="UTF-8"

Hi GRUB team,
I mailed you few mothes ago to return GRUB 0.97 basic features, not insmod
etc,
So, Thanks for fixing GRUB2, Now the rescue problem has fixed. CFG Syntex
is now proper,
-Kavish Jain
Developer of InfinityOS
@infinityos.systems@gmail.com <infinityos.systems@gmail.com>

--000000000000c3e6e406621ef1fe
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi GRUB team,<div dir=3D"auto">I mailed you few mothes ag=
o to return GRUB 0.97 basic features, not insmod etc,=C2=A0<br>So, Thanks f=
or fixing GRUB2, Now the rescue problem has fixed. CFG Syntex is now proper=
,</div><div dir=3D"auto">-Kavish Jain</div><div dir=3D"auto">Developer of I=
nfinityOS</div><div dir=3D"auto"><span class=3D"gmail_chip gmail_plusreply"=
 dir=3D"auto"><a href=3D"mailto:infinityos.systems@gmail.com" style=3D"colo=
r:#15c;text-decoration:underline">@infinityos.systems@gmail.com</a></span><=
span>=C2=A0</span></div></div>

--000000000000c3e6e406621ef1fe--


--===============7916878966054349655==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7916878966054349655==--

