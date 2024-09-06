Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E7DDCE7AA5
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 02:57:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smP9V-000228-Je; Thu, 05 Sep 2024 22:56:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1smP9T-00021c-J6
 for grub-devel@gnu.org; Thu, 05 Sep 2024 22:56:47 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1smP9R-0002yb-MP
 for grub-devel@gnu.org; Thu, 05 Sep 2024 22:56:47 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2f64cc05564so16722401fa.2
 for <grub-devel@gnu.org>; Thu, 05 Sep 2024 19:56:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725591403; x=1726196203; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=UdHNXYHmJbYWVnOR4jLG8UVChtn6kn8Z9heiqglKmuY=;
 b=RYRCpjEdcH6VcayKgX4au2Qhbc3xI1n44MP2yw+HkRVwFWEJlYPEGpJeAb2OnhJOAN
 dNI8u9z+SiZ9qLZRWI4U3ZedpOW/cdKaBwYVM87WYdiD4ZbrwYCJr5uF2qdKCrX/MS4X
 N0lw7AOrC1ShYpIq9lRGAhyibsEnlVTi+moArRaqV0Hw+ILWebPeR8W4GKv9HvLuZ6+Q
 1Lk/cMejoA7+7BucnD8/OD7ZFaNSNlnE3BJ7jmJlm2+ehXxNJpeeuGA7W979KO/DX1RT
 l47diyIiNybR5M/7CSDQ4OUg3rkXFfQtFJEzn+75+An35Ku+5evuxv6ljfreNpoXDssq
 mOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725591403; x=1726196203;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=UdHNXYHmJbYWVnOR4jLG8UVChtn6kn8Z9heiqglKmuY=;
 b=UgCWb4G+xWbT8UvrxiIW0kwDQjfUMuueTg/x3XafX2K2O8FC/qYU11QrxCuP3wFon5
 79YdqpnqHHyNWFpg+EzA86qOtdA9kiyJmHZeEO3lS8WPya54nMsje0k4vWf6md7U/Gz3
 +5pzb7MruUG6orWgdT8LKONwFqadqlqsNS7mnH+33x57XjwPKdcG3M2weFYP2Md+QyuS
 q0Xar5CLvlW1EE31U+HJppeSdxNISiDC8LbDI2APZzGTqzul9Oki5KLgY3rWz8OYAo9u
 hQt8TaUNB5num8Vfx8HW9Wc1bZcCl0byK4twO2Qe5kjRZwaNdCm2U4SKstb//siTbD5d
 AQQw==
X-Gm-Message-State: AOJu0Yxm16OWIWuYEerNy0rvuredTBIHAz8NN2js8kb2Wimr1ACMmsNO
 zwmobj2z11i8BX3MuHQq6tdEhX8gwUvQVWKgrEM7PbSRvjAIA1vjEiGuA55YsfzjJERrR+KbkKp
 vs4eZbRmMTYQsPsHeKkzKL+ZydDb/7ENP
X-Google-Smtp-Source: AGHT+IEBNW6zOR8J4mQpmmub1ECi3NrpZYnYOctqAd6TLhBC17JGliBBYGwR/LcI3wrMKgLmXF3jknkuRTXKwzwmnCY=
X-Received: by 2002:a2e:5109:0:b0:2f5:806:5cee with SMTP id
 38308e7fff4ca-2f751ec7daamr4965501fa.11.1725591402224; Thu, 05 Sep 2024
 19:56:42 -0700 (PDT)
MIME-Version: 1.0
References: <20240906013711.375113-1-development@efficientek.com>
In-Reply-To: <20240906013711.375113-1-development@efficientek.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Sep 2024 05:56:31 +0300
Message-ID: <CAEaD8JOMWT=Wro3LZWBHVnsY=ORzzVP9UGZ8iOWm-C5fTWWgHw@mail.gmail.com>
Subject: Re: [PATCH] docs: Fix incorrect and potentially confusing language
 and minor formatting
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============3757941522068619624=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3757941522068619624==
Content-Type: multipart/alternative; boundary="0000000000008ea53906216a8eed"

--0000000000008ea53906216a8eed
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: phcoder@gmail.com

Le ven. 6 sept. 2024, 04:38, Glenn Washburn <development@efficientek.com> a
=C3=A9crit :

> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  docs/grub.texi | 15 +++++++--------
>  1 file changed, 7 insertions(+), 8 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 63e796a3a738..e6e5efa05e6c 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4538,11 +4538,12 @@ files.
>
>  @node emunet_module
>  @section emunet
> -This module provides support for an emulated network card in GRUB.
> +This module provides support for networking in GRUB on the emu platform.
>
>  @node emupci_module
>  @section emupci
> -This module provides support for an emulated PCI bus in GRUB.
> +This module provides support for accessing the PCI bus in GRUB on the em=
u
> +platform.
>
>  @node erofs_module
>  @section erofs
> @@ -4784,8 +4785,8 @@ image support, and icon support.
>
>  @node gfxterm_module
>  @section gfxterm
> -This module provides support for displaying a graphical terminal
> interface from
> -GRUB.
> +This module provides support for displaying a terminal and menu interfac=
e
> from
> +GRUB using graphics mode.
>
>  @node gfxterm_background_module
>  @section gfxterm_background
> @@ -5105,8 +5106,7 @@ at the time of writing.
>  @node memdisk_module
>  @section memdisk
>  This module provides support for a memdisk device. A memdisk is a memory
> mapped
> -emulated disk likely only possible in legacy environment such as with a
> legacy
> -BIOS operating in 16-bit mode.
> +emulated disk.
>
>  @node memrw_module
>  @section memrw
> @@ -5475,8 +5475,7 @@ like interface to some GRUB internal data.
>
>  @node progress_module
>  @section progress
> -This module provides support for showing file loading progress to the
> -terminal.
> +This module provides support for showing file loading progress to the
> terminal.
>
>  @node pxe_module
>  @section pxe
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000008ea53906216a8eed
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-by: <a href=3D"mailto:phcoder@gmail.com">phcoder=
@gmail.com</a></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le ven. 6 sept. 2024, 04:38, Glenn Washburn &lt;<a href=3D"=
mailto:development@efficientek.com">development@efficientek.com</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Signed-off-by: Gl=
enn Washburn &lt;<a href=3D"mailto:development@efficientek.com" target=3D"_=
blank" rel=3D"noreferrer">development@efficientek.com</a>&gt;<br>
---<br>
=C2=A0docs/grub.texi | 15 +++++++--------<br>
=C2=A01 file changed, 7 insertions(+), 8 deletions(-)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 63e796a3a738..e6e5efa05e6c 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -4538,11 +4538,12 @@ files.<br>
<br>
=C2=A0@node emunet_module<br>
=C2=A0@section emunet<br>
-This module provides support for an emulated network card in GRUB.<br>
+This module provides support for networking in GRUB on the emu platform.<b=
r>
<br>
=C2=A0@node emupci_module<br>
=C2=A0@section emupci<br>
-This module provides support for an emulated PCI bus in GRUB.<br>
+This module provides support for accessing the PCI bus in GRUB on the emu<=
br>
+platform.<br>
<br>
=C2=A0@node erofs_module<br>
=C2=A0@section erofs<br>
@@ -4784,8 +4785,8 @@ image support, and icon support.<br>
<br>
=C2=A0@node gfxterm_module<br>
=C2=A0@section gfxterm<br>
-This module provides support for displaying a graphical terminal interface=
 from<br>
-GRUB.<br>
+This module provides support for displaying a terminal and menu interface =
from<br>
+GRUB using graphics mode.<br>
<br>
=C2=A0@node gfxterm_background_module<br>
=C2=A0@section gfxterm_background<br>
@@ -5105,8 +5106,7 @@ at the time of writing.<br>
=C2=A0@node memdisk_module<br>
=C2=A0@section memdisk<br>
=C2=A0This module provides support for a memdisk device. A memdisk is a mem=
ory mapped<br>
-emulated disk likely only possible in legacy environment such as with a le=
gacy<br>
-BIOS operating in 16-bit mode.<br>
+emulated disk.<br>
<br>
=C2=A0@node memrw_module<br>
=C2=A0@section memrw<br>
@@ -5475,8 +5475,7 @@ like interface to some GRUB internal data.<br>
<br>
=C2=A0@node progress_module<br>
=C2=A0@section progress<br>
-This module provides support for showing file loading progress to the<br>
-terminal.<br>
+This module provides support for showing file loading progress to the term=
inal.<br>
<br>
=C2=A0@node pxe_module<br>
=C2=A0@section pxe<br>
-- <br>
2.34.1<br>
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

--0000000000008ea53906216a8eed--


--===============3757941522068619624==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3757941522068619624==--

