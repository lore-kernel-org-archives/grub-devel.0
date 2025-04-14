Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85230C369B2
	for <grub-devel@archiver.kernel.org>; Mon, 14 Apr 2025 09:47:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4GPW-00079q-Pt; Mon, 14 Apr 2025 05:47:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4GPS-00078A-L5
 for grub-devel@gnu.org; Mon, 14 Apr 2025 05:47:22 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4GPQ-0000km-Lx
 for grub-devel@gnu.org; Mon, 14 Apr 2025 05:47:22 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-30c461a45f8so36334041fa.1
 for <grub-devel@gnu.org>; Mon, 14 Apr 2025 02:47:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744624038; x=1745228838; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=6ZaJZ3ttqzpAWr1DLui3OJCul4NLJMy2bYqXWZTtkz8=;
 b=Rbykt7vBEXt7NYDcMEki2PJircN79eA6A+bKbUoBL+CAX0SdUMk7poz7TPi93V6wa5
 H7neBk0i+7U2ebLfGmSCnWJcjk71Yv7AQZw+pS2bS+1t9iE8C9GgaQZs4iURA7hE4k6P
 oA7BaBwTV27deZcDP+X3K2ERN7MOUN/5PhG8vZCxVj+I2zhJnmR2Rzwf6CA3tauWt7Bh
 RDkYiF9Lw6Z1rJnUyNHbEN6/29T4q7m0hn0FmwbGq8LJXjtIngGqYqlpRah63UobAS3d
 4in0ojZcgrs1rvmdWNo4FGe6CmzAbRIJZdXO+/s3HDuiQOkLJR9S0A4QaaqucLVg9BoN
 hHWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744624038; x=1745228838;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=6ZaJZ3ttqzpAWr1DLui3OJCul4NLJMy2bYqXWZTtkz8=;
 b=g6QJuIVR625Bi8XUIoW/tH7+TgtXNUd3nxUoSCCNO5WZWosogsbqSfKm5Vf0K0+tcj
 SBT6fBaqQpYvvT4GRN3OXex8CjML/weGJ3skGWl7bKopohDWrzVTbmCxEspE554zdvGD
 b7eZtcRyj3ogZm9NzjORSN4QCXiwwQHzeHOtEILCRArZB0VoKHAG7S+Jo2QKhXEfvS8g
 eFeHL74+Q73Zgm3AhBaVuuuMWjkt8wh9uvakxPQQd6+tcLm+lBwsPn2IbXS1oj1V9xLH
 tSV1gY1WuWU312buT+xvyl7RYI5+Lnpicf3WtOb9VCxVsrvHv1ejr4t3tRGe2K+sbNR6
 C1sg==
X-Gm-Message-State: AOJu0YyvxkjFrrhfBRRFLsKjaPVVFHGor5SYTvcoSCRQTUYoid8aMNPl
 WqDf2dRjrjT1coCbh+uj95EQhE96wz/wMEzJUJa4jPpXQ/pSDv5Mes9PfXUoZVTSU6VYJbgBqEa
 RxYKPq+vDFMNqVStJfPpnlxi/BibY9Q==
X-Gm-Gg: ASbGnct6SGEAqmIxgO9pqjn2fgue8604mhrIuCJB9ShctB1hxloi5hyYcd8c43nOJGz
 YyZ61bY40DORRC3gCoi8cg95cz9DLVxdvQXFOaUIT7u1NXmYPvQ98n5l4/H7dCsQvpkrH9458+f
 +06M204YRtGSagkUZw/evdCK4=
X-Google-Smtp-Source: AGHT+IHrZS3/Xf6zJxFaGFispSrXlwWXRIxtXVj6UHIW19rxGyYT1rTydN1FRqqMLi4DS7uOB0LWUua/b3Mcqt1+syM=
X-Received: by 2002:a05:651c:905:b0:30b:cc6a:fff7 with SMTP id
 38308e7fff4ca-310499d1794mr32858431fa.6.1744624037398; Mon, 14 Apr 2025
 02:47:17 -0700 (PDT)
MIME-Version: 1.0
References: <20240621081919.212329-1-rmetrich@redhat.com>
In-Reply-To: <20240621081919.212329-1-rmetrich@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 14 Apr 2025 12:47:05 +0300
X-Gm-Features: ATxdqUHC5_okLLMLNraqsUEpvmNmW5ZeQOlJevOrlRn2oPClPEVfbJ5TzvbVzo8
Message-ID: <CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmail.com>
Subject: Re: [PATCH v1] grub-probe: detect DDF container similar to IMSM
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>, 
 Daniel Kiper <dkiper@net-space.pl>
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
Content-Type: multipart/mixed; boundary="===============4701603057294293836=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4701603057294293836==
Content-Type: multipart/alternative; boundary="000000000000040f6b0632b9f0dd"

--000000000000040f6b0632b9f0dd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 21 juin 2024, 11:21, Renaud M=C3=A9trich <rmetrich@redhat.com> a =
=C3=A9crit :

> DDF and IMSM are very similar in handling, especially these should not
> be considered as RAID abstraction.
> This fixes the requirement of having a device map when probing DDF
> containers.
>
Do you mean that DDF is handled by BIOS/UEFI? If so, looks good. Can you
add this to commit message?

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

--000000000000040f6b0632b9f0dd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div class=3D"gmail_qu=
ote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 21=
 juin 2024, 11:21, Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@redha=
t.com">rmetrich@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">DDF and IMSM are very similar in handling, especially t=
hese should not<br>
be considered as RAID abstraction.<br>
This fixes the requirement of having a device map when probing DDF<br>
containers.<br></blockquote></div></div><div dir=3D"auto">Do you mean that =
DDF is handled by BIOS/UEFI? If so, looks good. Can you add this to commit =
message?</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_conta=
iner"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
<br>
Fixes <a href=3D"https://issues.redhat.com/browse/RHEL-44336" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://issues.redhat.com/browse/RHEL-44=
336</a><br>
<br>
Signed-off-by: Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@redhat.co=
m" target=3D"_blank" rel=3D"noreferrer">rmetrich@redhat.com</a>&gt;<br>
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
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000040f6b0632b9f0dd--


--===============4701603057294293836==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4701603057294293836==--

