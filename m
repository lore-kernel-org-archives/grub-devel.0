Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 604CEC369AB
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 00:03:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u716I-0004me-DO; Mon, 21 Apr 2025 20:02:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u716D-0004lu-Bs
 for grub-devel@gnu.org; Mon, 21 Apr 2025 20:02:57 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u716B-0000SV-4W
 for grub-devel@gnu.org; Mon, 21 Apr 2025 20:02:52 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-30bfed67e08so48355841fa.2
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 17:02:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745280167; x=1745884967; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DRQp0lFHcfDZznPxbEcB1BcHj1A9mdoFUVagz9Vl3QM=;
 b=jC7rXPW5u4xCKrtuexW3Rs/AIxMtHu69yOrYTL//yxFnU4hF5ZwkKr92u5kGY9V1kp
 wj46lpAZavDQ8DoEHHy+g7UwTgXR2gSQyJnhM0AxfF2vvOWJYckqhCcVjL7lQlH1C0DK
 +EnvUXo4roNscuwEKjDBdgB+AeF7QVJckdIV0HH4/wE3jSMTK8lroWKG01yRchMBF/ZW
 PMEZVrDObtpvLHzZbW7p09EO0kEJCHhlYizQSUomM0c9vaOrq32tlPcAB1daQD5Enzu6
 bH2sfsSY/96/Z7Oq8+WfXOtig7Z7eY9Pl2ml2a38YJicVABCt2MHlOsK3znAAk1FGMKM
 tRsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745280167; x=1745884967;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=DRQp0lFHcfDZznPxbEcB1BcHj1A9mdoFUVagz9Vl3QM=;
 b=OdCTHMQ1Q5dHtKqUWXORJiAxNDR6NviV/F5v2JmWkc1QUv5x3cCJqVlL93KL9+i/dK
 nzmwBoDaQn/ER+FbeKy0RVaMWBe/5yPILjHzc1/lQr2DW3R9gGLcFcDxCRDzkHKod3qC
 oNjCyY0BnFiRupYk46O9dGO9zOVhzhllXQYuFCO+5PJgRMrM38uw3NMEbQVruJ5ZqEZl
 gAKrYy6ZsfJusPDSU+QlL0Hk7hlNo3PRpxnS3EGVDqbOX218NyxTa1yLj3iEtWPuIpMW
 4ReCf8xORWcgCyfe8ANiKCp4UfdchIYFHl+3rpHA8BvsV78HMf8Hve+4TcPIAtaIxom/
 V8fw==
X-Gm-Message-State: AOJu0Yzw4HsPpKtN37UnTeZpeevaRny53cF/TQEC9TmpwKgpRyBbZt+L
 dBiGd7F9Zh0+iCOT2DjWAzJKOQRtaHbUSt4vL6uhgm2bFThPbHSqKs0/aloaHh4rHvUNs0nRoqv
 6pjDfnkk9lfFEOWEzWC8gSN7CCpMFa4Oo
X-Gm-Gg: ASbGncuL4oLe5LWRHhB5VWGaHBNw0Fg/fqWxM6zkVbxYowCizOyFCcs4ysbyjeZ5jm5
 uEf7CnoU+tL7wKYoP9s7ayMHCZ95vDQrji3niFGN+R9wLE/Zh0F5jDOooOGDC9qy+l0c4UxbQjp
 6xKJha64SaYGxQwj5/i5VFNr0=
X-Google-Smtp-Source: AGHT+IFq12op2nYhdJWYQ5mn4EX3FnG/NfDeN1t4ThRLwqc8bg6nHDi9AjKKHuvTHX9izB2Y8y9OPkIVChH0CFQGQCw=
X-Received: by 2002:a2e:a3d1:0:b0:30c:5c6:91e0 with SMTP id
 38308e7fff4ca-310904b84dcmr32876361fa.2.1745280167134; Mon, 21 Apr 2025
 17:02:47 -0700 (PDT)
MIME-Version: 1.0
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
 <CAEaD8JNkJrKzTbbOBrsaPSvPSVgeLd2yzHPemNrx4e+bz=xgoA@mail.gmail.com>
 <CAFQa3MJHQMouyZHS0wYG3X25KKqSKUTO-yV=dhsLkG8McvsEKw@mail.gmail.com>
In-Reply-To: <CAFQa3MJHQMouyZHS0wYG3X25KKqSKUTO-yV=dhsLkG8McvsEKw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Apr 2025 03:02:36 +0300
X-Gm-Features: ATxdqUGSf_yo8MJ2FdMCQdRuY21jVAJfRpdheLxTQwU528qoSMR_cjAT41zzs58
Message-ID: <CAEaD8JPK65v+hXCaSOcFKsMEh-xzFf0ApWvK82Enpr+0np++Lg@mail.gmail.com>
Subject: Re: [PATCH 0/2] kern/efi/mm.c: add range check on risc-v
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8021898126101212800=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8021898126101212800==
Content-Type: multipart/alternative; boundary="000000000000654fa6063352b49a"

--000000000000654fa6063352b49a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 22 avr. 2025, 01:13, Adriano Cordova Fedeli <
adriano.cordova@canonical.com> a =C3=A9crit :

> Hi Vladimir,
>
> I just subscribed to the mailing list. Copying your 1/3 patch by hand say=
s
> it is corrupted. Do you have a git branch with that series for me to test=
,
> or the .patch files?
>
Pushed as https://github.com/phcoder/GRUB/tree/mshared

--000000000000654fa6063352b49a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><br><div class=3D"gmail_quote gmail_q=
uote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 22 avr. 2025,=
 01:13, Adriano Cordova Fedeli &lt;<a href=3D"mailto:adriano.cordova@canoni=
cal.com">adriano.cordova@canonical.com</a>&gt; a =C3=A9crit=C2=A0:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><div dir=3D"ltr">Hi Vladimir,<div><br><div>=
I just subscribed to the mailing list. Copying your 1/3 patch by hand says =
it is corrupted. Do you have a git branch with that series for me to test, =
or the .patch files?</div></div></div></blockquote></div></div><div dir=3D"=
auto">Pushed as=C2=A0<a href=3D"https://github.com/phcoder/GRUB/tree/mshare=
d">https://github.com/phcoder/GRUB/tree/mshared</a></div></div>

--000000000000654fa6063352b49a--


--===============8021898126101212800==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8021898126101212800==--

