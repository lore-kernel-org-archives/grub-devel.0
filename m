Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 188FFC28B30
	for <grub-devel@archiver.kernel.org>; Thu, 20 Mar 2025 23:05:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvOwL-0005dy-5a; Thu, 20 Mar 2025 19:04:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvOwJ-0005dh-Co
 for grub-devel@gnu.org; Thu, 20 Mar 2025 19:04:39 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tvOwG-0001cu-IK
 for grub-devel@gnu.org; Thu, 20 Mar 2025 19:04:39 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-30761be8fcfso15352231fa.0
 for <grub-devel@gnu.org>; Thu, 20 Mar 2025 16:04:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742511873; x=1743116673; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=gCYbDyZLi4iLxrd0GuNf7+LddPp1bawIcBn8n4eeURo=;
 b=cMC7n5vaLydU+ReCKtES3mzBaW7tqv7uvSlr8aYe9Md+mNF7iaOoi1SG9V+gduIYbS
 h3xJJzhdYJntpeMpKahMpymuJUMZgZOOcUZXKKDANyWXur8Fox/DjGcWOav9kgjjz/zs
 a2kH2DRTQvp57ThrRl1jmJPtbUC7447wS+0P30k8nBRvKFy4pSnY3wC5Ybo2QHqbiiIK
 NNd0oTWifQJsCDpRJpvKSwheI8gfvbLEKSABmIb8KbMGn3565nxx+TkEeAbwGXN9tvHL
 UdYliocigIHUM/Jni98P1MM/TGtCMsUqEcYxzpjUij2/PBcSwy2FkB5uIsy53ZQYuJIE
 pVxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742511873; x=1743116673;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=gCYbDyZLi4iLxrd0GuNf7+LddPp1bawIcBn8n4eeURo=;
 b=wnMeceOkZT6+qtGspXTMbXNQZur9PeI/iNbmzaub3jHcZo2kDm9dlN4Ktb2VfHEha+
 oXaXbeaVVjHuBH+hpbS/esqDNPOnFTPYxeXNucwvwhF1Y4kX5bgFYuS6pg/fXcOiCK03
 GNWxOUlWhi636s3XwsRrV9T2Lg6BxZ+LUYqNTmXMFmO7ts4E2naoUc7OoNkWsDoZ2+qd
 mZBkdu/kw9WniS4xF8uCVMZg+ZMJZsMGU2BW/S0QEq3Bx1WDqTEGAQaHEmlr/8n5twYn
 WRQ5r+4LVrh2B5ZNV2isWvCOX0G6qBHRcDVefVL+GhQL0mRvt6liSNHKScv27+uU9eo0
 C/rw==
X-Gm-Message-State: AOJu0YxwgAgHGo7znjAIBBd+I4jrQr5bPtwYgQTd5lDReHNc1RLkecGu
 8l1gWPae+L5tCK7z/IzB4ulRgdu/2Ida4tMVhAwS4szL6ZAnvEYrvz8bl2MVDnjOySGGLBH1pRf
 KZNGGhvA8OLpyBSutACAGRPDC/LjQaw==
X-Gm-Gg: ASbGnctLAeSiIxpiR0PdUt1A8FETeZxgds2VvWtCbGABXQHSBzfK25R7Feoe9SFRJ4u
 BjyiN7vqqgxtu3RydGd+1M0Tv1J/WWIX/EPRpySQH33X5am6cTgp1AmzEOerBsZgC7VDzEIScwX
 EhqIg+UAwppYkEgspLFu22zMcU
X-Google-Smtp-Source: AGHT+IHJe6rkxfjzENDAbPgAnIQI39fkqdQOEEPEPt6WwqQKIwiFnejBlSoM1kz/lILrp1e8tS3q+tP3EgIKfVcXI7M=
X-Received: by 2002:a2e:a988:0:b0:308:e8d3:7578 with SMTP id
 38308e7fff4ca-30d7e2bbc3cmr3492441fa.35.1742511873195; Thu, 20 Mar 2025
 16:04:33 -0700 (PDT)
