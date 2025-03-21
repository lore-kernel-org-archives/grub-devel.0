Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25A9DC36000
	for <grub-devel@archiver.kernel.org>; Fri, 21 Mar 2025 14:06:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvd0Y-0004Sc-MQ; Fri, 21 Mar 2025 10:05:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvd0M-0004OR-CD
 for grub-devel@gnu.org; Fri, 21 Mar 2025 10:05:47 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvd0I-0004OJ-FR
 for grub-devel@gnu.org; Fri, 21 Mar 2025 10:05:45 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-30bef9b04adso21572821fa.1
 for <grub-devel@gnu.org>; Fri, 21 Mar 2025 07:05:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742565940; x=1743170740; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=XfPR1Xnp8WwUgyWrv23mR8txxk8JM2tV+dCR/FZVOjo=;
 b=iRhE8vAcRzaqo89fbRtXhpSyfsaksIkIJH51wECkylRGHUUhguhL3yJbM4IT6P1VFv
 l6UuQuRBFIUGdJMF0hRZUfHJdpyl/sVp3dFoIZAoeT8xLTUZO78hNtCfBE1JGXVoZhZv
 KJysnIFkAVsauTEZcS1zUssOw/fopEvum9fzWmUomTvWoOpLW0dlYVtZwxMdmNqzEZWp
 8TuRv86QqmyIL17/AnqFWiQD64+9z22vB+b4/MOQWqhrLlPSIGTtaia3SYkcT10zlFON
 k90yI9MBA4I5pg9Js2ldiD6TzGbpEmyYoCe1vab9WuuFbMAQ/Yiq+FOb4bX6lEc2X9zq
 /Qkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742565940; x=1743170740;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XfPR1Xnp8WwUgyWrv23mR8txxk8JM2tV+dCR/FZVOjo=;
 b=ZWgH7QhvOK37teZznfAepG80g2qarSdehCMNHIDtBteTSqTxftTXK/cqZp0TuJ5ZPW
 RBeG18AK6UjVbWy63CzjG0RRnxFIaGI5kuTiwoYujxXFDLK0vrtqrUzv3C4nOIZDCPQT
 Rw9TTlyO/Q6jSqMIchXaRaVw/rObujRqt2AV2sfaMPSZGo/o582pxI9ZX91OJDY+OhI8
 sDejhBG3ewQ6JzHPHAtjdm6G34PLoW7b6rglEUC5KDFYm2BWeXPCrk+d5Sa50ClrV+kK
 ImrRYK4PNl18F96boSkeOiNmHxAXCv42ds9N+ta1KErwEpCwJ3l2IskABdT14sTTkcK3
 lnTw==
X-Gm-Message-State: AOJu0YzcN6QhImL1/M0EEGnK+wgUDVSzU50PE1vibP8eKxzXX7gJh0H5
 0kDP+UPNysGPQhaWFgOQ6kXZdwWTRdnsYnpBoyi4CBACymghMLrSod2r1dmyzOmvqMPpcpUf6mH
 4R5xc+Ct+YbAqmmaz6IJTcS7LHA8=
X-Gm-Gg: ASbGnctPz+cemVyaCn27qCR4Qrev6el0w30hfRavxLQHcnn9F1yHrg/xZuq1xuV2/80
 VRo2vYeZr0bCz3CL17V8IDidSlm0Dp7JEEvIzhPmeIR0yDW00EopejaDUS6us0QCbra2XYCLoiC
 eGZnfWAltGG5/2rnX9o3T7CuGlAg==
X-Google-Smtp-Source: AGHT+IEUF6esS09VGk61tsQ0dkq8EP5E3MREVXlMdWZiXCeffNdyTi9yU+oixwqFyv6iRBojkH+AECDfWbaO98NROuo=
X-Received: by 2002:a2e:be0d:0:b0:30a:448a:467 with SMTP id
 38308e7fff4ca-30d7e239524mr12703671fa.21.1742565940076; Fri, 21 Mar 2025
 07:05:40 -0700 (PDT)
MIME-Version: 1.0
References: <20250320232800.4395-1-adhamilt@gmail.com>
In-Reply-To: <20250320232800.4395-1-adhamilt@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Mar 2025 17:05:31 +0300
X-Gm-Features: AQ5f1Jp4K-DFzLPtyH0g6bWv92oJLqrvejMlZBpdAyyKDlokhANOqxaISrT83qo
Message-ID: <CAEaD8JO_0HqYg9CUKynSJ4o_+Z1jtn28X5e_pHia=Pr_00zcqw@mail.gmail.com>
Subject: Re: [PATCH v3] fs/ntfs: Correct NULL Deref / Possible Infinite Loop
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, b@horn.uk,
 Daniel Kiper <dkiper@net-space.pl>, 
 mlewando@redhat.com, andreas.klauer@metamorpher.de, eric.valette@gmail.com, 
 fzielcke@z-51.de, Mate Kukri <mate.kukri@canonical.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============8069240934375908902=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8069240934375908902==
