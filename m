Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8250C369B2
	for <grub-devel@archiver.kernel.org>; Mon, 14 Apr 2025 09:25:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4G43-0000GQ-B4; Mon, 14 Apr 2025 05:25:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1u4G40-0000El-EX
 for grub-devel@gnu.org; Mon, 14 Apr 2025 05:25:12 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1u4G3x-0003L0-QQ
 for grub-devel@gnu.org; Mon, 14 Apr 2025 05:25:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1744622707;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6UMmeQM0aoJs73H1pR1wotGlyQydj3yquiqI4jjlXvg=;
 b=ErhUsN3KIE7PiuXkeSG21h+jaN1bxjF2a1NvIk3MCqeptmWsLpdCvWo2qZnq5Huo1Br26/
 mHhPYWmlMt/TDQVX5Iy5DKORALs/RFE8WPOxYPSbLAIC9L/INad5glZnC6rzdJNOPJiwDq
 FjRdUmEuuvpuvEUYa6qz5281NHtbCxg=
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-50-y_PzB71GNvqQFMT5QXY8PQ-1; Mon, 14 Apr 2025 05:25:05 -0400
X-MC-Unique: y_PzB71GNvqQFMT5QXY8PQ-1
X-Mimecast-MFC-AGG-ID: y_PzB71GNvqQFMT5QXY8PQ_1744622705
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-af5329791f1so3516326a12.0
 for <grub-devel@gnu.org>; Mon, 14 Apr 2025 02:25:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744622704; x=1745227504;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=6UMmeQM0aoJs73H1pR1wotGlyQydj3yquiqI4jjlXvg=;
 b=QXUayX2zp/u7D3tNg77Pp7SAF4XA/uAvjh9SCNIr2b5bDYBfKnuRfcIadYKmBNp44s
 OC4QkO0sux2thealTSXMTJ1HN8vPYdXv80DiwCWsB1JidnePH7TIIkb6/79qErynOLlb
 DS8o/hvqVPghRnc/i7kyfTfscXknQSvirJfbaWkt4d1cx6GBfKnwDTxaQrtNiHgifPMK
 Fih4ziVPBf7EIuRt8r5sLALBwwRYgH2SNMFwUPxYePPa6UkLHCMi6x+uZZdxQYg8jfdB
 JSzK4umdBHEDWCZgMfj9jXXNLQptinjB9RzJb32ASbOt/Z5RK0h9t/Yqgu9jdbEC9Wbh
 j3vg==
X-Gm-Message-State: AOJu0YxraXxeIGzFKRQT5NCTut7luVc3MXhFo/NcjhuJHWa+hAhOcONK
 askOoR0jMM4jzVLRFn7keV2zSN3W25fDlhpWB+7wlfa1bzOW7EBhw4QbfYpzr90QSf4W71dgO5P
 /VOkBblUKGpCGwbEROU4N9kuYskdMCY5HLyd3VUHtfuL72PI/pzoKrLJXOrRzWRk5Fx7afWwM4K
 trjPXnLJWlKZE20JKOCfyEGJstSNKMWLk=
X-Gm-Gg: ASbGncvBWyHrIpmcT3WJKUQ8wmj3GYDUQXfOde8KQTKQbbBDK7DagrE3nycYPX655Wz
 oJj5mDY3wd/Ofsv3Ey5ONXtmzx7gYZ9RA+5QB+LzWdXIj70vpNnhkmOHzZHaDkiMFiHa0
X-Received: by 2002:a17:90b:50c3:b0:306:b593:455e with SMTP id
 98e67ed59e1d1-30823622593mr17442438a91.1.1744622703944; 
 Mon, 14 Apr 2025 02:25:03 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG3lvuCtb+tawnuX5Unzx7jfbdwu7+4gCQW1+pzkud8cljKYKRFnYw68pjCFH2ZQv5qxPfzNh+aadGXZs+QSXs=
X-Received: by 2002:a17:90b:50c3:b0:306:b593:455e with SMTP id
 98e67ed59e1d1-30823622593mr17442407a91.1.1744622703412; Mon, 14 Apr 2025
 02:25:03 -0700 (PDT)