MIME-Version: 1.0
References: <20250320225420.4740-1-adhamilt@gmail.com>
In-Reply-To: <20250320225420.4740-1-adhamilt@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Mar 2025 02:04:22 +0300
X-Gm-Features: AQ5f1JqSez-VBfA1GysRc1FgqxJ2cXX7VxHc3ycVG9dRQbvcAi9-nBTxxrnc-OY
Message-ID: <CAEaD8JOE=X9V2Eq+i9sV=sx4n_tEsbJCCm4S=MziSwMk2jsijA@mail.gmail.com>
Subject: Re: [PATCH v2] fs/ntfs: Check at->attr_cur after calling
 next_attribute()
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, b@horn.uk,
 Daniel Kiper <dkiper@net-space.pl>, 
 mlewando@redhat.com, andreas.klauer@metamorpher.de, eric.valette@gmail.com, 
 fzielcke@z-51.de, Mate Kukri <mate.kukri@canonical.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Content-Type: multipart/mixed; boundary="===============6251922937902330658=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6251922937902330658==
Content-Type: multipart/alternative; boundary="00000000000038086e0630ce29f5"

--00000000000038086e0630ce29f5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 21 mars 2025, 01:54, Andrew Hamilton <adhamilt@gmail.com> a =C3=A9c=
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
> Correct this issue by checking that at->attr_cur !=3D NULL inside
> find_attr.
>
> Fixes: https://savannah.gnu.org/bugs/?66855
>
> Co-authored-by: B Horn <b@horn.uk>
> Co-authored-by: Andrew Hamilton <adhamilt@gmail.com>
> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> ---
>  grub-core/fs/ntfs.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> index 960833a34..a29e10401 100644
> --- a/grub-core/fs/ntfs.c
> +++ b/grub-core/fs/ntfs.c
> @@ -387,7 +387,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
> attr)
>      }
>    at->attr_cur =3D at->attr_nxt;
>    mft_end =3D at->mft->buf + (at->mft->data->mft_size << GRUB_NTFS_BLK_S=
HR);
> -  while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
> +  while (at->attr_cur !=3D NULL && at->attr_cur < mft_end
> +         && *at->attr_cur !=3D 0xFF)
>
Why not while (at->attr_cur >=3D at->mft->buf && at->attr_cur < mft_end &&
... ?

>      {
>        at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
>        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
> --
> 2.39.5
>
>

--00000000000038086e0630ce29f5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 21 mars 2025, 01:54, And=
rew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.com</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">A regres=
sion was introduced recently as a part of the series of<br>
filesystem related patches to address some CVEs found in GRUB.<br>
<br>
This issue may cause either an infinite loop at startup when<br>
accessing certain valid NTFS file systems, or may cause a crash<br>
due to a NULL pointer deference on systems where &quot;NULL&quot; address<b=
r>
is invalid (such as may happen when calling grub-mount from<br>
the operating system level).<br>
<br>
Correct this issue by checking that at-&gt;attr_cur !=3D NULL inside<br>
find_attr.<br>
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
=C2=A0grub-core/fs/ntfs.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
index 960833a34..a29e10401 100644<br>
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
+=C2=A0 while (at-&gt;attr_cur !=3D NULL &amp;&amp; at-&gt;attr_cur &lt; mf=
t_end<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; *at-&gt;attr_cur !=3D 0xFF)<b=
r></blockquote></div></div><div dir=3D"auto">Why not while (at-&gt;attr_cur=
 &gt;=3D at-&gt;mft-&gt;buf &amp;&amp; at-&gt;attr_cur &lt; mft_end &amp;&a=
mp; ... ?=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quot=
e_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt;attr_=
cur, at-&gt;end);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*at-&gt;attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBU=
TE_LIST)<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div></div></div>

--00000000000038086e0630ce29f5--


--===============6251922937902330658==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6251922937902330658==--

