Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70089CCFA16
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 19:12:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svLoy-0002HZ-9p; Mon, 30 Sep 2024 15:12:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svLok-0002GY-Nr
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:12:23 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svLoi-0007Aa-RV
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:12:22 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2fabfc06de3so24639671fa.1
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 12:12:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727723538; x=1728328338; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=tJ+6ffBPskF+VuePgJgUXLqR1QU2oHmiaGlVgB1A7eI=;
 b=YeLFUOsaYPkHjcjPZIxbA6tSYUH0T7jchtqb43wJUlc6ed62syIXcSumC/KTympsRP
 VPa/QwJfOOSsqqui6o1InbeRenpvmt5u1aHOpn4pTHN5939tgvOS2308UJeRIMtaxso8
 Y6ft+IRCkRvsZQ37irfGH7RioeiK32TJJf4Pt04X61rKW7BwSIMTUWmHLDHxqKg7YLMy
 tUKqMzwWDb3TXvHZPHfCcaBFr9sYoaCsAjnunLf5ZgtEwkZ7GWzbbzN1ui11s6h6CkLQ
 twn3Ud5Sr14MmnwpAbi4puv32RnNCAiYeicehPlV9rRItI1YaYbz0YP952kBAw3Kh0wl
 AyFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727723538; x=1728328338;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=tJ+6ffBPskF+VuePgJgUXLqR1QU2oHmiaGlVgB1A7eI=;
 b=diwoUKBAXcuCGHthW/qY/b0BhKfRXWiNjE+gGnwrVtfVwRaVkwFzz2DKhKjjGEx1DB
 hkbv/HisQD9WtSNWO7iTVJ3uHvgLfM81hvuUoANRDeTbCu6VgEiE/IMPpwQfutvT7q2c
 VJGLK6Rk0VoU34hJzgSUyFaxzaeczjXg/qM16pELeRQZTqrPCR7eaGlAlyYcW9IQ68bx
 xe8JV9SLHAB7FOnHVbZxjaMDvOIQRwcZlGCOWFFY++4eKGHWgGxaPB7hLx7cebb+Qrid
 3t45em8GIyZZZcT7Z0HRFS8X3JOOV2gbRhwrRTkwRwzDxL6WmRojRzFrfv5pSWzCxRUb
 yiJQ==
X-Gm-Message-State: AOJu0YwLgkPa2XeRvlzFaPn28KeqAn0JH/FIp4pfF6imM41k8AdN1G2W
 EW01eGGeZcA0JwYU5gDvs1jD6H50ibL3mUCgUdilIEt+l//L3N/A47LcA0RdeXyJLq7Zo0eoQeN
 dBKiWTkwnj30u4zoe7knj4sCPSNeHjA==
X-Google-Smtp-Source: AGHT+IEH1T3BYH2hcbjxmUzbftaF5gEdD4Czc/xz1A4ctBYAPZPXVV9FO/6gLWZzkS7VxRd/MUqXrQpRF0VczGfpyY0=
X-Received: by 2002:a05:651c:1543:b0:2fa:d114:916e with SMTP id
 38308e7fff4ca-2fad11497e3mr24183821fa.37.1727723537528; Mon, 30 Sep 2024
 12:12:17 -0700 (PDT)
MIME-Version: 1.0
References: <20240930190539.1070243-2-scottie.shore@gmail.com>
In-Reply-To: <20240930190539.1070243-2-scottie.shore@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 30 Sep 2024 22:12:07 +0300
Message-ID: <CAEaD8JO_azdy4-x4wTM5ZrhG8yYdKw8yocnbEoDJHgphZDn0-Q@mail.gmail.com>
Subject: Re: [PATCH] LVM cachevol support
To: The development of GNU GRUB <grub-devel@gnu.org>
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
Content-Type: multipart/mixed; boundary="===============0144569589973183522=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0144569589973183522==
Content-Type: multipart/alternative; boundary="000000000000b980ed06235afbf4"

--000000000000b980ed06235afbf4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You seem to have forgotten the patch

Le lun. 30 sept. 2024, 22:07, Scottie Shore <scottie.shore@gmail.com> a
=C3=A9crit :

> The +suffix format is described as a status flag here:
> https://gitlab.com/lvmteam/lvm2/-/blob/main/lib/format_text/flags.c#L238
>
> I've kept the match simple and in the style of the code around it. There'=
s
> a need for dedicated functions to iterate through the LVM MDA, but that's=
 a
> much larger scope.
>
> I've compiled and tested this change. Before, grub's "ls" does not show m=
y
> LV with cachevol, and grub-probe detects it as an "unknown LVM type".
> After, I'm able to boot with grub's root on an LV with cachevol.
>
> I'd like to acknowledge Patrick Plenefisch, who submitted a similar patch
> with a broader scope, and issues with formatting and unrelated edits.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b980ed06235afbf4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">You seem to have forgotten the patch=C2=A0</div><br><div =
class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 30 sept=
. 2024, 22:07, Scottie Shore &lt;<a href=3D"mailto:scottie.shore@gmail.com"=
>scottie.shore@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">The +suffix format is described as a status flag here:<br=
>
<a href=3D"https://gitlab.com/lvmteam/lvm2/-/blob/main/lib/format_text/flag=
s.c#L238" rel=3D"noreferrer noreferrer" target=3D"_blank">https://gitlab.co=
m/lvmteam/lvm2/-/blob/main/lib/format_text/flags.c#L238</a><br>
<br>
I&#39;ve kept the match simple and in the style of the code around it. Ther=
e&#39;s a need for dedicated functions to iterate through the LVM MDA, but =
that&#39;s a much larger scope.<br>
<br>
I&#39;ve compiled and tested this change. Before, grub&#39;s &quot;ls&quot;=
 does not show my LV with cachevol, and grub-probe detects it as an &quot;u=
nknown LVM type&quot;. After, I&#39;m able to boot with grub&#39;s root on =
an LV with cachevol.<br>
<br>
I&#39;d like to acknowledge Patrick Plenefisch, who submitted a similar pat=
ch with a broader scope, and issues with formatting and unrelated edits.<br=
>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000b980ed06235afbf4--


--===============0144569589973183522==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0144569589973183522==--

