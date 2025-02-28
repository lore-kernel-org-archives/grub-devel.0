Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3249C282C5
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 22:18:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to8g7-0003d2-6U; Fri, 28 Feb 2025 17:17:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1to8fk-0003bX-PM
 for grub-devel@gnu.org; Fri, 28 Feb 2025 17:17:38 -0500
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1to8fh-000052-1r
 for grub-devel@gnu.org; Fri, 28 Feb 2025 17:17:32 -0500
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-30b83290b7bso29233661fa.1
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 14:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740781045; x=1741385845; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=HPDkWPpAkT2fL2PK8SvaVlGpwsuy/BuiFwEj5y/4JSY=;
 b=J8nXbQJTZdxk0xNYXkhL3HwlxYL53xU/O7jN1emgtD0bZ6xi2dhSoXFvQc/R31coox
 CqB9XFPLrJUL4mFI2RRft9F1R3GePiFuJH7v/pwxNZ9ArtpQPNiqf/8cGGMrIvAyChDq
 Tq42vSZ/yRldTMwGPC96hL90ZUrl0eMnsl0USYYOz9LsoC4C/wUv6UFDvnDjCaoM1hW0
 3+4wQdXrnWD6zPMu5sm3nh4g2zn5Yt8lZBI4Hx372j2HxiSFkVG1mxdKlk+fcX2cChBI
 L0SQJI2+Rp4w0oF9FnMXmqaJu10vHMDeOvOS5v1TSWPqmGjIB+luaQBSEnUeJiueI394
 RpWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740781045; x=1741385845;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=HPDkWPpAkT2fL2PK8SvaVlGpwsuy/BuiFwEj5y/4JSY=;
 b=ezng+rt1XbbOtKnNDCSqMKaeHSLnT6JlT+xvmHXPlxo1x2bnk2jKd3hx/CygSCUxiZ
 qv8Qm8n8J7gcMAO/ePytsyr575+VEQilMyRsvffE15ysPwt6IUlGy+8vE4X99/Kg7fq2
 Ya42yyTU89ipfwNAK0t8N7LNRljfsCUpq8WEowdqivRD888RfiNzKYNsb7nyJFVzvQCa
 UZpAHTdjWSZWuDz6gdfgXDGS8EK47n+RtTiG7U/fXpFBSEx38fFdVZiC/ImeP+kMbfrx
 bmz9wFlaSB35ef5P842FJ3Gf/Qf/EfCR69u7u8Jp3kBEy052oyna/8mSv7hqQAUFLmrO
 hoeA==
X-Gm-Message-State: AOJu0YzpyFNTLT0dHiUna1d7Mt4ZNCljjcXG3+gN6S/9qta8jiSvTN5S
 GFvMnYppUPil3mRVgUfzKQvxkeoMaLF04bqUvxGk1p1dAQcCM4HtshwayyvzzoVLbayL2BXeZjP
 K277+y0BA6/Htixh6Qmut6DD8tBnt2w==
X-Gm-Gg: ASbGnct5utRHnPY28by9uNUc/Hph9EXSX2GHRmMb/2gG2kIFi2hWxeUSA1QCwXlD6e3
 J1qjsQHYOhlgILuoV9MhwZgBQC4xPD70a1M1Sk+Yv9GhTerDUmfm1Ollx2war33PnZPH9p2PRAA
 AZy+Alye9jYEOQ8BYOrzh4o7zwrQ==
X-Google-Smtp-Source: AGHT+IF845QHsoA8HkFZ4OQJkn9ioQ4sNPmKw2FhRYUb+pKyOaJpcQa9iihIwIUaOX4WACSchZtNLllbczWwEJHuvVc=
X-Received: by 2002:a2e:801a:0:b0:30b:a4f6:bb78 with SMTP id
 38308e7fff4ca-30ba4f6c263mr1105851fa.35.1740781045164; Fri, 28 Feb 2025
 14:17:25 -0800 (PST)
MIME-Version: 1.0
References: <20250228130739.84606-2-b@horn.uk>
In-Reply-To: <20250228130739.84606-2-b@horn.uk>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 1 Mar 2025 01:17:15 +0300
X-Gm-Features: AQ5f1JpvOCK7NUYDLa9NgMkMYidA3pNo_njIgUXNTzH_lE4bDOJ3Hn3IrizjUJ4
Message-ID: <CAEaD8JOed3Sr2_MQAhnoWkHLFao-y8UyVBc8WK-WzA1F8Kvpaw@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs: Check at->attr_cur after calling next_attribute()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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
Content-Type: multipart/mixed; boundary="===============6801664231851466281=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6801664231851466281==
Content-Type: multipart/alternative; boundary="000000000000d43352062f3b2b41"

--000000000000d43352062f3b2b41
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Why do you remove boundary check? Maybe it's better to add the second
boundary check from below