MIME-Version: 1.0
References: <20240621081919.212329-1-rmetrich@redhat.com>
In-Reply-To: <20240621081919.212329-1-rmetrich@redhat.com>
Date: Mon, 14 Apr 2025 11:24:52 +0200
X-Gm-Features: ATxdqUHVbKP5b80H7_a5_cse8K7M2PrqICl6LMiSYqfbytdRhOD2uKnCDV3WQLs
Message-ID: <CA+tGYp7H2UxJFkSQQDW+rAUHrahi01VUyhR6=Y49qeSwHBhnLg@mail.gmail.com>
Subject: Re: [PATCH v1] grub-probe: detect DDF container similar to IMSM
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gzkMnxsjVt52qORLKN4Hm_7cpTulh40N6eTsTHUekrE_1744622705
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=-1,
 RCVD_IN_MSPIKE_WL=-0.01, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Marta Lewandowska via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>,
 =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>, dkiper@net-space.pl
Content-Type: multipart/mixed; boundary="===============0955901564650012236=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0955901564650012236==
Content-Type: multipart/alternative; boundary="00000000000081251d0632b9a0c8"

--00000000000081251d0632b9a0c8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel, Vladimir,
Could one of you please provide some feedback for Renaud's patch..?

thanks!
marta

On Fri, Jun 21, 2024 at 10:21=E2=80=AFAM Renaud M=C3=A9trich <rmetrich@redh=
at.com> wrote:

