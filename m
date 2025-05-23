Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77267C3DA6D
	for <grub-devel@archiver.kernel.org>; Fri, 23 May 2025 12:24:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIRRK-00017P-TN; Fri, 23 May 2025 08:23:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uIRRH-00016j-LP
 for grub-devel@gnu.org; Fri, 23 May 2025 08:23:51 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uIRRD-0001Jh-Rz
 for grub-devel@gnu.org; Fri, 23 May 2025 08:23:51 -0400
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-601956fa3beso10846731a12.0
 for <grub-devel@gnu.org>; Fri, 23 May 2025 05:23:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748003023; x=1748607823; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Bq2Q2h3hPcrtgN1R6BkbqPfRuz3fFC7531K/UyWF4iE=;
 b=d2Z4dMi9pxCwbSY8lkxSy32yhFAbrubFpUJMdzzeJ5Xtj7h91Nj8EeKcPTmjXZ5X5I
 qhb05HP+O1jGTzxEkJo1KJwftrno3grXEod66P3YG9ECpq9wLE5kGozk8PJcwQl8HN66
 5InYFouxmWkG5VwIb5UnCXO6rGOE1hIKN1n9Es005yHGUSt7VIwH0KAmCMNPNOPsyQgn
 ezVfLfLWDlIUjwLGryIgqtre2itP7mfLBQpbN1dTOb7uaSanc9PuO+ZGrKt2Ml7cscl1
 HFLys/aEJ7aVmE3JUI0wzts79Xy519LyC3qwSutuKkMUUa4UagN0uxrZv4QenGsbUNns
 Bsjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748003023; x=1748607823;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Bq2Q2h3hPcrtgN1R6BkbqPfRuz3fFC7531K/UyWF4iE=;
 b=sC9S7w1KfixyfnCmh7VnC05DNuw22bJT0eLCIKDQZWZZVtuq+s2WngBhuJVnHAYOmF
 np1biA8XYpdvFCH8Nvdbbyoq6vAxADbAkTZKAj/V4b3XrpLvq4RpBf4cmw8WkwrE1qVQ
 2d4ldRejFcgXr5Qc3v23AHqv/3Hwy+Ltch6yWGzSrs9UlE99FrEWUp+28i1JQbfJnT85
 2PLBS8gKiA/7tc8tsLRUgYhWfkUZbaKTzMgvSrZ/n+4YBqU/BwwB1gVwlg0CSv1025/a
 0200vn/1iUwF3wsAxhpRyJTlcdhHsBOduw9KGhIdTaxpAjD7UYtYGCePgHgcLP5eHiG9
 MwrQ==
X-Gm-Message-State: AOJu0YxoQrZnKGy6ZIqnHlszF171aEn6gGpcRKdFnzsiVh5hLHMMU0DN
 oeKrBa7GHrsrP3CEIFHWmkWvcskfhGYgZufyFh/hnVgvyMww9LMXPcL5VTCe+ahli3Ut2cV3Puc
 hSD6VX+cxT/4ddm1eYmcFbTFyd9lBBw1piw==
X-Gm-Gg: ASbGncvWUwvm+mcFAEsdxV57U4UYBUuDaKuUczS6DTpp0RSCoslXw9PCj67gK62lqMQ
 lAKeXDdV3JTjYVYuewIaXYpgPG97uVYWJZ9vUYbB4eDfxoaf7zNP7TcH/H3UYo90bjHve4k2RO7
 VaDhNjcxLnGJlNCiGCfARYPHzl6Dr36/1w0ZQ=
X-Google-Smtp-Source: AGHT+IFcfdrEppoxYjHxyu+ZqwhKdEDWKIuSuYIg3MzNJ+a/xu1a8ZibMwtNpfRPdTzbii9ebIKG3BS0swxEbfCVlrs=
X-Received: by 2002:a17:906:f204:b0:ad5:2e64:983e with SMTP id
 a640c23a62f3a-ad52e649f1dmr2204134666b.10.1748003023270; Fri, 23 May 2025
 05:23:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250418145400.55884-1-adhamilt@gmail.com>