Le ven. 28 f=C3=A9vr. 2025, 16:11, B Horn <b@horn.uk> a =C3=A9crit :

> On some NTFS volumes GRUB would enter an infinite loop when
> next_attribute() returned NULL, which can happen in normal cases when
> the end of the attribute list is reached.
> This would trigger a NULL deref, but as the null page is mapped on the
> majority of firmware, an infinite loop would occur as the while loop
> didn't make any progress.
>
> Fixing this by verifying the value of at->attr_cur on the next iteration
> of the loop, after it has been set to the result of next_attribute().
> Also removing the redundant check against mft_end as the
> next_attribute() should handle that now.
> A pointer to the end of the buffer is stored in at->end, which is
> initialized the same way as mft_end was.
>
> Fixes: https://savannah.gnu.org/bugs/index.php?66855
>
> Reported-by: Andreas Klauer <andreas.klauer@metamorpher.de>
> Signed-off-by: B Horn <b@horn.uk>
> ---
>  grub-core/fs/ntfs.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
>
> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> index 960833a34..77531e627 100644
> --- a/grub-core/fs/ntfs.c
> +++ b/grub-core/fs/ntfs.c
> @@ -311,8 +311,6 @@ free_attr (struct grub_ntfs_attr *at)
>  static grub_uint8_t *
>  find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr)
>  {
> -  grub_uint8_t *mft_end;
> -
>    if (at->flags & GRUB_NTFS_AF_ALST)
>      {
>      retry:
> @@ -386,8 +384,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
>        return NULL;
>      }
>    at->attr_cur =3D at->attr_nxt;
> -  mft_end =3D at->mft->buf + (at->mft->data->mft_size << GRUB_NTFS_BLK_S=
HR);
> -  while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
> +  while (at->attr_cur && *at->attr_cur !=3D 0xFF)
>      {
>        at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
>        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
> --
> 2.48.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d43352062f3b2b41
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Why do you remove boundary check? Maybe it&#39;s better t=
o add the second boundary check from below</div><br><div class=3D"gmail_quo=
te gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 28 =
f=C3=A9vr. 2025, 16:11, B Horn &lt;<a href=3D"mailto:b@horn.uk">b@horn.uk</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On some =
NTFS volumes GRUB would enter an infinite loop when<br>
next_attribute() returned NULL, which can happen in normal cases when<br>
the end of the attribute list is reached.<br>
This would trigger a NULL deref, but as the null page is mapped on the<br>
majority of firmware, an infinite loop would occur as the while loop<br>
didn&#39;t make any progress.<br>
<br>
Fixing this by verifying the value of at-&gt;attr_cur on the next iteration=
<br>
of the loop, after it has been set to the result of next_attribute().<br>
Also removing the redundant check against mft_end as the<br>
next_attribute() should handle that now.<br>
A pointer to the end of the buffer is stored in at-&gt;end, which is<br>
initialized the same way as mft_end was.<br>
<br>
Fixes: <a href=3D"https://savannah.gnu.org/bugs/index.php?66855" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/index.p=
hp?66855</a><br>
<br>
Reported-by: Andreas Klauer &lt;<a href=3D"mailto:andreas.klauer@metamorphe=
r.de" target=3D"_blank" rel=3D"noreferrer">andreas.klauer@metamorpher.de</a=
>&gt;<br>
Signed-off-by: B Horn &lt;<a href=3D"mailto:b@horn.uk" target=3D"_blank" re=
l=3D"noreferrer">b@horn.uk</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/ntfs.c | 5 +----<br>
=C2=A01 file changed, 1 insertion(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
index 960833a34..77531e627 100644<br>
--- a/grub-core/fs/ntfs.c<br>
+++ b/grub-core/fs/ntfs.c<br>
@@ -311,8 +311,6 @@ free_attr (struct grub_ntfs_attr *at)<br>
=C2=A0static grub_uint8_t *<br>
=C2=A0find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr)<br>
=C2=A0{<br>
-=C2=A0 grub_uint8_t *mft_end;<br>
-<br>
=C2=A0 =C2=A0if (at-&gt;flags &amp; GRUB_NTFS_AF_ALST)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0retry:<br>
@@ -386,8 +384,7 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr=
)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0at-&gt;attr_cur =3D at-&gt;attr_nxt;<br>
-=C2=A0 mft_end =3D at-&gt;mft-&gt;buf + (at-&gt;mft-&gt;data-&gt;mft_size =
&lt;&lt; GRUB_NTFS_BLK_SHR);<br>
-=C2=A0 while (at-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cur !=
=3D 0xFF)<br>
+=C2=A0 while (at-&gt;attr_cur &amp;&amp; *at-&gt;attr_cur !=3D 0xFF)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt;attr_=
cur, at-&gt;end);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*at-&gt;attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBU=
TE_LIST)<br>
-- <br>
2.48.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000d43352062f3b2b41--


--===============6801664231851466281==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6801664231851466281==--

