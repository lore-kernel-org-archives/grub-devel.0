Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DBF62C369AB
	for <grub-devel@archiver.kernel.org>; Fri, 18 Apr 2025 16:54:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5oyo-00020k-TJ; Fri, 18 Apr 2025 12:54:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5oyn-00020S-GT
 for grub-devel@gnu.org; Fri, 18 Apr 2025 12:54:17 -0400
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5oyl-0003KM-RJ
 for grub-devel@gnu.org; Fri, 18 Apr 2025 12:54:17 -0400
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-54993c68ba0so2448251e87.2
 for <grub-devel@gnu.org>; Fri, 18 Apr 2025 09:54:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744995254; x=1745600054; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=L9k2Nt9EnUgjCJwE0QDyTcHPyXbHuAs8AGM+C2EKbk4=;
 b=lKWIWhMgLP2eBNIgLfx6bIgF30SkV44h1RG5y2bbRSt6Y0zKUHgt3XwxdI3yiJpTnU
 IxJzUztoYSD1Nfc913NG2mS/Ds8DXyotAfmRXMvXQbRpEWoETYEcv+o4qXvlQUjykOje
 lRFmAdm6/Q5SbfqGfqzRV5eSkLo/mVDsHpROhBsYLw+/xQaiDJFbFdj2U3EawmL5SlwJ
 ZJ02NWPdREVHLOI/rzBSqSa/8uWSEmRaY5mpPGFQsxk1wELP6Pf5UnSSaHcNz1edsCXn
 BXQ/aVQ/wcyczWHwPQhjPfh3Dkf2N/14V65ZRfbXyoWfJ83loxoSD4orVNMfAVAtZxNt
 vzoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744995254; x=1745600054;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=L9k2Nt9EnUgjCJwE0QDyTcHPyXbHuAs8AGM+C2EKbk4=;
 b=qG91OEKul8z+JIBUfD6U8VXuqgh72LVA4HoNQOdUB87mxFdptny2kYMfi0KOiYqsm7
 +NTEEozb3pfnyeO/P/DNpDLcBndjLU8OXVu+DlFNwd5I2zD3ndUIzM1N1P4lESmm5WTj
 QIg0bPyaf932fAkzs9htWbkvdAP4pp5BYghf6lgkTO25dIlk3dmn7vzTufnE2KvjLpxC
 tx6KT/MqujhCXdG4aLlGuzF2ngX5nNsxNPhdfaOKQVGw0Z4oCQ6fqzv+4KoQHhAj6hLO
 f+IhEaOTXmdNUtdeub8ij5fv+3eVI87SvsH2G99ECTBiFOMp0paB8nhBBctq0+A5DoPE
 Latw==
X-Forwarded-Encrypted: i=1;
 AJvYcCW25a+WHtGoWz7pVlozgKV8v0qYBNRbHyMh1myqlnrQ4J/8Jm0VPJeA0AEgKW8PyXzZpqqD2d7WvAfx@gnu.org
X-Gm-Message-State: AOJu0YwSZWdFjadn04p72/ciigSHyuKPuCxLBg6ayhJLKsG941X2wSll
 XMn3b0NePfjhxLBKi67qIxOlq0ssQgGXIDkS5lPSkC0ymN7R9euqMZu1lFRCyv2wxFA3SBpBgmV
 j5dhcFlXFZ8+oy+UuAaVdhZZpYdc=
X-Gm-Gg: ASbGncvDh/srs8UyUavXCPr938u4M/4l+mRMteDRsBBo0ADi0jPvTl6mPJKZpdwKw56
 gLKwX7pjKTMe/F2oeJO9Sa1FHWKjAxk7cBd+dh8Gz5vLNp49ju9qqmtkkJpIAfGN0nc6ckNICWM
 uk7zJ+MhNBvhb4awQi9Wq57w==
X-Google-Smtp-Source: AGHT+IHB129XBdgxOolQdBQYHf/v+rdbvxPMY83KSmL1e714k1abSQWv0yQgQzmtRAj+FwjYH3BiuseHKpNcUhhgQgQ=
X-Received: by 2002:a2e:a98a:0:b0:30b:d156:9e7e with SMTP id
 38308e7fff4ca-310904c7a59mr12362961fa.2.1744995253449; Fri, 18 Apr 2025
 09:54:13 -0700 (PDT)
MIME-Version: 1.0
References: <20250412035311.3067657-1-alec.r.brown@oracle.com>
 <20250412035311.3067657-2-alec.r.brown@oracle.com>
 <aAJ8QIHareAvxDoS@tomti.i.net-space.pl>
In-Reply-To: <aAJ8QIHareAvxDoS@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 18 Apr 2025 19:54:01 +0300
X-Gm-Features: ATxdqUHnaY0QaXDYkDN7VIEJVmiY9HUY3Kk0Ac1Rgg5A1fYHcE9Pi-3RiU7SANU
Message-ID: <CAEaD8JP+JWw1dczQHFjTAK4GFDt3g7+cSLzNSKLR4pPa_vqCOA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] blsuki: Add blscfg command to parse Boot Loader
 Specification snippets
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 The development of GRUB 2 <grub-devel@gnu.org>, 
 christopher.obbard@linaro.org, Jan Setje-Eilers <jan.setjeeilers@oracle.com>, 
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>, 
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12c.google.com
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
Content-Type: multipart/mixed; boundary="===============1306236221874085220=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1306236221874085220==
Content-Type: multipart/alternative; boundary="000000000000377fae0633105e05"

--000000000000377fae0633105e05
Content-Type: text/plain; charset="UTF-8"

> > +module = {
> > +  name = blsuki;
> > +  common = commands/blsuki.c;
> > +  common = lib/vercmp.c;
>
> Probably this should be a part of the kernel.
>
> > +  enable = powerpc_ieee1275;
>
> ??? Really? PowerPC? IEEE 1275? I think something is off here...
>
BLS is specified for ieee1275 explicitly. And the spec actually works for
all platforms. We should website or on all the platforms. As for UKI, it's
compatible with EFI through chainloader and potentially compatible with
others through image parsing.

--000000000000377fae0633105e05
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature"><br></div><div class=3D"gmail_quote gmail_quote_container=
"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex"><br>
&gt; +module =3D {<br>
&gt; +=C2=A0 name =3D blsuki;<br>
&gt; +=C2=A0 common =3D commands/blsuki.c;<br>
&gt; +=C2=A0 common =3D lib/vercmp.c;<br>
<br>
Probably this should be a part of the kernel.<br>
<br>
&gt; +=C2=A0 enable =3D powerpc_ieee1275;<br>
<br>
??? Really? PowerPC? IEEE 1275? I think something is off here...<br></block=
quote></div></div><div dir=3D"auto">BLS is specified for ieee1275 explicitl=
y. And the spec actually works for all platforms. We should website or on a=
ll the platforms. As for UKI, it&#39;s compatible with EFI through chainloa=
der and potentially compatible with others through image parsing.</div></di=
v>

--000000000000377fae0633105e05--


--===============1306236221874085220==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1306236221874085220==--

