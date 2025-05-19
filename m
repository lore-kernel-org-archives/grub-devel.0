Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28D48C2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 18:17:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH53F-0001pE-HR; Mon, 19 May 2025 14:17:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uH53A-0001p0-UP
 for grub-devel@gnu.org; Mon, 19 May 2025 14:17:20 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uH538-0008Ma-LQ
 for grub-devel@gnu.org; Mon, 19 May 2025 14:17:20 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-30db1bc464dso44623521fa.0
 for <grub-devel@gnu.org>; Mon, 19 May 2025 11:17:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747678635; x=1748283435; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=74T1zuTYNZx1mMWeihNXHMTdVTh8aUgcG+koBqikO4Y=;
 b=PrraS/50f7M8FL9emt9PmBxwN/hTbsRLPg6J66wM0iigyrINMhyw3hBQV8zdmoAK8Q
 i7iaRMbPokZ5nc7jkkWy39d0Nw6A/keGY5m7zJmNaGbkm0gyTMYUaJmfXUqWtnkkHude
 Bc0cY4GThgitd9qQd+WreXHKVEI3/yTWVlu5g9v8Hozku82OtdHrJ4O5aMGEmb5jsRmt
 JwCF6cP5mpnKG5uOMvjS0QTaLkT5pXQHm8UJgMzfCxvKKaOhbflck5Y2a1kzcrL87fTM
 Lx0e/XfGdMSpG+3mxz301ICEcha3f4O8Jfi88CcNiwWO6uZQg5ax2+5M0g9KPlRCX9pn
 n6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747678635; x=1748283435;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=74T1zuTYNZx1mMWeihNXHMTdVTh8aUgcG+koBqikO4Y=;
 b=H+ABKHzqmTHRGTMhAnXOaYayZwrMaPmOFZsunRUF3s08f3Yy2Rf5jFi1hmPa43ZI3F
 JyOL8BHsa+FE3W6mXtQAFhgb/lpobzOSoHhr+ArE7MnG2NaDqHffAtNSDY2NsORGOv2D
 C8Uq/MZGGjXizOlTEmzerX7L82+B8jYW1q+NL7E7TQ6G7TFy+wAPMIR6aJuMo5LDQIfC
 wLXTjxnjKOrD3mCoxwy7ciJuGMKJL5ni7N2moGYmHYRXVXHSZrlBkGb+apsQxfIaS2BI
 jUKleXATR1g9eEzYMu03KRoNQYsRbl+GFWMFGsNFZQXGgchLKHRffUlk5O2Gop8E+rsK
 kqUQ==
X-Gm-Message-State: AOJu0YzJbhGEgUP+W3NpfLgPqIMqZVyVm+s/AttI6wG9ExTCJIvt9Z9/
 yYmn7ucilsq5PsWqiruDjEYrN2XqyIzn0Ez8LKj8hvnmmB6/gJFqwrM1sxdEqxjvLPFDDK1Ea7o
 MVdq4H2D0TXFtEgkQyhtyUAv4tPDp0LPBlNX7
X-Gm-Gg: ASbGncsUJOzMZ2JjD0vV8/aH4jyc4Bl6kGbwtpTDZFR/8/qOjCxB6i+0oejMISX6Ut2
 2yS93kzrVHEk0dhXjBmaltOolVQcJUIGM2XbBUVy2ckc11Gurw8s3k/uGYDOD9WeovT77pb0Oa6
 1h7LfzmEaYwVSEqYGBVUG1wi7Kozx2oz/2WA==
X-Google-Smtp-Source: AGHT+IGegxl87dkf4cTXtkHL0FV1NktLJwFXY7WyUU7e8/DO33MuVTKToXZpltH07Ettp1xOPKBHz42iz0iNfp9t8yk=
X-Received: by 2002:a2e:b88e:0:b0:30d:e104:b795 with SMTP id
 38308e7fff4ca-328077d4cf2mr46510181fa.39.1747678635082; Mon, 19 May 2025
 11:17:15 -0700 (PDT)
MIME-Version: 1.0
References: <20250518075121.76584-1-yesshedi@gmail.com>
 <20250518075121.76584-2-yesshedi@gmail.com>
