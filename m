Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E1E2C4345F
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 16:42:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2vzL-0000Tv-B2; Fri, 03 May 2024 12:42:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s2vzI-0000SM-BC
 for grub-devel@gnu.org; Fri, 03 May 2024 12:42:22 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s2vzF-0007Tk-7j
 for grub-devel@gnu.org; Fri, 03 May 2024 12:42:19 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2e22a1bed91so14903091fa.0
 for <grub-devel@gnu.org>; Fri, 03 May 2024 09:42:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1714754533; x=1715359333; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=8lRrzgMJSpMwCyoLwIe1izmpWjsYF9/QbSdp8yc8eDM=;
 b=XG4a6hMbmUEdKb5x12UIMPgUJ6sQSHHRkFH0moGfMnZ360ro2g14Kqrrz813p6S8p4
 CaN5ZliQb+4ivnEFUuJ09qbDqbzBQ8CDCZlAETrELhL8uvcXH3mO5wNQpeYIH5bB3qeh
 xMLXeVKxAEOJh5zX9ORNtTAE9D7AZazHRmcJHEnKkQMWzgOvgNZHvt1Yaicb/HtQttI3
 Bkz9lC0n3gMNLJ84KgAw3AlBHigSkT7hlZrjGWHkE/NLvItSUJJxCIsqNcoAD3l4Zj3B
 uCg6k5FUj4zsURTBqEOspOEAH1k6sYewKiDSCPHrcGG4Ut+XihlGZIhyMS9P1/Tp9X+1
 yBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714754533; x=1715359333;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=8lRrzgMJSpMwCyoLwIe1izmpWjsYF9/QbSdp8yc8eDM=;
 b=DmskWyRfrssZpRZ+En2UKReYjmmF1v7Rrs2CgZEmmu8/I7MOpQCejmlJRFfYXwkAE7
 Lp/q2uYyeGTZqLRESCn6hFPZtaLPnNFkM7riv2uEMAhCg/a01UpQd85tVi+hVrtHtG1x
 4rrHf/J10XeLkIyO/NUVIAP19PoK/1/+f16YEmfIdSF/KPFFgYxefiMH1bU9t2h7RJFR
 Mxn3pRIR0U0lQgB+DaWdeek/lAGa1vYdYppfz611DhL60EsE7o2Fn0Ue5pJiNePDIy7r
 R6GbOXf5qlZ0k53J2f1gZ/+HjyxM8ODdDLNqhNOYnGB7FzHVhmGUMmTjwWjEDPHR8Qwn
 ncOw==
X-Gm-Message-State: AOJu0Yw7pR96xOSououdgCr7QWSm4uPaTDn6iX5QVmaRiCwgP0Jdu0Vl
 ukPHt0EMy6UD/+IPCje1Y4PVfrC1rOAOpIp7y/alLQWffsN2CMwDJg/mFEX4H3ipddVKou8XO5F
 +c1BlB+e/U/stxH9iFOJsbJj7wrL8pM+EZnLCvg==
X-Google-Smtp-Source: AGHT+IEifEMqGYh2f+b+AuE/l+IZe8AtJ4Dub2ZVg/uPlkhWFhFVMAbJ5YGVH1SdQ176BPpD+UN6x6zB4/UO9nxMRvc=
X-Received: by 2002:a2e:a0d7:0:b0:2df:c0b8:2dd6 with SMTP id
 f23-20020a2ea0d7000000b002dfc0b82dd6mr2450499ljm.21.1714754533179; Fri, 03
 May 2024 09:42:13 -0700 (PDT)
MIME-Version: 1.0
References: <53fe173b-a348-4621-b7d1-a9a63398cef8@neutrality.ch>
In-Reply-To: <53fe173b-a348-4621-b7d1-a9a63398cef8@neutrality.ch>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 3 May 2024 19:42:04 +0300
Message-ID: <CAEaD8JM0CRRVwLs0o228NipOA5h1jUqmT2=F8n_xOJHQFsFu9A@mail.gmail.com>
Subject: Re: [PATCH] elf: accept elf files without section header table
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x234.google.com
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
Content-Type: multipart/mixed; boundary="===============5808289835252498326=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5808289835252498326==
Content-Type: multipart/alternative; boundary="000000000000d3cc7e06178f66aa"

