Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D2D606A31F
	for <grub-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/bn3bsN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xiX86-0002Dv-Ta; Tue, 29 Dec 2026 08:20:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1xiX7r-0002Cg-Rh
 for grub-devel@gnu.org; Tue, 29 Dec 2026 08:20:28 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1xiX7p-0007HW-IC
 for grub-devel@gnu.org; Tue, 29 Dec 2026 08:20:27 -0500
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c55e785b41fso968996766b.2
 for <grub-devel@gnu.org>; Tue, 29 Dec 2026 05:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798550423; cv=none;
 d=google.com; s=arc-20260327;
 b=dBX/6WgtC8bJNj63PIiUyLlVrJL99H+L0+PC5VzlolxG9dfJKePXTM7MyFjcws3oq0
 gPzIXiMcveDtvXPzkfcNpT3t5BnXdthQVv5JECmOlQ26RRgVCsrCpCkgkNcqqJncPrMJ
 5JCGJYP1tuNh4YeeS3I04wXWl9LXp26cXxAL0ijYJUGQnTtM2mOrLayKjoXcoQ7jzgbI
 pHhK/xYMsExbMwo+I0JxBWUozGXcDY01okyD9VQLc2dS9pgaMAYK/LpL4+7bG/9076IS
 mckCE1y/PZv6FQPypffdGyc4BfccySK41FphcAYfqx6wQamPPK9KmFMKLL3+Ibpr/2g1
 8N4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=li5LHcUPsdRKnQk559Uhnb7KG45PN0uSnB2Jw20Bt4Q=;
 fh=pISVtopjlPdgx9oNLoJWnjmq3Pqm8YVUtkp9igxWJFA=;
 b=iiO3BpLQrJu+1i4gvANmRDjfJjKjRnyAgSbvYTDfIVTUiUGqrEHWNBZxO/hBJzEQCW
 96G5JTAkwDpVNb9xt7yBPzZb0Uk1jVJfIja8YuGURhBCV4lFEUDurFStwsQdWT1SY7w3
 W0N8vL6ENhl03szBfBolvjVvlwwV2eWXlEHJCTZJBpVShTxYYxAPL8c1RIOrCNq93ppK
 43TICblPsb5KTd5lDJ+Dh+ZBDlyDN7RjbEh7V5d+xMkHtbyPTDTZvfqaABPL4ydUNLO2
 l+767lDu9PnpTNJLCnGV6jPc9mCGXssfEtPTZ5eTocjMc4qVlNh43Zx860Wza8oZSZxy
 WY3Q==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798550423; x=1799155223; darn=gnu.org;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=li5LHcUPsdRKnQk559Uhnb7KG45PN0uSnB2Jw20Bt4Q=;
 b=u/bn3bsNUkUa53NZossQikSuLxI1TUma+mFx1tLQwQtWPCIlixG/HhfFsrQwTatikm
 1AVn+p5mNc0rJ4beUbEZ//aeps1MQsiQdX4u2LkwI7kwZ5hPkHprZv4/z5KPks3RV2jS
 BHXM3ni/QAwRgRScbjmoWGgCwHzCjz84+uG109CP39drEVuLM3O3CxTowwS31wj6kBTc
 UMDuzH3r3jvphp5K2x9zS2rXMtuqCONMhtc57tv1KoBVxq+B0tj6UP5VQx8TlyUfuROq
 hlYfcOAVkMQWjkeOGmb+n3QTaceyOhXwg1cwh101ECXbJ+EdYWfspZF7ngJdkNWhLTcH
 a6EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798550423; x=1799155223;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=li5LHcUPsdRKnQk559Uhnb7KG45PN0uSnB2Jw20Bt4Q=;
 b=AnhACBtRhMkJ6Yq3s5hsKR67ASwdjxe9y3tR181OSkHfZD1sa5vweH2D49tY4j9nAM
 RpgXIkAkJ6VQKvPKVIo+/b27PwYdc8tigDEAZppCfqVB5k/mCW1EQn8JZHHMwlLoOLE3
 lAj2zz3/a8cxl4qhXJeQJ9AAsowQ8vKalOoW2wnj4asnCLJlhv+MhPvTBxy9K7kQOzwo
 hZrNIP0NZufIt8FWc8Laun0DjJJ53Kor4N8bRO1VZamIFWJL1ZjR8u3dZTcq/BvnwzCW
 X76pYQ149j6GhZdd0Pib547+bzNSAuNt/JQ3xsH/nbfea/r2RvCv/Sq94aLWpe7FFl53
 h9eQ==
X-Gm-Message-State: AB4q+uGqqHpSyQdSoUz9lCD9m4nmQ1FEppr0zWf1lVW3bJda4IRmOXSd
 j0tAdvPmAugk/coUMTH/CE5lpxDx/p1sZxgqoaIJaammKEjUUlit64UsbYiX7+k2NKq8Hq/0xAa
 DvlwwQrfke517+T707rr4qXC/zNBSYtdBtA==