> DDF and IMSM are very similar in handling, especially these should not
> be considered as RAID abstraction.
> This fixes the requirement of having a device map when probing DDF
> containers.
>
> Fixes https://issues.redhat.com/browse/RHEL-44336
>
> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
> ---
>  grub-core/osdep/linux/getroot.c | 19 +++++++++++++------
>  1 file changed, 13 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/osdep/linux/getroot.c
> b/grub-core/osdep/linux/getroot.c
> index 7dd775d2a..0c6c12945 100644
> --- a/grub-core/osdep/linux/getroot.c
> +++ b/grub-core/osdep/linux/getroot.c
> @@ -119,7 +119,7 @@ struct btrfs_ioctl_search_args {
>                                 struct btrfs_ioctl_fs_info_args)
>
>  static int
> -grub_util_is_imsm (const char *os_dev);
> +grub_util_is_imsm_or_ddf (const char *os_dev);
>
>
>  #define ESCAPED_PATH_MAX (4 * PATH_MAX)
> @@ -635,10 +635,10 @@ out:
>  }
>
>  static int
> -grub_util_is_imsm (const char *os_dev)
> +grub_util_is_imsm_or_ddf (const char *os_dev)
>  {
>    int retry;
> -  int is_imsm =3D 0;
> +  int is_imsm_or_ddf =3D 0;
>    int container_seen =3D 0;
>    const char *dev =3D os_dev;
>
> @@ -699,10 +699,17 @@ grub_util_is_imsm (const char *os_dev)
>           if (strncmp (buf, "MD_METADATA=3Dimsm",
>                        sizeof ("MD_METADATA=3Dimsm") - 1) =3D=3D 0)
>             {
> -             is_imsm =3D 1;
> +             is_imsm_or_ddf =3D 1;
>               grub_util_info ("%s is imsm", dev);
>               break;
>             }
> +         if (strncmp (buf, "MD_METADATA=3Dddf",
> +                      sizeof ("MD_METADATA=3Dddf") - 1) =3D=3D 0)
> +           {
> +             is_imsm_or_ddf =3D 1;
> +             grub_util_info ("%s is ddf", dev);
> +             break;
> +           }
>         }
>
>        free (buf);
> @@ -713,7 +720,7 @@ grub_util_is_imsm (const char *os_dev)
>
>    if (dev !=3D os_dev)
>      free ((void *) dev);
> -  return is_imsm;
> +  return is_imsm_or_ddf;
>  }
>
>  char *
> @@ -1078,7 +1085,7 @@ grub_util_get_dev_abstraction_os (const char *os_de=
v)
>
>    /* Check for RAID.  */
>    if (!strncmp (os_dev, "/dev/md", 7) && ! grub_util_device_is_mapped
> (os_dev)
> -      && !grub_util_is_imsm (os_dev))
> +      && !grub_util_is_imsm_or_ddf (os_dev))
>      return GRUB_DEV_ABSTRACTION_RAID;
>    return GRUB_DEV_ABSTRACTION_NONE;
>  }
> --
> 2.45.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000081251d0632b9a0c8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Daniel, Vladimir,</div><div>Could one of you pleas=
e provide some feedback for Renaud&#39;s patch..?</div><div><br></div><div>=
thanks!</div><div>marta</div></div><br><div class=3D"gmail_quote gmail_quot=
e_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Jun 21, 2024 at =
10:21=E2=80=AFAM Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@redhat.=
com">rmetrich@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">DDF and IMSM are very similar in handling, especial=
ly these should not<br>
be considered as RAID abstraction.<br>
This fixes the requirement of having a device map when probing DDF<br>
containers.<br>
<br>
Fixes <a href=3D"https://issues.redhat.com/browse/RHEL-44336" rel=3D"norefe=
rrer" target=3D"_blank">https://issues.redhat.com/browse/RHEL-44336</a><br>
<br>
Signed-off-by: Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@redhat.co=
m" target=3D"_blank">rmetrich@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/osdep/linux/getroot.c | 19 +++++++++++++------<br>
=C2=A01 file changed, 13 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroo=
t.c<br>
index 7dd775d2a..0c6c12945 100644<br>
--- a/grub-core/osdep/linux/getroot.c<br>
+++ b/grub-core/osdep/linux/getroot.c<br>
@@ -119,7 +119,7 @@ struct btrfs_ioctl_search_args {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct btrfs_ioctl_fs_info_args)<br>
<br>
=C2=A0static int<br>
-grub_util_is_imsm (const char *os_dev);<br>
+grub_util_is_imsm_or_ddf (const char *os_dev);<br>
<br>
<br>
=C2=A0#define ESCAPED_PATH_MAX (4 * PATH_MAX)<br>
@@ -635,10 +635,10 @@ out:<br>
=C2=A0}<br>
<br>
=C2=A0static int<br>
-grub_util_is_imsm (const char *os_dev)<br>
+grub_util_is_imsm_or_ddf (const char *os_dev)<br>
=C2=A0{<br>
=C2=A0 =C2=A0int retry;<br>
-=C2=A0 int is_imsm =3D 0;<br>
+=C2=A0 int is_imsm_or_ddf =3D 0;<br>
=C2=A0 =C2=A0int container_seen =3D 0;<br>
=C2=A0 =C2=A0const char *dev =3D os_dev;<br>
<br>
@@ -699,10 +699,17 @@ grub_util_is_imsm (const char *os_dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (strncmp (buf, &quot;MD_METADATA=3Dim=
sm&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (&quot;MD_METADATA=3Dimsm&quot;) - 1) =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm_or_ddf =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;%s i=
s imsm&quot;, dev);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (strncmp (buf, &quot;MD_METADATA=3Ddd=
f&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sizeof (&quot;MD_METADATA=3Dddf&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm_or_ddf =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;%s i=
s ddf&quot;, dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0free (buf);<br>
@@ -713,7 +720,7 @@ grub_util_is_imsm (const char *os_dev)<br>
<br>
=C2=A0 =C2=A0if (dev !=3D os_dev)<br>
=C2=A0 =C2=A0 =C2=A0free ((void *) dev);<br>
-=C2=A0 return is_imsm;<br>
+=C2=A0 return is_imsm_or_ddf;<br>
=C2=A0}<br>
<br>
=C2=A0char *<br>
@@ -1078,7 +1085,7 @@ grub_util_get_dev_abstraction_os (const char *os_dev)=
<br>
<br>
=C2=A0 =C2=A0/* Check for RAID.=C2=A0 */<br>
=C2=A0 =C2=A0if (!strncmp (os_dev, &quot;/dev/md&quot;, 7) &amp;&amp; ! gru=
b_util_device_is_mapped (os_dev)<br>
-=C2=A0 =C2=A0 =C2=A0 &amp;&amp; !grub_util_is_imsm (os_dev))<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; !grub_util_is_imsm_or_ddf (os_dev))<br>
=C2=A0 =C2=A0 =C2=A0return GRUB_DEV_ABSTRACTION_RAID;<br>
=C2=A0 =C2=A0return GRUB_DEV_ABSTRACTION_NONE;<br>
=C2=A0}<br>
-- <br>
2.45.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000081251d0632b9a0c8--



--===============0955901564650012236==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0955901564650012236==--


