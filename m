Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2C4FFC47258
	for <grub-devel@archiver.kernel.org>; Sun, 21 Jan 2024 02:23:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rRNTy-0007mE-El; Sat, 20 Jan 2024 21:22:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>)
 id 1rRNTw-0007ly-Tv; Sat, 20 Jan 2024 21:22:44 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>)
 id 1rRNTv-0000gZ-1o; Sat, 20 Jan 2024 21:22:44 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2ccb4adbffbso22262261fa.0; 
 Sat, 20 Jan 2024 18:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705803759; x=1706408559; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DZLmDhB1pEkkPZOh/Js/PbbqQY8UYeioHkd2xxBg398=;
 b=QLKyNZ10zWz6jO87+wAQI4ebagSjBV4MQCrieLsFcc8LHBmGu3OPhOFCuJ9Ai5MNc/
 BUsRht6I7Lt6hR8uHiafMACQPt0Qp4yuvR5cpgaclGkoQE42qjwVbbis/78x9KiVVkT5
 A+HyvSne+/TSLp361kq18aWNJWrMAxhtnK9bmKpZZlOhjER4Qjr4cWPe+xoHirGFcGCV
 FdaUf0xTIdIaQRtQtoljjg1fRHCBygRH6yp8gB6c2afYe69cP/lJBBowLaqCcRHrrG4d
 +EGvVFYfQAE7MAQgj3hFA7qvIBFjuJ+7BIMiey8pfb2TsxJbOdP/j1ZGhLDVreBtRKdT
 pnCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705803759; x=1706408559;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=DZLmDhB1pEkkPZOh/Js/PbbqQY8UYeioHkd2xxBg398=;
 b=wBAEPRpkkoy5brGej0i0w6jpHdiGDoUI/mN2WziXY4PXpthh4d+drnflAo3hdnErKQ
 YjJrBL/Cgvd9LNgWpgxeXYwqvkl+CKbH3pAMhWsA4Bve4V5HvDb5bc3sEtc7+C5+N52l
 0XZuyywrTQ+W3JGWrkOpNNt/x77wzcfv3S5oxMFmrIZH2umnWMMxr8P0Gh8D582jHshX
 aMrm50dekWvf4pb60bK8ebI4r3lrUl6ryjm074Hso0ojg+MFAh0ji7xKmwS/4+Jg9KYU
 ab3aM/9BtuC000aQVMTqZBZ/3ZBi75X3Owb8qmj1vIeZhlB6Gw2EFQhJQ1eyw8Mjdh5F
 oiUA==
X-Gm-Message-State: AOJu0YwcJGOIXO8Ln1MeQqi+OVfQOfTV4vWDPKxyQocDpEe14eO39yGF
 X9qDjEjzcoUPnUtFV90dmUdfgEP3s9oXdmLJnsJ+hCbL7uBSKqymUt1qlLR/1tEvHAHLwp46Mjn
 pWS2axw5C4/lp2ElNBYOA2FZh+Iz+fpRBLgHtmMp5
X-Google-Smtp-Source: AGHT+IHzAOBlncnrFWcIOrJWbQSVh3qCJLQTf3F6WPEXNQm0ghg256jXTXC2gnfV37CsUrS+7gusxWXB7nc9/0MDeQs=
X-Received: by 2002:a2e:4942:0:b0:2cc:e3c1:19a1 with SMTP id
 b2-20020a2e4942000000b002cce3c119a1mr758323ljd.26.1705803758587; Sat, 20 Jan
 2024 18:22:38 -0800 (PST)
MIME-Version: 1.0
References: <20240120183513.oavypbt5uxmdepks@begin>
In-Reply-To: <20240120183513.oavypbt5uxmdepks@begin>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 21 Jan 2024 05:22:29 +0300
Message-ID: <CAEaD8JNo5D3O0zXSxP35iVz-vHvTf72mP45EZSdnMjUpfEzUPg@mail.gmail.com>
Subject: Re: [PATCH] osdep/hurd/getroot: Fix 64bit build
To: The development of GNU GRUB <grub-devel@gnu.org>, bug-hurd@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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
Content-Type: multipart/mixed; boundary="===============6945330890592598524=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6945330890592598524==
Content-Type: multipart/alternative; boundary="00000000000016539e060f6b63d8"

--00000000000016539e060f6b63d8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM
Reviewed-by: Vladimir Serbinenko<phcoder@gmail.com>

Le sam. 20 janv. 2024, 21:36, Samuel Thibault <samuel.thibault@ens-lyon.org=
>
a =C3=A9crit :

> file_get_fs_options takes a mach_msg_type_number_t (32bit), not a size_t
> (64bit on 64bit platforms).
> ---
>  grub-core/osdep/hurd/getroot.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/osdep/hurd/getroot.c
> b/grub-core/osdep/hurd/getroot.c
> index 0efefdab4..b849700e6 100644
> --- a/grub-core/osdep/hurd/getroot.c
> +++ b/grub-core/osdep/hurd/getroot.c
> @@ -58,7 +58,7 @@ grub_util_find_hurd_root_device (const char *path)
>    file_t file;
>    error_t err;
>    char *argz =3D NULL, *name =3D NULL, *ret;
> -  size_t argz_len =3D 0;
> +  mach_msg_type_number_t argz_len =3D 0;
>    int i;
>
>    file =3D file_name_lookup (path, 0, 0);
> --
> 2.43.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000016539e060f6b63d8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM<div dir=3D"auto">Reviewed-by: Vladimir Serbinenko&lt=
;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div></div>=
<br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le sam=
. 20 janv. 2024, 21:36, Samuel Thibault &lt;<a href=3D"mailto:samuel.thibau=
lt@ens-lyon.org">samuel.thibault@ens-lyon.org</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">file_get_fs_options takes a mach_msg=
_type_number_t (32bit), not a size_t<br>
(64bit on 64bit platforms).<br>
---<br>
=C2=A0grub-core/osdep/hurd/getroot.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/osdep/hurd/getroot.c b/grub-core/osdep/hurd/getroot.=
c<br>
index 0efefdab4..b849700e6 100644<br>
--- a/grub-core/osdep/hurd/getroot.c<br>
+++ b/grub-core/osdep/hurd/getroot.c<br>
@@ -58,7 +58,7 @@ grub_util_find_hurd_root_device (const char *path)<br>
=C2=A0 =C2=A0file_t file;<br>
=C2=A0 =C2=A0error_t err;<br>
=C2=A0 =C2=A0char *argz =3D NULL, *name =3D NULL, *ret;<br>
-=C2=A0 size_t argz_len =3D 0;<br>
+=C2=A0 mach_msg_type_number_t argz_len =3D 0;<br>
=C2=A0 =C2=A0int i;<br>
<br>
=C2=A0 =C2=A0file =3D file_name_lookup (path, 0, 0);<br>
-- <br>
2.43.0<br>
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

--00000000000016539e060f6b63d8--


--===============6945330890592598524==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6945330890592598524==--

