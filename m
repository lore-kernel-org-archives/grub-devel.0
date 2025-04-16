Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 40E84C369C7
	for <grub-devel@archiver.kernel.org>; Wed, 16 Apr 2025 21:09:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5A0b-0008Kx-7f; Wed, 16 Apr 2025 17:09:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5A0V-0008KV-7t
 for grub-devel@gnu.org; Wed, 16 Apr 2025 17:09:19 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5A0T-0004mi-LG
 for grub-devel@gnu.org; Wed, 16 Apr 2025 17:09:19 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-30c461a45f8so731561fa.1
 for <grub-devel@gnu.org>; Wed, 16 Apr 2025 14:09:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744837753; x=1745442553; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GVta3cp/bpcqwS+tghD/P/t1EVBZIr24MHq2XKgmLqI=;
 b=lfAqVblPVzo6NVC/WEr+m20ppAsIq5uEHSw3dEoIYCJGtS3X1b5fNYCRXWI/8QyU2a
 mHgzPNZUBRy1HUMMlqObvwzfv5QL8GrMDZgfKyGYCbaVJhNruq1xC0C3XeGCrc3VUY1y
 FQi7XGhArK1WnltYa7inlxF/CrbJnBVVTN3aEM/A+01R/cj6GTCWnylPUULeNyJlIrvl
 F0IEyIP5lzrbKyFjdZW8P+305f4v0IJhExMDs3VmYmHl22IjrJJ4RIfdLLizBIHsFwPc
 jjSw2jnXlooR1LFz4dlrJIDsH/oHx1V6tmQSqmuPHaQE0jyvAWcP9aCQckyDqxQ8AGN0
 Qm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744837753; x=1745442553;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=GVta3cp/bpcqwS+tghD/P/t1EVBZIr24MHq2XKgmLqI=;
 b=tnlWv3Ob1sbGBkFYypoDzd4Se6eER/8YdLoMcg9egPMJjP0YilI+HSQQ+8QwF/Lbfh
 eI198WJ+auvK0yuPGZpk1t2kjNV9pF8I+s4RaDxU7w93rENgd22NcKc/wb+kZrk1bQdF
 ETrOa+Ht3SXSiOkVlJerYIjlVIY9ewq9ggWbnE8qkREUD0ExFdIceCJOT6osSr/C+FZK
 YNpEOFLqd8MGrZq63MrpVo5x5fLZynbans9fo4geFzyVRXhAiljXeWIhF/kGHOi7zhfB
 INZMEqNqN5C9TkudSwlTrIRPG+3zmSWnftD0Vwme8QfxCHhnERiR3cFgXGcTr4ifiwRM
 yqRg==
X-Gm-Message-State: AOJu0YyVUkAi2PC+/1iGJHL89DrmOHj+aHVrWP73DalYwnMqojmcG4kn
 BL56JrRIXiYAoMq6guOWgutFwhZmNWxNaRRzoVA3ouVF28hx7ZDeyDQT6U4YHATezAg5tvu8aoh
 YSBPfd3/eKXGp+5C3GpFCr9YIVeXC1MsE
X-Gm-Gg: ASbGnctC4BtoInUDtPICQgcA8Sz7Yu0tFG+7c6UhbpFeaFWO4vgQ+0U1mS7BrpCO+Mu
 I4AuALAT0w3xgL2cwXkd1B9HOqsMSkV/yuun96dIja5gklbPbWIR4nUKETXnn9YimckwhwnAyKo
 4DphdRQADBawkRqID1hR+uqvlpI+5+Vb5N0Q==
X-Google-Smtp-Source: AGHT+IH+sjGxTQnmTTLk5b6LLIOpq1Y5ugsXUkX32YSUZipUSZBUICw4L5ASEZBwi0H6KmxwKlz5Spk7axEOgVDWAJo=
X-Received: by 2002:a05:651c:1506:b0:30d:e104:b67c with SMTP id
 38308e7fff4ca-3107f73ab32mr12457751fa.39.1744837752850; Wed, 16 Apr 2025
 14:09:12 -0700 (PDT)
MIME-Version: 1.0
References: <20250416195914.3936384-1-paymon@encs.concordia.ca>
 <CAEaD8JOdCPmcND+uLENgKdRETddkchgUn5rQfPtsWuwYV_xEWQ@mail.gmail.com>
 <7k6z7ibdia6hcb5xckg4hkfxxqfqdeokkxg7vekhcs3ilmbghy@erx5dseo7ift>
In-Reply-To: <7k6z7ibdia6hcb5xckg4hkfxxqfqdeokkxg7vekhcs3ilmbghy@erx5dseo7ift>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 17 Apr 2025 00:09:00 +0300
X-Gm-Features: ATxdqUEdJZaUM4GVukm9ZpL7utv9UImOBgy2WVd96Hw1qJuqgSSnEw0nDK3gw3I
Message-ID: <CAEaD8JPy5v2ARL8QQtiswF98PcO8SvgoPkHs5LdzQLzgbUaHiw@mail.gmail.com>
Subject: Re: [PATCH] efi/mm: relax memory type request we're asking for from
 allocate_pages()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_XBL=0.375,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============5469369624698420749=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5469369624698420749==
Content-Type: multipart/alternative; boundary="000000000000730dea0632ebb2cf"

--000000000000730dea0632ebb2cf
Content-Type: text/plain; charset="UTF-8"

>
>
> > If so I see a solution in having a code that would check paging table and
> > then decide on maximum usable memory
>
> any other arch doing this that i can imitate?
>
None currently. It could look like something along the lines:
* Allocate pages
* Check that they are mapped properly
* If not, add missing pagetable entries.


> --
>
>                Paymon
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000730dea0632ebb2cf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote gmail_quote_container"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex"><br>
&gt; If so I see a solution in having a code that would check paging table =
and<br>
&gt; then decide on maximum usable memory<br>
<br>
any other arch doing this that i can imitate?<br></blockquote></div></div><=
div dir=3D"auto">None currently. It could look like something along the lin=
es:</div><div dir=3D"auto">* Allocate pages</div><div dir=3D"auto">* Check =
that they are mapped properly</div><div dir=3D"auto">* If not, add missing =
pagetable entries.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div =
class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
-- <br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Paymon<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000730dea0632ebb2cf--


--===============5469369624698420749==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5469369624698420749==--

