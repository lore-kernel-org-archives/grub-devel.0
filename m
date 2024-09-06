Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7EE6DCE7AA5
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 02:12:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smOSd-0003ya-Rb; Thu, 05 Sep 2024 22:12:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1smOSb-0003r8-Tx
 for grub-devel@gnu.org; Thu, 05 Sep 2024 22:12:29 -0400
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1smOSa-0006n8-4k
 for grub-devel@gnu.org; Thu, 05 Sep 2024 22:12:29 -0400
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-6cdae28014dso11457737b3.1
 for <grub-devel@gnu.org>; Thu, 05 Sep 2024 19:12:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725588747; x=1726193547; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=5i1DMhJdMdrZ00zXqrI6MKsb4Tuex+/WAGmYkQcDCwo=;
 b=Y8UDxQUmP6w3e0tlhpqGzNtSo4mpfW9KuThOdzJPFqsBhIDANKPVdlrvEh8OHO36yd
 9GhNj4lB+tkULjxwHF7E4ccPiBmUq0CiUpyeywilqerI8OTvGLDzAuGVaHzXa+tRRT7t
 yDbtBaRvTY6/IaToran61orJh3HPteOeGA/QzrUeuflju/xJLMgCdf6zppOC0I/F0Tb7
 spQ7T8hKc9BBrbV2NWxXkfQPt4WA2gPch4fQU4Wl5wtO0cE0vorqSZnzG7OLtkOkQQ+z
 TOAEXhO5eVLuWvKgMKyXc0WalWnT6tiodd2FzxNZpFusggy8asZqoOlIzLecKXVzBaJ8
 e/wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725588747; x=1726193547;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5i1DMhJdMdrZ00zXqrI6MKsb4Tuex+/WAGmYkQcDCwo=;
 b=SI4na4+aL00pH30r/mRZIcRfykbqVI+I/pt6FMGD+FXFF6HefmPm8zesjtmDC1+jYf
 ShygKEBfNqxucQvpUc3g/y814pYUyWzL5vH2Bwfd3vrarWZA0pPpoINQwhpCWGE/sDK0
 EmDVfAxCMCeq4hvrsCWMMRzL1kABWgGU5JbLRwtqak6MDVGlVIQrkExwd6szOe3fMPrM
 vtvtZCr+HNBChR4UzHCFq2qvEC0jTQnVgv1aLnyat5J8Uy7e5VY/bYcazTB5WVvzVW0f
 jiWh5x+4SDWN3M2NSpCtSa9Ke3zYxLDIDkbnuf9A4UH3Thjl7yjkJ8Yq+4NlOoXX2v5O
 omcw==
X-Gm-Message-State: AOJu0YxeWgMAGIITR/jqodDCS8Pbhai6bVoyX+Zf02weKjX3eL/yoRsQ
 T+hwqHQ0bf++xVe193krPnHSw/WvliIcJ0kjPrvVPHFjr42dJyr6KZ0fiHcwwpA6ndTrgUI4nd8
 mpvlY3eZOjEhcbHjhaZYxphLGrzw=
X-Google-Smtp-Source: AGHT+IFwq3hFcoThPfDhJuy5QacrYOjnayunCpKLnUiq+TysZqYuhyIjo6LiDT9f9cJvM0uiWKARnKpN/m8cQioXO+Q=
X-Received: by 2002:a05:690c:5084:b0:66b:c28b:f234 with SMTP id
 00721157ae682-6db445f36ffmr9236867b3.21.1725588746575; Thu, 05 Sep 2024
 19:12:26 -0700 (PDT)
MIME-Version: 1.0
References: <20240906013711.375113-1-development@efficientek.com>
In-Reply-To: <20240906013711.375113-1-development@efficientek.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 5 Sep 2024 21:12:15 -0500
Message-ID: <CA+04=Dbh58q7Bsw=76ekky+9a85DVWQmZ7yj5zvaAjrJ4_8BiA@mail.gmail.com>
Subject: Re: [PATCH] docs: Fix incorrect and potentially confusing language
 and minor formatting
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x112b.google.com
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
Content-Type: multipart/mixed; boundary="===============2223315526277121031=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2223315526277121031==
Content-Type: multipart/alternative; boundary="00000000000044ae97062169f023"

--00000000000044ae97062169f023
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for fixing these, I=E2=80=99m not an official maintainer but looks g=
ood to
me!

Sincerely,
Andrew Hamilton

On Thu, Sep 5, 2024 at 8:37=E2=80=AFPM Glenn Washburn <development@efficien=
tek.com>
wrote:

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

--00000000000044ae97062169f023
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Thanks for fixing these, I=E2=80=99m not an official main=
tainer but looks good to me!</div><div dir=3D"auto"><br></div><div dir=3D"a=
uto">Sincerely,</div><div dir=3D"auto">Andrew Hamilton</div><div><br><div c=
lass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Sep 5, 2=
024 at 8:37=E2=80=AFPM Glenn Washburn &lt;<a href=3D"mailto:development@eff=
icientek.com">development@efficientek.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-widt=
h:1px;border-left-style:solid;padding-left:1ex;border-left-color:rgb(204,20=
4,204)">Signed-off-by: Glenn Washburn &lt;<a href=3D"mailto:development@eff=
icientek.com" target=3D"_blank">development@efficientek.com</a>&gt;<br>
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
</blockquote></div></div>

--00000000000044ae97062169f023--


--===============2223315526277121031==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2223315526277121031==--

