Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1941ECA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 20:39:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upC4I-0006E0-Hu; Thu, 21 Aug 2025 16:39:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upC4H-0006Da-2G
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:39:29 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1upC4F-0008BG-Dd
 for grub-devel@gnu.org; Thu, 21 Aug 2025 16:39:28 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-333f929adb3so11835951fa.3
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 13:39:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755808765; x=1756413565; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ep0ZcbiKR238Hi++C6Q/kukRjq0dvjqiI3MkFbQuKJM=;
 b=BRkzExXlXlHyALxXnlwVDw2v4C4DbXT42UKeDdECsvbe7nt6o484pwdPptZyWEIWnQ
 17lUSq8he9atKFM+QAuLLe4zBc+tiPzj6/GHeAT5xUbY8O3i+bYcOzshKZQoBCycf3Q+
 D0CgGV/fkGGUZgy4VdyezGEOAUjG9C27xegMhPNT8yXQIz1CWEyFqgDvyFbN3FGA+7c1
 ECNjlKv630ZlBGfytO0oJ17rA90bgHF/u8mzSOwr5UtwdJgfiP7p+O1IwK+4NPZhP9Wt
 /dRBRuhUpsGhuwJVY6z0F4WirmqmcL8I8ZPjU08JmUOgWqrHgP76KvYh8OLQ2Lg/vbpT
 gAaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755808765; x=1756413565;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ep0ZcbiKR238Hi++C6Q/kukRjq0dvjqiI3MkFbQuKJM=;
 b=QpNmedu8Y5ZhZKEXhstdZk4XvpPEYSlNLifl8UFAWEbelRkaP2Bj5W1xecIIp5oJYM
 PH0S2ZBubxbBnPeVnnlmk82yrBSAaQbmgUucEkvMHPWsWzO/sx4Pf4CFw+nwBDbnkrEb
 zXTFemdSf3S4kHnXRkzULbUePKoKs+5969bHBwzcH3enHsQ2JkedU0GHOK/hE5FMHxbp
 RhzDsgOnUyY5ckabXJwg5abU6FLcUQ4Hh+B5PMhWHEjql4UbubdyEA/9YM3253zKL/kE
 0KKMUbSUT6yq82xuNg66ELwDc+xmdN7D1vAiWbUNe2/Ghrn3V7rslcp+ABobI2InK9Tx
 zkOQ==
X-Gm-Message-State: AOJu0YwwpFb622Gnztvn+z/qBRljMOf2//w+2cOOJ1vChlyumbESmzEZ
 g8VTfrLtQQW671Gqug9p2NlqFoHZ7Th6RHU7mPcuHzGWfFK1dokMiRNuoBpByng3yb8vsrPAKjj
 xiUR2VU+2gBJW5uyD5x57HsjK94N51Fo=
X-Gm-Gg: ASbGnctFePX3x0mKoe/lOEGgaXUQRJnO8K7k8pJU35v88/p6VaB6RZO4kpc25crD6Uw
 yrGfoqQul/tjr0Jm1/UmDj3y+/KDzWEzOCCwAIxLDYnEhLednIFvLRPE6tIkba9NqHXOxMg/Vrt
 J6VyUTLlKbbka79iqpCoyb/doPSvg3S26n/tKZyymQfaJWwj1xO1UVYB2dWcFU4rzAM8k1IpIZ9
 3ITLg==
X-Google-Smtp-Source: AGHT+IHs/PGUI4AIz7q31mPvgBdk+9xh0NiIESO4zRmgY1PaESLqF/Xit7/lrMJcqL1beHMI6PP+z+3lWvX//hDC4l0=
X-Received: by 2002:a05:651c:400e:b0:32b:7111:95a3 with SMTP id
 38308e7fff4ca-33650fa33e7mr824051fa.38.1755808765339; Thu, 21 Aug 2025
 13:39:25 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-10-glin@suse.com>
