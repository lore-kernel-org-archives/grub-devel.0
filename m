Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5689C52D7D
	for <grub-devel@archiver.kernel.org>; Sat, 17 Aug 2024 14:02:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfJzl-0003W1-Fl; Sat, 17 Aug 2024 10:01:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sfJzJ-0003Sm-D9
 for grub-devel@gnu.org; Sat, 17 Aug 2024 10:01:05 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sfJzC-0000Uq-9P
 for grub-devel@gnu.org; Sat, 17 Aug 2024 10:00:58 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2f0dfdc9e16so33758821fa.2
 for <grub-devel@gnu.org>; Sat, 17 Aug 2024 07:00:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723903247; x=1724508047; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wL3w4W8BLoOk+DdHPU6NnELGSQKhjhYNqGNgGiPmDxE=;
 b=OGX9FCQgo0YDa4T0t6CyM+BatEuDT+pFkUsYAasKQOjn5CguaiDkfwkW4UaNMXa9Ri
 0hpHoAB9hx0IL56yrxsqEdAFv4l9uWr5Q+/H/NsMsMYVh+z2uyIHmVgwAfkd7B91Q6D+
 /beEE90J1CuBBcIM7eiVYFxW56laaUyQgi4HKqcg5mEMfy1iIKBEKrBFVf3ZISK57EJv
 /i7ZtQh2Z8tTfaF8yDPxTckL/EDNmT4G/hKKgWUfjTq8O87s8cvg/Ex8VeektHEfcyVQ
 c9sTtr5Ssiv3stmWL5kq9VK6sdOY9HLw5ViJuvA1OkokT6kNnjgwcOfnqRx5iu8oe95B
 9ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723903247; x=1724508047;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wL3w4W8BLoOk+DdHPU6NnELGSQKhjhYNqGNgGiPmDxE=;
 b=r/ohSjGayVlXsXLhRvlnhxWxiAf9HKPc3qnCcGLUqDXebMMiSySLeXzd40Dsr8QgVv
 OaN21omisz2+4t0npqrqWLG7wB83jazwW55xstqtfWKreCROHEGESZEnflW6uWU+Egxd
 vnV3vZGG/5i7IkbpQB0qixYrCjXwEkQmqAZdNGUH16eA997xfzYytFkQr7d/FSbgB+yT
 oC/p4FGOFx+AZSk82pFdmcnqe5eYifirVSnPlhihYjak90QGWxpOXJzvncA0eNyE1EKX
 8nQtd6ItYWtVtioQeGbyntfTD+Uqt0U/ZGoDwDTtrnLYGIJMXOWDslI5lqiRd1TIVMF2
 gcaA==
X-Gm-Message-State: AOJu0YwcvCgkIcnyveK4I2hl/4/mkXVSTNW5lR5x7ccoTgNdOFtefnZE
 X9CjlUYo7/Jf0xTiGXPSVtygq7UJBUKCtQQvhOwXNPzthEWjNYvsI3c2byb9hzwgsyQ6CS0xjnP
 NpUPDRHKKXWoQ3wKbAUtYKquSHE7zM64rIi8=
X-Google-Smtp-Source: AGHT+IFX3g/HJDGipoGiEfoxSXdG+adi6DMmeA90TAm6ANV31ARWBADPmPpNyqlk9p3NS2TQR+/RgltOT4CBFL6jKPU=
X-Received: by 2002:a2e:bea0:0:b0:2ef:2fcc:c9fb with SMTP id
 38308e7fff4ca-2f3c8f258f0mr18741201fa.36.1723903247050; Sat, 17 Aug 2024
 07:00:47 -0700 (PDT)
