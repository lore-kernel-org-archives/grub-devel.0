Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15B58C3ABDD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 17:06:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH3wK-00049e-Ob; Mon, 19 May 2025 13:06:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uH3wI-00049M-1P
 for grub-devel@gnu.org; Mon, 19 May 2025 13:06:10 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uH3wF-0000vF-1O
 for grub-devel@gnu.org; Mon, 19 May 2025 13:06:09 -0400
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-acae7e7587dso692288366b.2
 for <grub-devel@gnu.org>; Mon, 19 May 2025 10:06:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747674364; x=1748279164; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=oPccGdGqZnNpkKA9wifytfMu0OdcWmpqx8zwnS7yXzM=;
 b=jRIqGOo8ehpncdht2/EKg1tkkKst0lFYUox0UIgU2AaK+4u5RaSlNH5MOEeYUHCJBW
 zBQm4M7l2IOLcGUMHidLZXdkFd9e4qLlj8rOIwZHkehjKkapE/q9FQM9LySrsDwjTt86
 Vne2qe5hKPCFLHz+ENwKIwp34b0bsMPuFw1Hw66OiYgqQXTjfuwQdUSx0AHi2L4JIyV+
 cDMGk8jD0dRfofKhpLO0JcE0V2sRaTLUVjlOOb58oA+z8IOq6GKJeRNgbARpSxxlrdTf
 MsDCMfUtrCgaG4J3xR4G1GbEvZ8b1KULwz9H2lOJ27tle6YJpBvwfdbEUKAMrMSGvPg/
 /vFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747674364; x=1748279164;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=oPccGdGqZnNpkKA9wifytfMu0OdcWmpqx8zwnS7yXzM=;
 b=diHCOJYutyL4BQ5fZnCGqEtFlkI4/hiTrKpB7eJHX9JGW+PNU91vTIUVtus/YZSBrP
 3Kc7IYETfSR9AcecgXElsVEwGZVwZl8y6yZAMoIhI/DeTYApLDPh2zCLOIaQjVgljX8J
 5pJ84nRGLQMZWYI3zTdJH3cwNxzV5/DjZxZwixHZxO33YwIX6LqPagNGK5Ua3+OJVcpm
 U+s/8Mdn7StQEE831ekNAANd9N1E3ioukgtPTSSo1NbcNURybZJXIDf4g9r+eZfnRwoG
 +wnzOXSHaNHdAHbGgvSSYX1FU8a1IkNQA7Z7fYrLle7b2XTC9c03uShbdiaoqx8FZLtL
 Ge0A==
X-Gm-Message-State: AOJu0YwqYPpyJfUcKdu4ikXFo1/bqlwnSBE3+cUILWqza+KbkD9DSUj8
 pm8siqtTrzW45pKSUTniTqy/1BwFZf4dov5wM6Um4TAzi2oef7LntIID1sBqUPeD55Isq+9hKxa
 ewAKX9a7WvGRizIjdwFvbfS4oFQJpm7w=
X-Gm-Gg: ASbGncu3IGeixC6mlXiIMAOg8jV8o1hOgumu6MtdNgZ+fgbuCk8Moc2r68fY/r/p5rH
 3eVEHkLT3pKpGkP2LkGdyACqzdy6eo7YTX8kxsJ9pYvO12ZZZG+5112KEgNpXOALp4SInKBgM7i
 bvc6Cwn1pXAr77XJC29TkoAguCmQwvkUWG
X-Google-Smtp-Source: AGHT+IFIWwoOFua6e0ghK5ADCrADEaMXPOJzpF3NDikrNOcxBsa9ljpoPM0D7ZJg/sXEHEgDaFfS0KgwKq1aNDvx30Q=
X-Received: by 2002:a17:906:5996:b0:ad5:4e04:2749 with SMTP id
 a640c23a62f3a-ad54e0428ebmr543063366b.42.1747674364140; Mon, 19 May 2025
 10:06:04 -0700 (PDT)
MIME-Version: 1.0
References: <20250517012646.73523-1-adhamilt@gmail.com>
 <20250517012646.73523-2-adhamilt@gmail.com>
 <20250519165615.7fwgmhgiyy4xi2tv@tomti.i.net-space.pl>
In-Reply-To: <20250519165615.7fwgmhgiyy4xi2tv@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 19 May 2025 12:05:52 -0500
X-Gm-Features: AX0GCFtL_JBYOZc8uxLzTygBx07Y9LiGq66uF70owSVtS9vdfboX2ccsUAavnPE
Message-ID: <CA+04=DYb=Nd+tgDbr6r0Y+ewbtH-AcqTYRZ_qyz5qjKAR7JpFQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] fs/ntfs: Correct some NTFS regressions
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com, 
 development@efficientek.com
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x635.google.com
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
Content-Type: multipart/mixed; boundary="===============3878131865053726480=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3878131865053726480==
Content-Type: multipart/alternative; boundary="000000000000a861a806358025dd"

--000000000000a861a806358025dd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks I will make the suggested fixes and sent out a v2 later.

- Andrew

On Mon, May 19, 2025 at 11:56=E2=80=AFAM Daniel Kiper <dkiper@net-space.pl>=
 wrote:

> On Fri, May 16, 2025 at 08:26:44PM -0500, Andrew Hamilton wrote:
> > 1. Correct ntfs_test test failures around attempting to validate
> attribute list entries as attributes. The NTFS code uses common logic in
> some places to parse both attributes and attribute_lists which complicate=
s
> validation.
> > 2. Correct ntfs_test test failures around attempting to validate
> attribute run list values. The calculation was incorrect for the 'curr'
> variable.
>
> Please split this patch into 2. Each patch should do one logical thing
> and have proper description of a problem and fix. And please wrap lines
> in the commit message at around 80 characters.
>
> Similar comment applies to the other patches.
>
> > Fixes: 067b6d225d482280abad03944f04e30abcbdafa1
>
> Fixes: 067b6d225 (fs/ntfs: Implement attribute verification)
>
> Daniel
>

--000000000000a861a806358025dd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Thanks I will make the suggested fixes and sent out a v2 =
later.</div><div dir=3D"auto"><br></div><div dir=3D"auto">- Andrew</div><di=
v><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Mon, May 19, 2025 at 11:56=E2=80=AFAM Daniel Kiper &lt=
;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; wrote:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">On Fri, May 16, 2025 at 08:26:44PM =
-0500, Andrew Hamilton wrote:<br>
&gt; 1. Correct ntfs_test test failures around attempting to validate attri=
bute list entries as attributes. The NTFS code uses common logic in some pl=
aces to parse both attributes and attribute_lists which complicates validat=
ion.<br>
&gt; 2. Correct ntfs_test test failures around attempting to validate attri=
bute run list values. The calculation was incorrect for the &#39;curr&#39; =
variable.<br>
<br>
Please split this patch into 2. Each patch should do one logical thing<br>
and have proper description of a problem and fix. And please wrap lines<br>
in the commit message at around 80 characters.<br>
<br>
Similar comment applies to the other patches.<br>
<br>
&gt; Fixes: 067b6d225d482280abad03944f04e30abcbdafa1<br>
<br>
Fixes: 067b6d225 (fs/ntfs: Implement attribute verification)<br>
<br>
Daniel<br>
</blockquote></div></div>

--000000000000a861a806358025dd--


--===============3878131865053726480==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3878131865053726480==--