X-Gm-Gg: AZFdTZeaLSXqov65UD+NiWG2OB+wlAXdwtb3CCY8n1G4DSpi/P2+2wjmDe31apX8sHV
 eBdGOmFg3qvnBdEYA4VkSp9U0ghlzCgWjYMHx+DUmaCsxaKB/y7bNQR66w2uwkU6YYMM2tTemAV
 YDltF+lBzYQFB1DibqCKwfbQ5NWHysu/IBDxabaK+4FPZ/8e+6id0Mh8+U/I2jU8JLi494MGIYd
 ozhaO8VXgFMg7DmSAOCtZg/h0lmV5PSfNu2QTVhfezqnCpuWVBlpBoCGoCrKGDJRc6vBml1xTAC
 e/WNCLdoZIGu1+zBGXm2tEBAY4wU3YSZ6XyxD8F/57/wGVt+/rUSEUjJ9XcvxsVgLJyPSF+H/sa
 BOSlIO0HKRn9Xqvpruw07kYP6CDyCLR4+0fp+ILjaMBlNgd3hVuZZZ8V1SQ==
X-Received: by 2002:a17:907:e005:20b0:c52:1b7a:5e57 with SMTP id
 a640c23a62f3a-c5a79494912mr78919066b.4.1798550423073; Tue, 29 Dec 2026
 05:20:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <nh-232c26da-0c8a-4ed4-81f3-7ed8eb356262@google.com>
In-Reply-To: <nh-232c26da-0c8a-4ed4-81f3-7ed8eb356262@google.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 29 Dec 2026 16:20:12 +0300
X-Gm-Features: Aa3M54pe5IqDtpJdcGaY1mMTSWhZrP7iKWj1oJ2_icp27yXdc-840kIA34dm5oY
Message-ID: <CAEaD8JPJrBRBdu+motXzmj6g=mzxzG4Vmc2=8+_CqNCSsfrEqA@mail.gmail.com>
Subject: Re: xHCI hub enumeration failure: stale root-port speed after reset
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============1284207955000263084=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=2.2 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: **
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1284207955000263084==
Content-Type: multipart/alternative; boundary="00000000000013fa7d0663c5a786"

--00000000000013fa7d0663c5a786
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for your contribution. Can you post the patches on gitlab and at
me to CC? Thank you in advance

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 29 d=C3=A9c. 2026, 15:50, =E3=82=AF=E3=83=AB=E3=83=AB=E3=82=93 <kur=
urun.sky@gmail.com> a =C3=A9crit :

> Hello GRUB developers,
>
> I encountered a USB hub enumeration problem on a Dell OptiPlex 3050
> Micro running a native i386-coreboot GRUB payload built from Libreboot
> 26.10rev16 (GRUB base commit f10ad08fa2a02dce95774c1b5caee38254b30531
> with downstream xHCI patches).
>
> Direct USB keyboards worked, but keyboards connected through USB hubs
> could stop responding or cause GRUB to hang. SeaBIOS and Linux could
> use the same hardware.
>
> Debug output showed xHCI Address Device failing with completion code 4
> (USB Transaction Error). A full-speed child behind the hub also had
> zero transaction-translator information in its slot context.
>
> During AI-assisted debugging, we found that attach_root_port() used
> the speed sampled before root-port reset. USB 2.0 high-speed
> negotiation can change that value during reset. Rereading the
> negotiated speed after reset and before addressing the device resolved
> the observed failure on the physical 3050.
>
> Nine root-speed regression tests and QEMU USB input/boot tests passed.
> The hardware-tested build also contains earlier USB recovery and
> child-address fixes, so the minimal speed patch has not been tested
> independently on physical hardware.
>
> This is a report against the downstream xHCI patchset, not a claim
> that an unmodified current upstream build has the same bug. We can
> provide the unified diff and further diagnostics if useful.
>
> Thank you for your work on GRUB.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000013fa7d0663c5a786
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Thank you for your contribution. Can you post the pa=
tches on gitlab and at me to CC? Thank you in advance</div><div><br></div><=
div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39=
; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_conta=
iner"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 29 d=C3=A9c. 2026, 15:5=
0, =E3=82=AF=E3=83=AB=E3=83=AB=E3=82=93 &lt;<a href=3D"mailto:kururun.sky@g=
mail.com">kururun.sky@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">Hello GRUB developers,<br>
<br>
I encountered a USB hub enumeration problem on a Dell OptiPlex 3050<br>
Micro running a native i386-coreboot GRUB payload built from Libreboot<br>
26.10rev16 (GRUB base commit f10ad08fa2a02dce95774c1b5caee38254b30531<br>
with downstream xHCI patches).<br>
<br>
Direct USB keyboards worked, but keyboards connected through USB hubs<br>
could stop responding or cause GRUB to hang. SeaBIOS and Linux could<br>
use the same hardware.<br>
<br>
Debug output showed xHCI Address Device failing with completion code 4<br>
(USB Transaction Error). A full-speed child behind the hub also had<br>
zero transaction-translator information in its slot context.<br>
<br>
During AI-assisted debugging, we found that attach_root_port() used<br>
the speed sampled before root-port reset. USB 2.0 high-speed<br>
negotiation can change that value during reset. Rereading the<br>
negotiated speed after reset and before addressing the device resolved<br>
the observed failure on the physical 3050.<br>
<br>
Nine root-speed regression tests and QEMU USB input/boot tests passed.<br>
The hardware-tested build also contains earlier USB recovery and<br>
child-address fixes, so the minimal speed patch has not been tested<br>
independently on physical hardware.<br>
<br>
This is a report against the downstream xHCI patchset, not a claim<br>
that an unmodified current upstream build has the same bug. We can<br>
provide the unified diff and further diagnostics if useful.<br>
<br>
Thank you for your work on GRUB.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000013fa7d0663c5a786--


--===============1284207955000263084==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1284207955000263084==--

