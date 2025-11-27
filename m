Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04E7DD10375
	for <grub-devel@archiver.kernel.org>; Thu, 27 Nov 2025 07:07:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vOW5s-0000QJ-9K; Thu, 27 Nov 2025 02:07:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vOW5f-0000P2-7E
 for grub-devel@gnu.org; Thu, 27 Nov 2025 02:06:55 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vOW5d-0007lV-E4
 for grub-devel@gnu.org; Thu, 27 Nov 2025 02:06:54 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-37b935df7bfso5358821fa.2
 for <grub-devel@gnu.org>; Wed, 26 Nov 2025 23:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1764227206; x=1764832006; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CfmHAh8RN2NvCdeaoHdjmXw8rMiZisgBzfeJLgceRaE=;
 b=U42lZl4tbTPo2D7WvfLTpIldT11BgXERHUDx851K8XsIQZzs7L0VH/svLCmZKf9Keh
 /pyHvBwIoNME7jSmKUGrbmzx2M5oNagIoxa1SHBotIkUnpmrCYPsIyDtUwZVFPEnX9LM
 wJjlVnxSVzZSDpq7OHAKKMTLK5l0v7tFVOF6/0pvhZCerU7ju+mSursHrUTr+k+cIxZa
 3kPb4gMCoD4kjCTNj+w9JB400Q3hooOMBKS5oNIl838jUizoK0uKnkL88QRgplDW4uDg
 FvAmGTnV9l0IaThnUQ0zAiBs/rvuaY09yMGTkPNUbTBwHDOaS9z3JEmbSNKcP3RSI2eV
 Y60g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1764227206; x=1764832006;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=CfmHAh8RN2NvCdeaoHdjmXw8rMiZisgBzfeJLgceRaE=;
 b=ALCS0P45ChdYNhkF9DGQ5wQ0CpwwqA0Msh9gldkKgj+9pB5/szXzblmjRornzcX/19
 MC4jAY6DjPJBLKWbyghT/tyFMMpCZ0KrjXpSKQeU/wnRHB4Pp6YnZGXEuPe3GnxBbeL5
 zL3qWGmpstkHC8Ns5UlxLh00etAgnmF43HzKyvd245oTM0kdzHU8lY4o26dDXcEcrsJZ
 vPTJNYFQ29gWbeH3J4AjQEzXz8eIsaIPxeEViD+XBaUY+5+9sdANqGYf2Ry0ZC9Wn7s5
 t6IUvVIgHc1/KS9Gyl5NC+BpqadBJYqcwZDYiqpP/i6SRDuJ/RTzYl64WYrx8yKBaxJs
 umxw==
X-Gm-Message-State: AOJu0Yzao5RgEgX5wbAXjH/icggsYI9lSMxVy9xE5Zct/CCd645RvWYo
 r4nBcR5wVZRQjh5eb/RFYdtysiwYj3pPMINXTkYxmUDe0WxFepCe5xiWzCILzIiQKBkTlhKNHqG
 M9M2vMba+XjMih5KLobI8zMOlLbQ7OXWwmA==
X-Gm-Gg: ASbGncuLEBhRfJU+UHnAR4OD04JEcZ/vOwlZmDW/zCUZgJwXbus65jAAs0aC208ZjAf
 2qo79NjlwbEK3W2ADNbuY5KDppqbgCaiox9VMedXy61eNTvqd0Rd1rxurT6tjpPSMhXmOMdW9EX
 8omrFWmdc3BaxzVM0ZCXBRN+PqiOTmtBfhaIGlMQqaIaZnlnr1zBKQ8tnQ4f+YDbdQa2/TUZZZQ
 ysAZhC5IYccuiccvd+hrZB0BE5ZydzdXHHqEiXSvFklXcukYvfJPiYbWdlT11WZADD4czA=
X-Google-Smtp-Source: AGHT+IHNLyNRWIdAkk40kTwNeg0mMPleN9HU7trgH7pJaY2FAuHG0gfr64QBKIE90aqL/yVqzTR1QO/BRY1aIUZYFTs=
X-Received: by 2002:a2e:9b03:0:b0:37b:ba8d:c0e5 with SMTP id
 38308e7fff4ca-37cd923e038mr44317311fa.21.1764227205717; Wed, 26 Nov 2025
 23:06:45 -0800 (PST)
