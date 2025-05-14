Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E64DFC3ABD8
	for <grub-devel@archiver.kernel.org>; Wed, 14 May 2025 12:42:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFBQi-0005kh-UI; Wed, 14 May 2025 08:41:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1uFBQf-0005kA-Gi
 for grub-devel@gnu.org; Wed, 14 May 2025 08:41:47 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1uFBQb-00064w-FS
 for grub-devel@gnu.org; Wed, 14 May 2025 08:41:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1747226497;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=C184u/ivc91N+lWViHqv8trCzAPv2flL0AZ/8w6M8PA=;
 b=TU0+/3U9eyBxouM+TLXHtRVoOe0uzQvaDDbppdXgctUCeGY54awjixhw2EKBOnMpfVLqeD
 4XZL585nck6uXiGYvOYBpuYvJfiAcj53LVrI2u61a8NCSiP+lIkL5x99d6YfC86n1g6DFe
 WrZNhjZt9USIGEdhuyaPNo/0um59JYM=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-52-TwEl-GcSMYiOAywD5sGA3g-1; Wed, 14 May 2025 08:41:36 -0400
X-MC-Unique: TwEl-GcSMYiOAywD5sGA3g-1
X-Mimecast-MFC-AGG-ID: TwEl-GcSMYiOAywD5sGA3g_1747226495
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-b0f807421c9so3592546a12.0
 for <grub-devel@gnu.org>; Wed, 14 May 2025 05:41:36 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747226495; x=1747831295;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=C184u/ivc91N+lWViHqv8trCzAPv2flL0AZ/8w6M8PA=;
 b=B6P99/C3gvDsY2QI3LJaIEJKgDULoT86rROdL62/zDCDqxqzCQqodj8326njhVeZhV
 Y9UGFh6HjX0dgR8XyHbb+JA8vE1YOaPoLWa4C86RnWtK0XJiSkeFt7otKFrEJ43I0AzX
 YVidA3mS54fwSTQqefUL+QOz70pjvQWDpGfBlP4z+c3CPNXikmIm4bT9do01T/Q2eDt2
 BRb/NsLRitfiR9zffcGYU7lKR+yu2M+pG8lYXufD5A7ofdjWhtJalte3Dfy+y1EHMFoV
 4imnnzp3sKjUjwGfAJxkwNO+YtKE8UlSvK189StQPO5tOjGq1stT/O6I9JXi8JH5GDVS
 ZuRw==
X-Gm-Message-State: AOJu0YwUZCn1di6gbSiWmJRs4CVE2h66uXfMlhAb3GxpZsK6oqSeGt8a
 /oD1nWwplHma/CL/3HoJARv0cLy5gEY6ddvKIe2naata+T5yEJIG7p2ncGHB2ab4qZnd71t73ZV
 8g64IPoqFT9An5hy4MPOLZi2+t+HuYN2iJFO6/2+ytSyr4XptplXxODgs9XUbwAdMgicXGhIWHT
 S24y+ndBJxYYK6sIx+dkNcpSRvuxH79VP14PJ3
X-Gm-Gg: ASbGnct7uVjU3rYG4q5nbRPeOeJ+B/FJUHGWcs+HKcOz2QLJEAViC5oyzOj20XpvvLE
 XWz34Ppf1wJOtxXYxuYHVBj7mEBx8o25IJpA2wpLLUaynDu2HSlxogBCZR8gTVHl8mHdz
X-Received: by 2002:a17:903:4b4f:b0:223:4537:65b1 with SMTP id
 d9443c01a7336-231981a27f4mr53852775ad.36.1747226494797; 
 Wed, 14 May 2025 05:41:34 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IE/V0JkXW0hmvqeywJ/3aweWUOTPmomTgSTostVTVW5BtF9tDtBSaBhFkEBXNpv1ZqOQRd8X01lr01AIn+HBco=
X-Received: by 2002:a17:903:4b4f:b0:223:4537:65b1 with SMTP id
 d9443c01a7336-231981a27f4mr53852365ad.36.1747226494226; Wed, 14 May 2025
 05:41:34 -0700 (PDT)
MIME-Version: 1.0
References: <20250424094328.243639-1-rmetrich@redhat.com>
In-Reply-To: <20250424094328.243639-1-rmetrich@redhat.com>
Date: Wed, 14 May 2025 14:41:23 +0200
X-Gm-Features: AX0GCFvQA7vK2dFm5nEn-QdRKrr3LssJ1Wtf0hzhXZfwzm9St70A3QDAaa7xPA0
Message-ID: <CA+tGYp7WDyAn7Vn9vHwGjjvOhG-o8Cc-kSdDfmgTMfsrXWZEoA@mail.gmail.com>
Subject: Re: [PATCH v2] grub-probe: detect DDF container similar to IMSM
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: F-anHSY5R2HGC8RrqUbcpRB-CLfJTIpPPeJ7eSZa02o_1747226495
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.686,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Cc: Marta Lewandowska <mlewando@redhat.com>
Content-Type: multipart/mixed; boundary="===============7291178604429633544=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7291178604429633544==
Content-Type: multipart/alternative; boundary="000000000000884e7a063517de44"

--000000000000884e7a063517de44
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel, Hi Vladimir,

Is this patch, with its new comment, ok for you now?
previous discussion which Renaud clarified in v2 comment:
https://lists.gnu.org/archive/html/grub-devel/2025-04/msg00250.html

thanks!
marta

On Thu, Apr 24, 2025 at 11:45=E2=80=AFAM Renaud M=C3=A9trich via Grub-devel=
 <
grub-devel@gnu.org> wrote:

> Similarly to Intel IMSM, there are BIOS and UEFI implementations that
> support DDF containers natively.
>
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
> 2.49.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000884e7a063517de44
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Daniel, Hi Vladimir,</div><div><br></div><div>Is t=
his patch, with its new comment, ok for you now?</div><div>previous discuss=
ion which Renaud clarified in v2 comment: <a href=3D"https://lists.gnu.org/=
archive/html/grub-devel/2025-04/msg00250.html">https://lists.gnu.org/archiv=
e/html/grub-devel/2025-04/msg00250.html</a></div><div><br></div><div>thanks=
!</div><div>marta</div></div><br><div class=3D"gmail_quote gmail_quote_cont=
ainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Apr 24, 2025 at 11:45=
=E2=80=AFAM Renaud M=C3=A9trich via Grub-devel &lt;<a href=3D"mailto:grub-d=
evel@gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">Similarly to Intel IMSM, there are BIOS an=
d UEFI implementations that<br>
support DDF containers natively.<br>
<br>
DDF and IMSM are very similar in handling, especially these should not<br>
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
2.49.0<br>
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

--000000000000884e7a063517de44--



--===============7291178604429633544==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7291178604429633544==--


