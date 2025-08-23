Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDB2ACA0EE4
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 09:15:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upkKj-00004q-1B; Sat, 23 Aug 2025 05:14:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upkKh-0008S0-2r
 for grub-devel@gnu.org; Sat, 23 Aug 2025 05:14:43 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upkKe-0006PM-S1
 for grub-devel@gnu.org; Sat, 23 Aug 2025 05:14:42 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-333f8d1ecffso21404421fa.0
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 02:14:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755940474; x=1756545274; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=XWDYpwy8FVhVGca3/1BBahW8VLaQl4/NaE3LKgPonto=;
 b=cqPAGOsNy7yvahCUa0vu8GuMptZIglTyQmgfXae4p1cT7yBOYkaS7vNEMSSwRuXcBw
 Cpj+EDh+FbEGH81alj8oLPZRMWYlHGHNVnO7YccreIj7sbEF6iU3GkFs1a7qkv5lyzsG
 HT1vIFB2Igu2bfE9UcuaGbjQgA67BQWE0QgE+gJqTpzQhSSWxLlH9TEG+K4Yt5VQHA1c
 9Fdyk2Fhz+oGJwPoGoKEjhgU4qpkK4Pf3r/2WgwVYrNzdtP2/uPN55qYRjQAY153gfKu
 lZrIk7GHQ+jEhWd2wA/5hPLnq05ownUd4q5mMnQgbjC3wKAp12DTLWkWI4bTuaSJX6is
 6Dfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755940474; x=1756545274;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=XWDYpwy8FVhVGca3/1BBahW8VLaQl4/NaE3LKgPonto=;
 b=UJtEwgtL7joRNAOZfvI3gB7+ukPmhVkjrscqTKxBGWlnp1NMmqTmtxMsd6yIf+ORiB
 qgOdpTVVw5NdcqstLYXagrCr0UcV88HC49JEcqsbdYL5mfoaBUL7rqSN11pPhezAHIGe
 Rvr5YPMJ8smo1bEeKv4GZcm9k3AHDB80ufQ/rRSuatQUfDkERHmjbxmop4H7iGkFkZ5G
 WEZZ7bMA3lyB06yG657TEZy4vFHPLjFqp+sV4PayTJ3IMBeUF+XmRPRUu7fbjK0qZ6SK
 XYFCoMXQDaw4ERA6uUje9V16VjoZkMxBRIE6YJ+9e0T4Jj8rZ7HLdpRGhuh9vhIlE8yD
 ol0g==
X-Gm-Message-State: AOJu0YxtUAdMhh1hB3sSsOcWpp0Zv4AsYcre/OMMv1Lr4cI5viDq6gSZ
 T3hBHWp1SV7eG2LKKMVeidNx+OINxm9a9fV3tSGx9bFis8yzzgKXS4rpg8frb7GoHYdxXQLkm6a
 dCcV64ZS9HxjsAk4aZDUJA3rkFWyS6eB3qIOF
X-Gm-Gg: ASbGncuplx0YGw4/ZmnBnAf85bcHr9duG3EQp18/mg8fJ3YMejaDGTzB8tIBYDK3F4U
 yC3XrtW6Y6CR2Rk0Yn+S7IaxcXP9XQK6fiut+VjOUCAOP0o3vjGt9acxMp6USLGU6nxoRWwSYOR
 WjinEnRXYCjW+OEcIbyJawhj+/ndneUX/VI11ieMDoroSwwmXcLDMPNo86QAiM+6+XKcPHrXqiY
 YZ4/pA=
X-Google-Smtp-Source: AGHT+IE+OirAIcYRJWwLoTmSruNOHTBy3D+KLr9Gr9Y8wQ/AvWUwSFMMzaZprnbLwfSdytyLnb+W1PHP6oDcm2vN2do=
X-Received: by 2002:a05:651c:b0e:b0:30b:d17b:26aa with SMTP id
 38308e7fff4ca-33650e3a985mr13057111fa.2.1755940474177; Sat, 23 Aug 2025
 02:14:34 -0700 (PDT)
MIME-Version: 1.0
References: <20250823034317.1509-1-adhamilt@gmail.com>
 <20250823034317.1509-2-adhamilt@gmail.com>
