Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF23DCDD1A9
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 19:07:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svLju-000125-TT; Mon, 30 Sep 2024 15:07:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svLjq-00011V-Lc
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:07:19 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svLjo-0006aC-JJ
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:07:18 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2fabd2c4ac0so29450441fa.1
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 12:07:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727723234; x=1728328034; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=sAYpDp6I6FL2egmeAMTTdR03RJodzjsVJlDU9/rkrVs=;
 b=WWVZjij0bdXEXDQ8K2glX5QGPAyAywfgquujHsaIs2NSru1eO7gS1cx8C4lOsefPZ4
 moTlxigO/iGDXeJMf+FKtl9pP5+srSuGuZYq/x2Nm+5nB+grnMD+rbIivrTeanDYxdTp
 kKBxmpLfgVo2WEPGzRkayGQecvYVVtdQ1hE7udmD1y6H2HBPuuZDrRFgopqHAFyYy+0k
 ZG+oPto9WzJhbkZX+ZIJ9j3Ko5b1JJyBLkhjSsL401VCvFx6fJKMEvMKbjE7VO9P6bwb
 6DV8Xr7vhp8pZaarcYpeLjndUVti68fxiTz0Xqzlh0cWtZgtcwT9LbDurgN8pog3eWDG
 ZoEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727723234; x=1728328034;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=sAYpDp6I6FL2egmeAMTTdR03RJodzjsVJlDU9/rkrVs=;
 b=CqUODC+dmpJcmQpNcBw7e0DvlzupEMw1eAvqzfL4BBiV4wAc1MXaFolfO8+91vQ7gO
 00bELFcdJHOTzZI1WqIQOZMWdGWEp75/wKvfCwsE5S4R7bec4HTBA8BSjWAl8KShYlgt
 QTwJwoxwI8Figovol6AATJOKqw8FOa02Rskn8OM3JJJLFYYzQgz+ZjgLBkjQuacAGlZP
 qR3tLoxrNcnKkPz+dzXU/jxxvR01S6DGjBdKpDvFhSv5zu9smPTs3hbGDI76jPGcrA2D
 9jeM/LuhPKzhLdm9aPXe8kHHgj2haEenKZ1Qz+E26j/yWOqPeILPcMec66loZRF6Yhrt
 J/Ww==
X-Gm-Message-State: AOJu0YxOJePoNjDY2qUe5x5ISZh7m8FbnJe5StIbiMBLtUmbxEhq3kjj
 K8w5wowtXlrY/Z25BBpS9julkGxjHcRexM9CWg5Vz8up0gu0M5UYVaDB2478JjXZpKCTKfUR37r
 V10c70aX7vTLLmfNuOuDZ0W9RVG67jA==
X-Google-Smtp-Source: AGHT+IF6iAsFFTem9JqI+wyq+By3J4OMtOKwi6iBQpAdmSoqY4BXocTl+ZACe36iTo1PGjBnJ5UK89WlGJTtth2Sif0=
X-Received: by 2002:a2e:e12:0:b0:2f7:5f6e:d894 with SMTP id
 38308e7fff4ca-2f9d3e6b711mr47566501fa.25.1727723234001; Mon, 30 Sep 2024
 12:07:14 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-4-lsandova@redhat.com>
In-Reply-To: <20240930174349.1295414-4-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 30 Sep 2024 22:07:04 +0300
Message-ID: <CAEaD8JOaYKnywUJ-RwdLXuvUR3ce98-Wz2pVYsA=Y9umewXD_A@mail.gmail.com>
Subject: Re: [PATCH 03/20] ieee1275: Disable GRUB video support for IBM power
 machines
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
Content-Type: multipart/mixed; boundary="===============3512123563775546437=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3512123563775546437==
Content-Type: multipart/alternative; boundary="000000000000a20e9006235ae98b"

--000000000000a20e9006235ae98b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This needs a detailed comment in quirks code as to why we disable video
mode.

Le lun. 30 sept. 2024, 20:47, Leo Sandoval <lsandova@redhat.com> a =C3=A9cr=
it :

> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>
> Should fix the problem in bugzilla:
> https://bugzilla.redhat.com/show_bug.cgi?id=3D973205
>
> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/kern/ieee1275/cmain.c  | 5 ++++-
>  grub-core/video/ieee1275.c       | 9 ++++++---
>  include/grub/ieee1275/ieee1275.h | 2 ++
>  3 files changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/ieee1275/cmain.c
> b/grub-core/kern/ieee1275/cmain.c
> index e74de3248..810a089a9 100644
> --- a/grub-core/kern/ieee1275/cmain.c
> +++ b/grub-core/kern/ieee1275/cmain.c
> @@ -89,7 +89,10 @@ grub_ieee1275_find_options (void)
>    }
>
>    if (rc >=3D 0 && grub_strncmp (tmp, "IBM", 3) =3D=3D 0)
> -    grub_ieee1275_set_flag
> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS);
> +    {
> +      grub_ieee1275_set_flag
> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS);
> +      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT);
> +    }
>
>    /* Old Macs have no key repeat, newer ones have fully working one.
>       The ones inbetween when repeated key generates an escaoe sequence
> diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c
> index ca3d3c3b2..5592e4bb7 100644
> --- a/grub-core/video/ieee1275.c
> +++ b/grub-core/video/ieee1275.c
> @@ -351,9 +351,12 @@ static struct grub_video_adapter
> grub_video_ieee1275_adapter =3D
>
>  GRUB_MOD_INIT(ieee1275_fb)
>  {
> -  find_display ();
> -  if (display)
> -    grub_video_register (&grub_video_ieee1275_adapter);
> +  if (! grub_ieee1275_test_flag
> (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT))
> +    {
> +      find_display ();
> +      if (display)
> +        grub_video_register (&grub_video_ieee1275_adapter);
> +    }
>  }
>
>  GRUB_MOD_FINI(ieee1275_fb)
> diff --git a/include/grub/ieee1275/ieee1275.h
> b/include/grub/ieee1275/ieee1275.h
> index 4f6e6aaa0..db0ec5f4c 100644
> --- a/include/grub/ieee1275/ieee1275.h
> +++ b/include/grub/ieee1275/ieee1275.h
> @@ -145,6 +145,8 @@ enum grub_ieee1275_flag
>    GRUB_IEEE1275_FLAG_POWER_VM,
>
>    GRUB_IEEE1275_FLAG_POWER_KVM,
> +
> +  GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT
>  };
>
>  extern int EXPORT_FUNC(grub_ieee1275_test_flag) (enum grub_ieee1275_flag
> flag);
> --
> 2.46.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000a20e9006235ae98b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">This needs a detailed comment in quirks code as to why we=
 disable video mode.</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Le lun. 30 sept. 2024, 20:47, Leo Sandoval &lt;<a href=
=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">From: Paulo Flabiano Smorigo &=
lt;<a href=3D"mailto:pfsmorigo@br.ibm.com" target=3D"_blank" rel=3D"norefer=
rer">pfsmorigo@br.ibm.com</a>&gt;<br>
<br>
Should fix the problem in bugzilla:<br>
<a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D973205" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">https://bugzilla.redhat.com/show_bug.=
cgi?id=3D973205</a><br>
<br>
Signed-off-by: Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmorigo@br.ib=
m.com" target=3D"_blank" rel=3D"noreferrer">pfsmorigo@br.ibm.com</a>&gt;<br=
>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" ta=
rget=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/ieee1275/cmain.c=C2=A0 | 5 ++++-<br>
=C2=A0grub-core/video/ieee1275.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 9 ++++++---<br=
>
=C2=A0include/grub/ieee1275/ieee1275.h | 2 ++<br>
=C2=A03 files changed, 12 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/ieee1275/cmain.c b/grub-core/kern/ieee1275/cmai=
n.c<br>
index e74de3248..810a089a9 100644<br>
--- a/grub-core/kern/ieee1275/cmain.c<br>
+++ b/grub-core/kern/ieee1275/cmain.c<br>
@@ -89,7 +89,10 @@ grub_ieee1275_find_options (void)<br>
=C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (rc &gt;=3D 0 &amp;&amp; grub_strncmp (tmp, &quot;IBM&quot;=
, 3) =3D=3D 0)<br>
-=C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_=
FOR_DISKS);<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_NO_TREE_SC=
ANNING_FOR_DISKS);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_DISABLE_VI=
DEO_SUPPORT);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0/* Old Macs have no key repeat, newer ones have fully working =
one.<br>
=C2=A0 =C2=A0 =C2=A0 The ones inbetween when repeated key generates an esca=
oe sequence<br>
diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c<br>
index ca3d3c3b2..5592e4bb7 100644<br>
--- a/grub-core/video/ieee1275.c<br>
+++ b/grub-core/video/ieee1275.c<br>
@@ -351,9 +351,12 @@ static struct grub_video_adapter grub_video_ieee1275_a=
dapter =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(ieee1275_fb)<br>
=C2=A0{<br>
-=C2=A0 find_display ();<br>
-=C2=A0 if (display)<br>
-=C2=A0 =C2=A0 grub_video_register (&amp;grub_video_ieee1275_adapter);<br>
+=C2=A0 if (! grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUP=
PORT))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 find_display ();<br>
+=C2=A0 =C2=A0 =C2=A0 if (display)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_video_register (&amp;grub_video_ieee1275_=
adapter);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(ieee1275_fb)<br>
diff --git a/include/grub/ieee1275/ieee1275.h b/include/grub/ieee1275/ieee1=
275.h<br>
index 4f6e6aaa0..db0ec5f4c 100644<br>
--- a/include/grub/ieee1275/ieee1275.h<br>
+++ b/include/grub/ieee1275/ieee1275.h<br>
@@ -145,6 +145,8 @@ enum grub_ieee1275_flag<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_POWER_VM,<br>
<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_POWER_KVM,<br>
+<br>
+=C2=A0 GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT<br>
=C2=A0};<br>
<br>
=C2=A0extern int EXPORT_FUNC(grub_ieee1275_test_flag) (enum grub_ieee1275_f=
lag flag);<br>
-- <br>
2.46.1<br>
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

--000000000000a20e9006235ae98b--


--===============3512123563775546437==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3512123563775546437==--