In-Reply-To: <20250518075121.76584-2-yesshedi@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 19 May 2025 21:17:05 +0300
X-Gm-Features: AX0GCFtymex_dEPBQXvnLXYzTGcSTFBYoqZhutvCVxc2_rSd67AN6KEskCumyJY
Message-ID: <CAEaD8JMpv1p3Ewu=KHsEvdo_UBpcTdA0693Z0fETQ83cmEod4g@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] envblk: ignore empty new lines while parsing env
 files
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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
Content-Type: multipart/mixed; boundary="===============2698934415553568234=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2698934415553568234==
Content-Type: multipart/alternative; boundary="00000000000039c62506358124f7"

--00000000000039c62506358124f7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Are those empty lines result of manual editing of envblk? You should not do
this

Regards

Le dim. 18 mai 2025, 11:01, Shreenidhi Shedi <yesshedi@gmail.com> a =C3=A9c=
rit :

> From: Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
>
> Environment files may contain empty lines, which should be
> ignored during parsing. Currently, these lines are not skipped and
> resulting in incorrect behavior. This patch adds a check to skip empty
> lines along with those starting with `#'.
>
> Signed-off-by: Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
> Reviewed-by: Alexey Makhalov  <alexey.makhalov@broadcom.com>
> ---
>  grub-core/lib/envblk.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/lib/envblk.c b/grub-core/lib/envblk.c
> index 2e4e78b13..f08dabaad 100644
> --- a/grub-core/lib/envblk.c
> +++ b/grub-core/lib/envblk.c
> @@ -235,7 +235,7 @@ grub_envblk_iterate (grub_envblk_t envblk,
>
>    while (p < pend)
>      {
> -      if (*p !=3D '#')
> +      if (*p !=3D '#' && *p !=3D '\n')
>          {
>            char *name;
>            char *value;
> --
> 2.49.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000039c62506358124f7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto"><div>Are those empty lines result of ma=
nual editing of envblk? You should not do this</div><div><br></div><div dat=
a-smartmail=3D"gmail_signature">Regards</div></div><br><div class=3D"gmail_=
quote"><div dir=3D"ltr" class=3D"gmail_attr">Le dim. 18 mai 2025, 11:01, Sh=
reenidhi Shedi &lt;<a href=3D"mailto:yesshedi@gmail.com" target=3D"_blank" =
rel=3D"noreferrer">yesshedi@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">From: Shreenidhi Shedi &lt;<a href=3D"mailto=
:shreenidhi.shedi@broadcom.com" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">shreenidhi.shedi@broadcom.com</a>&gt;<br>
<br>
Environment files may contain empty lines, which should be<br>
ignored during parsing. Currently, these lines are not skipped and<br>
resulting in incorrect behavior. This patch adds a check to skip empty<br>
lines along with those starting with `#&#39;.<br>
<br>
Signed-off-by: Shreenidhi Shedi &lt;<a href=3D"mailto:shreenidhi.shedi@broa=
dcom.com" rel=3D"noreferrer noreferrer" target=3D"_blank">shreenidhi.shedi@=
broadcom.com</a>&gt;<br>
Reviewed-by: Alexey Makhalov=C2=A0 &lt;<a href=3D"mailto:alexey.makhalov@br=
oadcom.com" rel=3D"noreferrer noreferrer" target=3D"_blank">alexey.makhalov=
@broadcom.com</a>&gt;<br>
---<br>
=C2=A0grub-core/lib/envblk.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/lib/envblk.c b/grub-core/lib/envblk.c<br>
index 2e4e78b13..f08dabaad 100644<br>
--- a/grub-core/lib/envblk.c<br>
+++ b/grub-core/lib/envblk.c<br>
@@ -235,7 +235,7 @@ grub_envblk_iterate (grub_envblk_t envblk,<br>
<br>
=C2=A0 =C2=A0while (p &lt; pend)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 if (*p !=3D &#39;#&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 if (*p !=3D &#39;#&#39; &amp;&amp; *p !=3D &#39;\n&#3=
9;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *name;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *value;<br>
--<br>
2.49.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div>

--00000000000039c62506358124f7--


--===============2698934415553568234==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2698934415553568234==--

