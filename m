Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12EF7E82CD6
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 20:41:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlbLa-0001uB-QG; Wed, 27 Sep 2023 16:41:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlbLX-0001u1-6u
 for grub-devel@gnu.org; Wed, 27 Sep 2023 16:41:23 -0400
Received: from mail-vk1-xa2b.google.com ([2607:f8b0:4864:20::a2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlbLU-0004lY-It
 for grub-devel@gnu.org; Wed, 27 Sep 2023 16:41:22 -0400
Received: by mail-vk1-xa2b.google.com with SMTP id
 71dfb90a1353d-496d3e18f19so4669651e0c.2
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 13:41:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695847279; x=1696452079; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DiM9T6HkSm0MBEiE5oUajKnhp4ubGWW/kUYhm1Dmlx4=;
 b=HnGNWU8cPhE97r/3SbOxV24eanQwPVAbSSLTb1zT8rb7u8Ek6B2kPXJtLo+vJLsVVr
 n81TVxL2PYOz5QPyQXGAirsMDGqHn41HgYtpcvrIfs07BA2tZ/JhRzC2RaJy1a6AMJaV
 9qqY3RtlCmJr/hm2f2X3YDjGJvYQuCsv0xrBtCh7cWnfrHHf/BvoDsO+69Uxhvwjb6i7
 fuMqyWRyx6vR7rorEvl4dpSw7enFpPpFpIfsjEia9cxIYDjOqVBK8ZoTkqRIlPIDbpY8
 P5owYz7r55N30OK71a+vlDnY3k9xOc4+P2LwND1wiHMWtUS924wfxk/ytzulJwHgeTg5
 4tug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695847279; x=1696452079;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=DiM9T6HkSm0MBEiE5oUajKnhp4ubGWW/kUYhm1Dmlx4=;
 b=jxT+oMv8umqOfCfSwX+oi/EGwGbPwZlm8DZy6vy6C/lFbfUmvHRINDBeFGc3ri0Gfu
 MUobSHuoCCoNtd4liEmHSoU/O7WZXJuIvRpyHt7opnngjJH+le8Ip2lmfwCOKxuF8SBd
 8Rb6H9VygzD+nRDLkKPOdb2iFJKRQPgeXwe9sR4pPKZ6cLkfgJdYwGBDB06gq/QU/gZ4
 474ULS4EEPj94ZITmLSZkGfgf6pu/XRU81Ulh1nB6eNyMY/E+lW1gkHF8EjjymoRb3iq
 jJhk/Lekkb7288Nv8xD7oT310/KWxPyvSdFiv/bVielHF8TyTKqoRVwIO2C1+y0qI60M
 mXTw==
X-Gm-Message-State: AOJu0YxZURHMvrSl0C/tHrZIdyNwDPUt6FL+bxPCwOSLH0xtVxqOMUUA
 5kVsUX2vPFdD0Z7ulEkM5JoXaRznIwjG0T2a38X7KUC/gm3Yiw==
X-Google-Smtp-Source: AGHT+IFbTqRu1LLia1ff+ZKv3Sc82LRCCw9trNcUyyOJjwFWVlwp0FF1CsmJaJmUb0PCQZdQXTns8sk4uRej2tnR5yI=
X-Received: by 2002:a1f:6283:0:b0:495:dc43:7440 with SMTP id
 w125-20020a1f6283000000b00495dc437440mr3184733vkb.9.1695847278870; Wed, 27
 Sep 2023 13:41:18 -0700 (PDT)
MIME-Version: 1.0
References: <2dc8c8a0-c52a-4a1d-8112-a3a628df1df6@gmx.de>
 <20230927162523.664433-1-darkpenguin@posteo.de>
In-Reply-To: <20230927162523.664433-1-darkpenguin@posteo.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 27 Sep 2023 22:41:07 +0200
Message-ID: <CAEaD8JMrL3ih3HcnzSuk25EcEuPJLo1jWpXPeM3+vMEJSKqrsw@mail.gmail.com>
Subject: Re: [PATCH] Allow specifying the boot device by its label instead of
 UUID
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2b;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa2b.google.com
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
Content-Type: multipart/mixed; boundary="===============7226878278469836699=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7226878278469836699==
Content-Type: multipart/alternative; boundary="000000000000a6868706065d368e"

--000000000000a6868706065d368e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 27 sept. 2023, 18:26, darkpenguin <darkpenguin@posteo.de> a =C3=A9c=
rit :

> Here it is, as a single patch, and in reply to the corresponding thread
> this time!
>
> ---
>  util/grub-mkconfig.in     |  1 +
>  util/grub-mkconfig_lib.in | 14 +++++++++++---
>  util/grub.d/10_linux.in   |  3 +++
>  3 files changed, 15 insertions(+), 3 deletions(-)
>
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index 32c480dae..fb5000d3f 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -244,6 +244,7 @@ export GRUB_DEFAULT \
>    GRUB_DISABLE_UUID \
>    GRUB_DISABLE_LINUX_UUID \
>    GRUB_DISABLE_LINUX_PARTUUID \
> +  GRUB_ENABLE_LINUX_LABEL \
>    GRUB_DISABLE_RECOVERY \
>    GRUB_VIDEO_BACKEND \
>    GRUB_GFXMODE \
> diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> index 08953287c..dd726c4b3 100644
> --- a/util/grub-mkconfig_lib.in
> +++ b/util/grub-mkconfig_lib.in
> @@ -158,14 +158,22 @@ prepare_grub_to_access_device ()
>    fi
>    if [ "x${GRUB_DISABLE_UUID}" !=3D "xtrue" ] && fs_uuid=3D"`"${grub_pro=
be}"
> --device $@ --target=3Dfs_uuid 2> /dev/null`" ; then
>      hints=3D"`"${grub_probe}" --device $@ --target=3Dhints_string 2>
> /dev/null`" || hints=3D
> +
> +    if [ "x${GRUB_ENABLE_LINUX_LABEL}" =3D "xtrue" ] \
> +        && [ -b "/dev/disk/by-label/$(blkid -l -t UUID=3D${fs_uuid} -s
> LABEL -o value)" ]; then
> +      device=3D"--label $(blkid -l -t UUID=3D${fs_uuid} -s LABEL -o valu=
e)"
>

When you're outputting labels please avoid using UUIDs for anything. One
use case for labels is when for some reason you have 2 filesystems with the
same UUID but different labels. Granted this is a rare use case but if we
go label route at all we can cover it as well. You already have the name of
the device node, so you can just use it.

>

>

--000000000000a6868706065d368e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 27 sept. 2023, 18:26, darkpenguin &lt;<a href=
=3D"mailto:darkpenguin@posteo.de">darkpenguin@posteo.de</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">Here it is, as a single pa=
tch, and in reply to the corresponding thread this time!<br>
<br>
---<br>
=C2=A0util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a>=C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a> | 14 +++++++++++---<br>
=C2=A0util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a>=C2=A0 =C2=A0|=C2=A0 3 +++<br>
=C2=A03 files changed, 15 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">grub-mkconfig.in</a> b/util/<a href=3D"http://gr=
ub-mkconfig.in" rel=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconf=
ig.in</a><br>
index 32c480dae..fb5000d3f 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a><br>
@@ -244,6 +244,7 @@ export GRUB_DEFAULT \<br>
=C2=A0 =C2=A0GRUB_DISABLE_UUID \<br>
=C2=A0 =C2=A0GRUB_DISABLE_LINUX_UUID \<br>
=C2=A0 =C2=A0GRUB_DISABLE_LINUX_PARTUUID \<br>
+=C2=A0 GRUB_ENABLE_LINUX_LABEL \<br>
=C2=A0 =C2=A0GRUB_DISABLE_RECOVERY \<br>
=C2=A0 =C2=A0GRUB_VIDEO_BACKEND \<br>
=C2=A0 =C2=A0GRUB_GFXMODE \<br>
diff --git a/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">grub-mkconfig_lib.in</a> b/util/<a href=3D"h=
ttp://grub-mkconfig_lib.in" rel=3D"noreferrer noreferrer" target=3D"_blank"=
>grub-mkconfig_lib.in</a><br>
index 08953287c..dd726c4b3 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a><br>
@@ -158,14 +158,22 @@ prepare_grub_to_access_device ()<br>
=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0if [ &quot;x${GRUB_DISABLE_UUID}&quot; !=3D &quot;xtrue&quot; =
] &amp;&amp; fs_uuid=3D&quot;`&quot;${grub_probe}&quot; --device $@ --targe=
t=3Dfs_uuid 2&gt; /dev/null`&quot; ; then<br>
=C2=A0 =C2=A0 =C2=A0hints=3D&quot;`&quot;${grub_probe}&quot; --device $@ --=
target=3Dhints_string 2&gt; /dev/null`&quot; || hints=3D<br>
+<br>
+=C2=A0 =C2=A0 if [ &quot;x${GRUB_ENABLE_LINUX_LABEL}&quot; =3D &quot;xtrue=
&quot; ] \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; [ -b &quot;/dev/disk/by-label/$(blk=
id -l -t UUID=3D${fs_uuid} -s LABEL -o value)&quot; ]; then<br>
+=C2=A0 =C2=A0 =C2=A0 device=3D&quot;--label $(blkid -l -t UUID=3D${fs_uuid=
} -s LABEL -o value)&quot;<br></blockquote></div></div><div dir=3D"auto"><b=
r></div><div dir=3D"auto">When you&#39;re outputting labels please avoid us=
ing UUIDs for anything. One use case for labels is when for some reason you=
 have 2 filesystems with the same UUID but different labels. Granted this i=
s a rare use case but if we go label route at all we can cover it as well. =
You already have the name of the device node, so you can just use it.</div>=
<div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto"><di=
v class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br>
</blockquote></div></div></div>

--000000000000a6868706065d368e--


--===============7226878278469836699==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7226878278469836699==--