MIME-Version: 1.0
References: <CA+04=Db6cMxz-Rt01=pgSSD6XN+FUWdnOqT18qhFOi+R9NLpWw@mail.gmail.com>
In-Reply-To: <CA+04=Db6cMxz-Rt01=pgSSD6XN+FUWdnOqT18qhFOi+R9NLpWw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 17 Aug 2024 17:00:37 +0300
Message-ID: <CAEaD8JPQ-=VD5qE0rATO6c0uPXqoJ=c1kV6SG5drZa6LNfb7KQ@mail.gmail.com>
Subject: Re: Feedback Request: Bug #63894 (2038 issue) Proposed Change
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============8921858909146458362=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8921858909146458362==
Content-Type: multipart/alternative; boundary="000000000000aaefdb061fe1809d"

--000000000000aaefdb061fe1809d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

No, it's license-incompatible. Please don't use that code.

Le sam. 17 ao=C3=BBt 2024, 16:44, Andrew Hamilton <adhamilt@gmail.com> a =
=C3=A9crit :

> Hello,
>
> I'm thinking to try to address bug 63894 (grub_datetime2unixtime()
> still has the year 2038 problem):
> https://savannah.gnu.org/bugs/?63894
>
> I confirmed the issue is still partially present in
> include/grub/datetime.h... the following checks are still present and
> the issue mentioned local variable limitations are also still an
> issue:
>
> grub_datetime2unixtime (const struct grub_datetime *datetime, grub_int64_=
t
> *nix)
> {
>   grub_int32_t ret;
> ...
>   if (datetime->year > 2038 || datetime->year < 1901)
>     return 0;
> ...
>
> Simply changing the locals to 64-bit and removing the 2038 limit does
> not completely solve the issue, at some point past 2038 the result of
> this algorithm produces incorrect results.
>
> To completely solve the issue, I wanted to use the algorithm
> implemented by the Linux kernel in mktime64 (time.c around line 449):
>
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/k=
ernel/time/time.c?h=3Dv6.11-rc3
>
> Would it be acceptable to base the GRUB implementation on the Linux
> Kernel algorithm above?
>
> Thanks,
> Andrew
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000aaefdb061fe1809d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">No, it&#39;s license-incompatible. Please don&#39;t use t=
hat code.</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gma=
il_attr">Le sam. 17 ao=C3=BBt 2024, 16:44, Andrew Hamilton &lt;<a href=3D"m=
ailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">Hello,<br>
<br>
I&#39;m thinking to try to address bug 63894 (grub_datetime2unixtime()<br>
still has the year 2038 problem):<br>
<a href=3D"https://savannah.gnu.org/bugs/?63894" rel=3D"noreferrer noreferr=
er" target=3D"_blank">https://savannah.gnu.org/bugs/?63894</a><br>
<br>
I confirmed the issue is still partially present in<br>
include/grub/datetime.h... the following checks are still present and<br>
the issue mentioned local variable limitations are also still an<br>
issue:<br>
<br>
grub_datetime2unixtime (const struct grub_datetime *datetime, grub_int64_t =
*nix)<br>
{<br>
=C2=A0 grub_int32_t ret;<br>
...<br>
=C2=A0 if (datetime-&gt;year &gt; 2038 || datetime-&gt;year &lt; 1901)<br>
=C2=A0 =C2=A0 return 0;<br>
...<br>
<br>
Simply changing the locals to 64-bit and removing the 2038 limit does<br>
not completely solve the issue, at some point past 2038 the result of<br>
this algorithm produces incorrect results.<br>
<br>
To completely solve the issue, I wanted to use the algorithm<br>
implemented by the Linux kernel in mktime64 (time.c around line 449):<br>
<a href=3D"https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.g=
it/tree/kernel/time/time.c?h=3Dv6.11-rc3" rel=3D"noreferrer noreferrer" tar=
get=3D"_blank">https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/lin=
ux.git/tree/kernel/time/time.c?h=3Dv6.11-rc3</a><br>
<br>
Would it be acceptable to base the GRUB implementation on the Linux<br>
Kernel algorithm above?<br>
<br>
Thanks,<br>
Andrew<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000aaefdb061fe1809d--


--===============8921858909146458362==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8921858909146458362==--