In-Reply-To: <20250823034317.1509-2-adhamilt@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 23 Aug 2025 12:14:22 +0300
X-Gm-Features: Ac12FXywNXJ6RESCDHgxYBCiqTndv9QdBfCrr2aUpbl5EM6kNzCmmBJrkyhYd4E
Message-ID: <CAEaD8JMzeWqFTQaJwZn8EnQbrg5nyW0SRacUzKsr3C1UYCbfDw@mail.gmail.com>
Subject: Re: [PATCH 1/1] po: Update Translations to Build with Gettext 0.26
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
Content-Type: multipart/mixed; boundary="===============6696927143641381511=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6696927143641381511==
Content-Type: multipart/alternative; boundary="00000000000035cd38063d04c081"

--00000000000035cd38063d04c081
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good. Reviewed-by: Vladimir Serbinenko phcoder@gmail.com

Regards
Vladimir 'phcoder' Serbinenko

Le sam. 23 ao=C3=BBt 2025, 06:44, Andrew Hamilton <adhamilt@gmail.com> a =
=C3=A9crit :

> Gettext 0.26 validates format strings. In some cases before
> the GRUB build process was converting newlines sequences (\n)
> to (\<translated character>) which is invalid. Update the impacted
> language SED script files to ensure newlines use the correct escape
> sequence.
>
> This avoids build errors such as:
> de@hebrew.po:8192: 'msgstr' is not a valid Shell printf format string,
> unlike 'msgid'. Reason: This escape sequence is invalid.
>
> Fixes: https://savannah.gnu.org/bugs/?67353
>
> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> ---
>  po/arabic.sed   | 2 ++
>  po/cyrillic.sed | 2 ++
>  po/greek.sed    | 2 ++
>  po/hebrew.sed   | 2 ++
>  4 files changed, 8 insertions(+)
>
> diff --git a/po/arabic.sed b/po/arabic.sed
> index 3fbee7248..50bede0f8 100644
> --- a/po/arabic.sed
> +++ b/po/arabic.sed
> @@ -81,3 +81,5 @@ s,%\([0-9]*\)=D8=B2=D9=88,%\1zu,g
>  s,%\([0-9]*\)=D9=83=D8=B3,%\1x,g
>  s,%\([0-9]*\)=D9=84=D9=83=D8=B3,%\1lx,g
>  s,%\([0-9]*\)=D9=84=D9=84=D9=83=D8=B3,%\1llx,g
> +
> +s,\\=D9=86,\\n,g
> diff --git a/po/cyrillic.sed b/po/cyrillic.sed
> index 472f09529..d3db38838 100644
> --- a/po/cyrillic.sed
> +++ b/po/cyrillic.sed
> @@ -104,3 +104,5 @@ s,%\([0-9]*\)=D0=B7=D1=83,%\1zu,g
>  s,%\([0-9]*\)=D1=AF,%\1x,g
>  s,%\([0-9]*\)=D0=BB=D1=AF,%\1lx,g
>  s,%\([0-9]*\)=D0=BB=D0=BB=D1=AF,%\1llx,g
> +
> +s,\\=D0=BD,\\n,g
> diff --git a/po/greek.sed b/po/greek.sed
> index 0e81625fb..1ace5fcd2 100644
> --- a/po/greek.sed
> +++ b/po/greek.sed
> @@ -106,3 +106,5 @@ s,%\([0-9]*\)=CE=B6=CF=85,%\1zu,g
>  s,%\([0-9]*\)=CE=BE,%\1x,g
>  s,%\([0-9]*\)=CE=BB=CE=BE,%\1lx,g
>  s,%\([0-9]*\)=CE=BB=CE=BB=CE=BE,%\1llx,g
> +
> +s,\\=CE=BD,\\n,g
> diff --git a/po/hebrew.sed b/po/hebrew.sed
> index 33174bbdc..ce59e576e 100644
> --- a/po/hebrew.sed
> +++ b/po/hebrew.sed
> @@ -89,3 +89,5 @@ s,%\([0-9]*\)=D7=96=D7=95=D6=BC,%\1zu,g
>  s,%\([0-9]*\)=D7=9B=D6=BC=D7=A1,%\1x,g
>  s,%\([0-9]*\)=D7=9C=D7=9B=D6=BC=D7=A1,%\1lx,g
>  s,%\([0-9]*\)=D7=9C=D7=9C=D7=9B=D6=BC=D7=A1,%\1llx,g
> +
> +s,\\=D7=A0,\\n,g
> --
> 2.39.5
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000035cd38063d04c081
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Looks good. Reviewed-by: Vladimir Serbinenko <a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a></div><div><br></div><di=
v data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; =
Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_contain=
er"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 23 ao=C3=BBt 2025, 06:44,=
 Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.c=