--000000000000d3cc7e06178f66aa
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey. Can you describe what exactly are you trying to solve?

Le ven. 3 mai 2024, 17:46, Mathieu Mirmont <mat@neutrality.ch> a =C3=A9crit=
 :

> It isn't an error for an elf executable to be lacking a section header
> table. In this case we should just be returning shnum =3D 0.
>
> According to the elf(5) manual page:
> "
> e_shoff  This member holds the section header table's file offset in
>            bytes. If the file has no section header table, this member
>            holds zero.
> "
>
> Signed-off-by: Mathieu Mirmont <mat@neutrality.ch>
> ---
>   grub-core/kern/elfXX.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c
> index aabf4b9d7..fe4ffb261 100644
> --- a/grub-core/kern/elfXX.c
> +++ b/grub-core/kern/elfXX.c
> @@ -220,12 +220,12 @@ grub_elfXX_get_shnum (ElfXX_Ehdr *e, ElfXX_Shnum
> *shnum)
>     if (e =3D=3D NULL)
>       return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("NULL pointer passed
> for elf header"));
>
> +  if (e->e_shoff =3D=3D 0)
> +    return GRUB_ERR_NONE;
> +
>     *shnum =3D e->e_shnum;
>     if (*shnum =3D=3D SHN_UNDEF)
>       {
> -      if (e->e_shoff =3D=3D 0)
> -
> return grub_error (GRUB_ERR_BAD_NUMBER, N_("invalid section header
> table offset in e_shoff"));
> -
>         s =3D (ElfXX_Shdr *) ((grub_uint8_t *) e + e->e_shoff);
>         *shnum =3D s->sh_size;
>         if (*shnum < SHN_LORESERVE)
> --
> 2.30.2
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d3cc7e06178f66aa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hey. Can you describe what exactly are you trying to solv=
e?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr=
">Le ven. 3 mai 2024, 17:46, Mathieu Mirmont &lt;<a href=3D"mailto:mat@neut=
rality.ch">mat@neutrality.ch</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">It isn&#39;t an error for an elf executable to be lac=
king a section header<br>
table. In this case we should just be returning shnum =3D 0.<br>
<br>
According to the elf(5) manual page:<br>
&quot;<br>
e_shoff=C2=A0 This member holds the section header table&#39;s file offset =
in<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bytes. If the file has no section =
header table, this member<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0holds zero.<br>
&quot;<br>
<br>
Signed-off-by: Mathieu Mirmont &lt;<a href=3D"mailto:mat@neutrality.ch" tar=
get=3D"_blank" rel=3D"noreferrer">mat@neutrality.ch</a>&gt;<br>
---<br>
=C2=A0 grub-core/kern/elfXX.c | 6 +++---<br>
=C2=A0 1 file changed, 3 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c<br>
index aabf4b9d7..fe4ffb261 100644<br>
--- a/grub-core/kern/elfXX.c<br>
+++ b/grub-core/kern/elfXX.c<br>
@@ -220,12 +220,12 @@ grub_elfXX_get_shnum (ElfXX_Ehdr *e, ElfXX_Shnum <br>
*shnum)<br>
=C2=A0 =C2=A0 if (e =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;NUL=
L pointer passed <br>
for elf header&quot;));<br>
<br>
+=C2=A0 if (e-&gt;e_shoff =3D=3D 0)<br>
+=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+<br>
=C2=A0 =C2=A0 *shnum =3D e-&gt;e_shnum;<br>
=C2=A0 =C2=A0 if (*shnum =3D=3D SHN_UNDEF)<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 if (e-&gt;e_shoff =3D=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0<br>
return grub_error (GRUB_ERR_BAD_NUMBER, N_(&quot;invalid section header <br=
>
table offset in e_shoff&quot;));<br>
-<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 s =3D (ElfXX_Shdr *) ((grub_uint8_t *) e + e-&g=
t;e_shoff);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 *shnum =3D s-&gt;sh_size;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*shnum &lt; SHN_LORESERVE)<br>
-- <br>
2.30.2<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000d3cc7e06178f66aa--


--===============5808289835252498326==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5808289835252498326==--