In-Reply-To: <20250806071630.23984-10-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 23:39:12 +0300
X-Gm-Features: Ac12FXxKvske8o30qbAqZ-GHrRkYAriSbzrXw92eA_uLqbFo4O4enuKlVLLeN0U
Message-ID: <CAEaD8JO4au7noy34Xv2zpU8o5zbuwMa6c92MMVC+Fas1jFQH5w@mail.gmail.com>
Subject: Re: [PATCH v2 9/9] docs: Document argon2 and argon2_test
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>, 
 Waldemar Brodkorb <wbx@openadk.org>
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
Content-Type: multipart/mixed; boundary="===============0790570060609039388=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0790570060609039388==
Content-Type: multipart/alternative; boundary="000000000000c06f97063ce61571"

--000000000000c06f97063ce61571
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good. Reviewed-by: Vladimir Serbinenko<phcoder@gmail.com>

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 6 ao=C3=BBt 2025, 10:17, Gary Lin <glin@suse.com> a =C3=A9crit :

> Document the argon2 and argon2_test modules.
>
> Signed-off-by: Gary Lin <glin@suse.com>
> Tested-By: Waldemar Brodkorb <wbx@openadk.org>
> ---
>  docs/grub.texi | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 34b3484dc..b3908ecf6 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3889,6 +3889,8 @@ Modules can be loaded via the @command{insmod}
> (@pxref{insmod}) command.
>  * aout_module::
>  * appleldr_module::
>  * archelp_module::
> +* argon2_module::
> +* argon2_test_module::
>  * at_keyboard_module::
>  * ata_module::
>  * backtrace_module::
> @@ -4244,6 +4246,15 @@ computer (Intel based Macs).
>  This module provides Archive Helper functions for archive based file
> systems
>  such as TAR and CPIO archives.
>
> +@node argon2_module
> +@section argon2
> +This module provides support for the Argon2 key derivation function.
> +
> +@node argon2_test_module
> +@section argon2_test
> +This module is intended for performing a functional test of the Argon2
> +operation in GRUB.
> +
>  @node at_keyboard_module
>  @section at_keyboard
>  This module provides support for the AT keyboard input for the GRUB
> terminal.
> --
> 2.43.0
>
>

--000000000000c06f97063ce61571
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Looks good. Reviewed-by: Vladimir Serbinenko&lt;<a h=
ref=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div><div><br></=
div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcode=
r&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 6 ao=C3=BBt 2025, =
10:17, Gary Lin &lt;<a href=3D"mailto:glin@suse.com">glin@suse.com</a>&gt; =
a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Document the ar=
gon2 and argon2_test modules.<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
Tested-By: Waldemar Brodkorb &lt;<a href=3D"mailto:wbx@openadk.org" target=
=3D"_blank" rel=3D"noreferrer">wbx@openadk.org</a>&gt;<br>
---<br>
=C2=A0docs/grub.texi | 11 +++++++++++<br>
=C2=A01 file changed, 11 insertions(+)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 34b3484dc..b3908ecf6 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -3889,6 +3889,8 @@ Modules can be loaded via the @command{insmod} (@pxre=
f{insmod}) command.<br>
=C2=A0* aout_module::<br>
=C2=A0* appleldr_module::<br>
=C2=A0* archelp_module::<br>
+* argon2_module::<br>
+* argon2_test_module::<br>
=C2=A0* at_keyboard_module::<br>
=C2=A0* ata_module::<br>
=C2=A0* backtrace_module::<br>
@@ -4244,6 +4246,15 @@ computer (Intel based Macs).<br>
=C2=A0This module provides Archive Helper functions for archive based file =
systems<br>
=C2=A0such as TAR and CPIO archives.<br>
<br>
+@node argon2_module<br>
+@section argon2<br>
+This module provides support for the Argon2 key derivation function.<br>
+<br>
+@node argon2_test_module<br>
+@section argon2_test<br>
+This module is intended for performing a functional test of the Argon2<br>
+operation in GRUB.<br>
+<br>
=C2=A0@node at_keyboard_module<br>
=C2=A0@section at_keyboard<br>
=C2=A0This module provides support for the AT keyboard input for the GRUB t=
erminal.<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div>

--000000000000c06f97063ce61571--


--===============0790570060609039388==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0790570060609039388==--