MIME-Version: 1.0
References: <20251126065102.47479-1-avnish@linux.ibm.com>
In-Reply-To: <20251126065102.47479-1-avnish@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Nov 2025 10:06:33 +0300
X-Gm-Features: AWmQ_bm3Qge_IcuPcwRz9jr3K5wek5ZctJOK29w_FgopdhWlENfPxyE_MsqhgNo
Message-ID: <CAEaD8JNBot3GxjjNuApmMXn-EPqmuZmKW8fp1rMLdXfUL6m5kg@mail.gmail.com>
Subject: Re: [PATCH] efiemu/loadcore: Add grub_calloc failure check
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
Content-Type: multipart/mixed; boundary="===============2423013924778710797=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2423013924778710797==
Content-Type: multipart/alternative; boundary="000000000000e6651906448e278f"

--000000000000e6651906448e278f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

grub_calloc already sets error variables. So you need to return grub_errno
and not call grub_error

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 26 nov. 2025, 09:52, Avnish Chouhan <avnish@linux.ibm.com> a =C3=A9=
crit :

> Adding a failure check in grub_calloc(). If grub_calloc fails,
> (e.g., due to memory allocation failure), it returns NULL.
> Then, using grub_efiemu_elfsyms (which would be NULL)
> later will result in a null pointer dereference,
> and can cause an undefined behavior.
>
> Signed-off-by: Avnish Chouhan <avnish@linux.ibm.com>
> ---
>  grub-core/efiemu/loadcore.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/grub-core/efiemu/loadcore.c b/grub-core/efiemu/loadcore.c
> index 2b92462..5a6d244 100644
> --- a/grub-core/efiemu/loadcore.c
> +++ b/grub-core/efiemu/loadcore.c
> @@ -203,6 +203,9 @@ grub_efiemu_count_symbols (const Elf_Ehdr *e)
>    grub_efiemu_elfsyms =3D (struct grub_efiemu_elf_sym *)
>      grub_calloc (grub_efiemu_nelfsyms, sizeof (struct
> grub_efiemu_elf_sym));
>
> +  if (grub_efiemu_elfsyms =3D=3D NULL)
> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
> +
>    /* Relocators */
>    for (i =3D 0, s =3D (Elf_Shdr *) ((char *) e + e->e_shoff);
>         i < e->e_shnum;
> --
> 2.46.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000e6651906448e278f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>grub_calloc already sets error variables. So you nee=
d to return grub_errno and not call grub_error</div><div><br></div><div dat=
a-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbi=
nenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_container"><=
div dir=3D"ltr" class=3D"gmail_attr">Le mer. 26 nov. 2025, 09:52, Avnish Ch=
ouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com">avnish@linux.ibm.com</a>&=
gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Adding a fa=
ilure check in grub_calloc(). If grub_calloc fails,<br>
(e.g., due to memory allocation failure), it returns NULL. <br>
Then, using grub_efiemu_elfsyms (which would be NULL)<br>
later will result in a null pointer dereference,<br>
and can cause an undefined behavior.<br>
<br>
Signed-off-by: Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com" t=
arget=3D"_blank" rel=3D"noreferrer">avnish@linux.ibm.com</a>&gt;<br>
---<br>
=C2=A0grub-core/efiemu/loadcore.c | 3 +++<br>
=C2=A01 file changed, 3 insertions(+)<br>
<br>
diff --git a/grub-core/efiemu/loadcore.c b/grub-core/efiemu/loadcore.c<br>
index 2b92462..5a6d244 100644<br>
--- a/grub-core/efiemu/loadcore.c<br>
+++ b/grub-core/efiemu/loadcore.c<br>
@@ -203,6 +203,9 @@ grub_efiemu_count_symbols (const Elf_Ehdr *e)<br>
=C2=A0 =C2=A0grub_efiemu_elfsyms =3D (struct grub_efiemu_elf_sym *)<br>
=C2=A0 =C2=A0 =C2=A0grub_calloc (grub_efiemu_nelfsyms, sizeof (struct grub_=
efiemu_elf_sym));<br>
<br>
+=C2=A0 if (grub_efiemu_elfsyms =3D=3D NULL)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;out of m=
emory&quot;));<br>
+<br>
=C2=A0 =C2=A0/* Relocators */<br>
=C2=A0 =C2=A0for (i =3D 0, s =3D (Elf_Shdr *) ((char *) e + e-&gt;e_shoff);=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 i &lt; e-&gt;e_shnum;<br>
-- <br>
2.46.0<br>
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

--000000000000e6651906448e278f--


--===============2423013924778710797==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2423013924778710797==--