In-Reply-To: <20250418145400.55884-1-adhamilt@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 23 May 2025 07:23:32 -0500
X-Gm-Features: AX0GCFv5DA-AWxhk6-ZTCru7VS6BXYQjUGFH6N_3k75M9zE8cTinOe3ISc7RWlY
Message-ID: <CA+04=DbauwBrFyQJSA0vDRHhLLQoeXkgnt_ATu=TZjyHmCB3gQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Support dates outside of 1901..2038 range
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, masayuki.moriyama@miraclelinux.com, 
 andrea.biardi@viavisolutions.com
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x52c.google.com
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
Content-Type: multipart/mixed; boundary="===============4725241228434424582=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4725241228434424582==
Content-Type: multipart/alternative; boundary="00000000000044bb2a0635ccab38"

--00000000000044bb2a0635ccab38
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I was wondering if this was still on the radar.

Thanks,
Andrew

On Fri, Apr 18, 2025 at 9:54=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.com=
> wrote:

> Support dates outside of 1901..2038.
> Add tests for dates outside this range.
> Vast majority of the work was done by Vladimir Serbinenko
>
> Fixes: https://savannah.gnu.org/bugs/?63894
> Fixes: https://savannah.gnu.org/bugs/?66301
>
> V2 -> V3: Added additional commentary to datetime.c to describe
>  the origin of some of the numbers used in calculations.
>
> Andrew Hamilton (2):
>   datetime: Support dates outside of 1901..2038 range
>   date_unit_test: test dates outside of 32-bit unix range
>
>  grub-core/lib/datetime.c | 48 ++++++++++++++++++++++++++++++++--------
>  include/grub/datetime.h  | 15 ++++++-------
>  tests/date_unit_test.c   | 35 +++++++++++++++++++++--------
>  3 files changed, 72 insertions(+), 26 deletions(-)
>
> --
> 2.39.5
>
>

--00000000000044bb2a0635ccab38
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello,</div><div dir=3D"auto"><br></div><div dir=3D"auto"=
>I was wondering if this was still on the radar.</div><div dir=3D"auto"><br=
></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><div><b=
r><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">On Fri, Apr 18, 2025 at 9:54=E2=80=AFAM Andrew Hamilton &lt=
;<a href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; wrote:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">Support dates outside of 1901..2038.<=
br>
Add tests for dates outside this range.<br>
Vast majority of the work was done by Vladimir Serbinenko<br>
<br>
Fixes: <a href=3D"https://savannah.gnu.org/bugs/?63894" rel=3D"noreferrer" =
target=3D"_blank">https://savannah.gnu.org/bugs/?63894</a><br>
Fixes: <a href=3D"https://savannah.gnu.org/bugs/?66301" rel=3D"noreferrer" =
target=3D"_blank">https://savannah.gnu.org/bugs/?66301</a><br>
<br>
V2 -&gt; V3: Added additional commentary to datetime.c to describe<br>
=C2=A0the origin of some of the numbers used in calculations.<br>
<br>
Andrew Hamilton (2):<br>
=C2=A0 datetime: Support dates outside of 1901..2038 range<br>
=C2=A0 date_unit_test: test dates outside of 32-bit unix range<br>
<br>
=C2=A0grub-core/lib/datetime.c | 48 ++++++++++++++++++++++++++++++++-------=
-<br>
=C2=A0include/grub/datetime.h=C2=A0 | 15 ++++++-------<br>
=C2=A0tests/date_unit_test.c=C2=A0 =C2=A0| 35 +++++++++++++++++++++--------=
<br>
=C2=A03 files changed, 72 insertions(+), 26 deletions(-)<br>
<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div></div>

--00000000000044bb2a0635ccab38--


--===============4725241228434424582==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4725241228434424582==--