Content-Type: multipart/alternative; boundary="000000000000db28a60630dabf4c"

--000000000000db28a60630dabf4c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By: Vladimir Serbinenko<phcoder@gmail.com>

Le ven. 21 mars 2025, 02:28, Andrew Hamilton <adhamilt@gmail.com> a =C3=A9c=
rit :

> A regression was introduced recently as a part of the series of
> filesystem related patches to address some CVEs found in GRUB.
>
> This issue may cause either an infinite loop at startup when
> accessing certain valid NTFS file systems, or may cause a crash
> due to a NULL pointer deference on systems where "NULL" address
> is invalid (such as may happen when calling grub-mount from
> the operating system level).
>
> Correct this issue by checking that at->attr_cur is within bounds
> inside find_attr.
>
> Fixes: https://savannah.gnu.org/bugs/?66855
>
> Co-authored-by: B Horn <b@horn.uk>
> Co-authored-by: Andrew Hamilton <adhamilt@gmail.com>
> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> ---
> V2 -> V3: Changed NULL check to >=3D at->mft->buf
>
>  grub-core/fs/ntfs.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> index 960833a34..767b93c21 100644
> --- a/grub-core/fs/ntfs.c
> +++ b/grub-core/fs/ntfs.c
> @@ -387,7 +387,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
>      }
>    at->attr_cur =3D at->attr_nxt;
>    mft_end =3D at->mft->buf + (at->mft->data->mft_size << GRUB_NTFS_BLK_S=
HR);
> -  while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
> +  while (at->attr_cur >=3D at->mft->buf && at->attr_cur < mft_end
> +         && *at->attr_cur !=3D 0xFF)
>      {
>        at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
>        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
> --
> 2.39.5
>
>

--000000000000db28a60630dabf4c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-By: Vladimir Serbinenko&lt;<a href=3D"mailto:phc=
oder@gmail.com">phcoder@gmail.com</a>&gt;</div><br><div class=3D"gmail_quot=
e gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 21 m=
ars 2025, 02:28, Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com">=
adhamilt@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">A regression was introduced recently as a part of the series =
of<br>
filesystem related patches to address some CVEs found in GRUB.<br>
<br>
This issue may cause either an infinite loop at startup when<br>
accessing certain valid NTFS file systems, or may cause a crash<br>
due to a NULL pointer deference on systems where &quot;NULL&quot; address<b=
r>
is invalid (such as may happen when calling grub-mount from<br>
the operating system level).<br>
<br>
Correct this issue by checking that at-&gt;attr_cur is within bounds<br>
inside find_attr.<br>
<br>
Fixes: <a href=3D"https://savannah.gnu.org/bugs/?66855" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/?66855</a><br>
<br>
Co-authored-by: B Horn &lt;<a href=3D"mailto:b@horn.uk" target=3D"_blank" r=
el=3D"noreferrer">b@horn.uk</a>&gt;<br>
Co-authored-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">adhamilt@gmail.com</a>&gt;<br>
Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" ta=
rget=3D"_blank" rel=3D"noreferrer">adhamilt@gmail.com</a>&gt;<br>
---<br>
V2 -&gt; V3: Changed NULL check to &gt;=3D at-&gt;mft-&gt;buf<br>
<br>
=C2=A0grub-core/fs/ntfs.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
index 960833a34..767b93c21 100644<br>
--- a/grub-core/fs/ntfs.c<br>
+++ b/grub-core/fs/ntfs.c<br>
@@ -387,7 +387,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr=
)<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0at-&gt;attr_cur =3D at-&gt;attr_nxt;<br>
=C2=A0 =C2=A0mft_end =3D at-&gt;mft-&gt;buf + (at-&gt;mft-&gt;data-&gt;mft_=
size &lt;&lt; GRUB_NTFS_BLK_SHR);<br>
-=C2=A0 while (at-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cur !=
=3D 0xFF)<br>
+=C2=A0 while (at-&gt;attr_cur &gt;=3D at-&gt;mft-&gt;buf &amp;&amp; at-&gt=
;attr_cur &lt; mft_end<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; *at-&gt;attr_cur !=3D 0xFF)<b=
r>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt;attr_=
cur, at-&gt;end);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*at-&gt;attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBU=
TE_LIST)<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div>

--000000000000db28a60630dabf4c--


--===============8069240934375908902==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8069240934375908902==--