om</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Gett=
ext 0.26 validates format strings. In some cases before<br>
the GRUB build process was converting newlines sequences (\n)<br>
to (\&lt;translated character&gt;) which is invalid. Update the impacted<br=
>
language SED script files to ensure newlines use the correct escape<br>
sequence.<br>
<br>
This avoids build errors such as:<br>
de@hebrew.po:8192: &#39;msgstr&#39; is not a valid Shell printf format stri=
ng,<br>
unlike &#39;msgid&#39;. Reason: This escape sequence is invalid.<br>
<br>
Fixes: <a href=3D"https://savannah.gnu.org/bugs/?67353" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/?67353</a><br>
<br>
Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" ta=
rget=3D"_blank" rel=3D"noreferrer">adhamilt@gmail.com</a>&gt;<br>
---<br>
=C2=A0po/arabic.sed=C2=A0 =C2=A0| 2 ++<br>
=C2=A0po/cyrillic.sed | 2 ++<br>
=C2=A0po/greek.sed=C2=A0 =C2=A0 | 2 ++<br>
=C2=A0po/hebrew.sed=C2=A0 =C2=A0| 2 ++<br>
=C2=A04 files changed, 8 insertions(+)<br>
<br>
diff --git a/po/arabic.sed b/po/arabic.sed<br>
index 3fbee7248..50bede0f8 100644<br>
--- a/po/arabic.sed<br>
+++ b/po/arabic.sed<br>
@@ -81,3 +81,5 @@ s,%\([0-9]*\)=D8=B2=D9=88,%\1zu,g<br>
=C2=A0s,%\([0-9]*\)=D9=83=D8=B3,%\1x,g<br>
=C2=A0s,%\([0-9]*\)=D9=84=D9=83=D8=B3,%\1lx,g<br>
=C2=A0s,%\([0-9]*\)=D9=84=D9=84=D9=83=D8=B3,%\1llx,g<br>
+<br>
+s,\\=D9=86,\\n,g<br>
diff --git a/po/cyrillic.sed b/po/cyrillic.sed<br>
index 472f09529..d3db38838 100644<br>
--- a/po/cyrillic.sed<br>
+++ b/po/cyrillic.sed<br>
@@ -104,3 +104,5 @@ s,%\([0-9]*\)=D0=B7=D1=83,%\1zu,g<br>
=C2=A0s,%\([0-9]*\)=D1=AF,%\1x,g<br>
=C2=A0s,%\([0-9]*\)=D0=BB=D1=AF,%\1lx,g<br>
=C2=A0s,%\([0-9]*\)=D0=BB=D0=BB=D1=AF,%\1llx,g<br>
+<br>
+s,\\=D0=BD,\\n,g<br>
diff --git a/po/greek.sed b/po/greek.sed<br>
index 0e81625fb..1ace5fcd2 100644<br>
--- a/po/greek.sed<br>
+++ b/po/greek.sed<br>
@@ -106,3 +106,5 @@ s,%\([0-9]*\)=CE=B6=CF=85,%\1zu,g<br>
=C2=A0s,%\([0-9]*\)=CE=BE,%\1x,g<br>
=C2=A0s,%\([0-9]*\)=CE=BB=CE=BE,%\1lx,g<br>
=C2=A0s,%\([0-9]*\)=CE=BB=CE=BB=CE=BE,%\1llx,g<br>
+<br>
+s,\\=CE=BD,\\n,g<br>
diff --git a/po/hebrew.sed b/po/hebrew.sed<br>
index 33174bbdc..ce59e576e 100644<br>
--- a/po/hebrew.sed<br>
+++ b/po/hebrew.sed<br>
@@ -89,3 +89,5 @@ s,%\([0-9]*\)=D7=96=D7=95=D6=BC,%\1zu,g<br>
=C2=A0s,%\([0-9]*\)=D7=9B=D6=BC=D7=A1,%\1x,g<br>
=C2=A0s,%\([0-9]*\)=D7=9C=D7=9B=D6=BC=D7=A1,%\1lx,g<br>
=C2=A0s,%\([0-9]*\)=D7=9C=D7=9C=D7=9B=D6=BC=D7=A1,%\1llx,g<br>
+<br>
+s,\\=D7=A0,\\n,g<br>
-- <br>
2.39.5<br>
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

--00000000000035cd38063d04c081--


--===============6696927143641381511==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6696927143641381511==--

