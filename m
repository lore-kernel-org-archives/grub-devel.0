Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCSZj-0001Vp-AR
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 18:14:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qCSZi-0001Vc-0P
 for grub-devel@gnu.org; Thu, 22 Jun 2023 18:14:46 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qCSZg-0003pa-5A
 for grub-devel@gnu.org; Thu, 22 Jun 2023 18:14:45 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-3fa798cf201so810195e9.0
 for <grub-devel@gnu.org>; Thu, 22 Jun 2023 15:14:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1687472082; x=1690064082;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=5vrSFY0Gp3HVNCKRlZK7jwCyJB7Vyn9PNLP/vbUqeQA=;
 b=clU6KHgX1/G/bWBD9tVf+XTEa6QfWt0aFAstIRms/PuoGgqbw7UPlmHudybBP+r8mS
 LEIAaZxVeUXGumiLMpZ/V7ofOENrlgthQidkjmGTrerzGGbGFNUDQgZZsMDx/EHCk73O
 7A4zUUfQF+ThDzMu/JhH1izmza7nAlirVwZeLzlqHprb3J+VJ0J7tiZLur8EhPL1ofev
 JJTkWiup5d+ctUYadXXvrwsqTBeNCnOmZVkHtCRJAfxgLoFaQZq2Qava+oDMHLIsK/d+
 8E3mxsYZq8whfSdnr47Rty2VlhQPWpnwnUgHujy3NSsSxHGvDGnKohtr1eEn+uyIWV18
 /zwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687472082; x=1690064082;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5vrSFY0Gp3HVNCKRlZK7jwCyJB7Vyn9PNLP/vbUqeQA=;
 b=JpzG8w9JE8EIhb6T87jsq7YSAAI9fMD/UvBHoV9A3VTdPxWDz8/2WrpWd53Zh7Cho4
 GuNMghNS5j+XGgEjr/Ceg4LxIR8DZGLwCu/v/n9V22gcKnOPHRfhm/LqVdHK15s3RFMS
 W52UV3BUpVXeK0mWALBl0xxkCj95+SVgZV5rX+wKgSWCGB7RlhVLymUbihmiAEB3FbLx
 zOsXDBaQFPAMT6R8eRCaf+7hhZg+IzuAuzmykXswSFOn/qyu2atiZnoyPZ/Mos6bvKph
 BpJK5jplBfBKPj1u9VTO74CysY3BYNViYs663yx6XEDjGViPDV95c2hxz7NVqW7qZoZw
 eUXw==
X-Gm-Message-State: AC+VfDx6Hd8RO+OabWg3V+RDzke/6R4/tiQQ99G3N7ifH3eFS8rCQRB4
 1MVmRDa1r9lALUWvFyEkuMK3Zm/msnE8Y1+0PcWV7G2qGcU=
X-Google-Smtp-Source: ACHHUZ5PGyarkBtgeaSK/H+EWBMVFDekxjUA6BZUxpIkTnLVflUOleA5wLV2vqVeiUp3WuJ5kafk7/jLhBsH/JUnqBk=
X-Received: by 2002:a05:600c:2942:b0:3f9:b8b8:20e4 with SMTP id
 n2-20020a05600c294200b003f9b8b820e4mr6744612wmd.31.1687472081698; Thu, 22 Jun
 2023 15:14:41 -0700 (PDT)
MIME-Version: 1.0
References: <20230622220854.31173-1-daniel.kiper@oracle.com>
In-Reply-To: <20230622220854.31173-1-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 23 Jun 2023 00:14:31 +0200
Message-ID: <CAEaD8JOu9aJWb78jMuRi4c+hDaS1jr5C+2r648bL5ynwnFUSoA@mail.gmail.com>
Subject: Re: [PATCH] lib/relocator: Fix OOB write when initializing
 lo->freebytes[]
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000ff846c05febf35fd"
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32a.google.com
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
X-List-Received-Date: Thu, 22 Jun 2023 22:14:46 -0000

--000000000000ff846c05febf35fd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewedby: Vladimir Serbinenko <phcoder@gmail.com>

Le ven. 23 juin 2023, 00:09, Daniel Kiper <daniel.kiper@oracle.com> a
=C3=A9crit :

> Fixes: CID 96636
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/lib/relocator.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
> index 568fc0b8f..e0478ae5b 100644
> --- a/grub-core/lib/relocator.c
> +++ b/grub-core/lib/relocator.c
> @@ -881,9 +881,11 @@ malloc_in_range (struct grub_relocator *rel,
>                         offend =3D GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT=
;
>                       lo->freebytes[offstart / 8]
>                         &=3D ((1 << (8 - (start % 8))) - 1);
> -                     grub_memset (lo->freebytes + (offstart + 7) / 8, 0,
> -                                  offend / 8 - (offstart + 7) / 8);
> -                     lo->freebytes[offend / 8] &=3D ~((1 << (offend % 8)=
) -
> 1);
> +                     if (offend / 8 > (offstart + 7) / 8)
> +                       grub_memset (lo->freebytes + (offstart + 7) / 8, =
0,
> +                                    offend / 8 - (offstart + 7) / 8);
> +                     if (offend < GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT=
)
> +                       lo->freebytes[offend / 8] &=3D ~((1 << (offend % =
8))
> - 1);
>                     }
>                     break;
>  #endif
> --
> 2.11.0
>
>

--000000000000ff846c05febf35fd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewedby: Vladimir Serbinenko &lt;<a href=3D"mailto:phc=
oder@gmail.com">phcoder@gmail.com</a>&gt;</div><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 23 juin 2023, 00:09, Danie=
l Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.=
com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Fix=
es: CID 96636<br>
<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/lib/relocator.c | 8 +++++---<br>
=C2=A01 file changed, 5 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c<br>
index 568fc0b8f..e0478ae5b 100644<br>
--- a/grub-core/lib/relocator.c<br>
+++ b/grub-core/lib/relocator.c<br>
@@ -881,9 +881,11 @@ malloc_in_range (struct grub_relocator *rel,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 offend =3D GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 lo-&gt;freebytes[offstart / 8]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &amp;=3D ((1 &lt;&lt; (8 - (start % 8))) - 1);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_memset (lo-&gt;freebytes + (offstart + 7) / 8, 0,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 offend / 8 - (offstart + 7) /=
 8);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0lo-&gt;freebytes[offend / 8] &amp;=3D ~((1 &lt;&lt; (offend % 8)) - 1);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0if (offend / 8 &gt; (offstart + 7) / 8)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_memset (lo-&gt;freebytes + (offstart + 7) / 8, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 offend / 8 - (offstart=
 + 7) / 8);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0if (offend &lt; GRUB_RELOCATOR_FIRMWARE_REQUESTS_QUANT)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0lo-&gt;freebytes[offend / 8] &amp;=3D ~((1 &lt;&lt; (offend % 8))=
 - 1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break=
;<br>
=C2=A0#endif<br>
-- <br>
2.11.0<br>
<br>
</blockquote></div>

--000000000000ff846c05febf35fd--

