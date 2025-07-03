Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D558BC77B7C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Jul 2025 07:14:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXE9R-0005cP-1d; Thu, 03 Jul 2025 03:14:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uXE9N-0005an-J6
 for grub-devel@gnu.org; Thu, 03 Jul 2025 03:14:29 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uXE9E-0005t3-6O
 for grub-devel@gnu.org; Thu, 03 Jul 2025 03:14:23 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-32ac52f78c1so78522581fa.3
 for <grub-devel@gnu.org>; Thu, 03 Jul 2025 00:14:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751526850; x=1752131650; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Aw+OdZdAmvp18LwmSdiBMC14keHM0RPIaEZvIPR+RW4=;
 b=UEWR+hza/QMDr2pRiq//bNu2qijHwDThKge7q38+ojLOnQKLHiPZxECD+EfTO9FLNU
 aQZcNqxz/YW/cK0Uf/IgOPKz2orWZ5cdycHSLbeQ1Vrxn/Wr0HktToYJKOGmThF++BXO
 IGCNtyf3YTQrCHUoFWHRxs7qjqdtrPTewfHgnnY28MZ+tp6eG0tZcC54hnUgBlgOtpMH
 nzND2CxeLdbNzTw4lwO5wuuRnYECzUHQ2V2Ht8TKdGblfhkDOXdyeDG/+g9oR6ocK/ls
 9cp0nS/vRX94HbvN1QWypBQ+yaB0tUhhTwESbzfziwF7FASVT5STcB//jebg+LlKvB0m
 Kxog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751526850; x=1752131650;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Aw+OdZdAmvp18LwmSdiBMC14keHM0RPIaEZvIPR+RW4=;
 b=f5gtrKhZ92xQizrzNU3/4LnNUWnhcfHhy98R3oFpKdGpqpbU0xwxhxXsWw1fzixS44
 G4WfHW6oZRkKv3IBjyeYZtkU3pXQ8IW0i39J/VaMS47SulKZFMFeVGKU+fWN1KN2+lLE
 sKb0epOZn+iOX2Yh+E1GiUpK1N2pXVQ+zAq5mmkIQSbDh2ilEW3DxIk2co24ntFT+J0U
 6b39QCafd8+5CJwac6YAsMQT+Lum7CsM7jTtM/QfL5FHgI2YAN2GFSvG0OSIXuXNRdis
 bxsTwb6r2ckXpF+8njZh4BJ2qNDRgRXvmbpIJ0P9uBEgp9+A8eCwDFyWbSpF77a1knvy
 j9Mg==
X-Gm-Message-State: AOJu0YyIIpkaC5+ZzMmvwxW2swjrjhIwRTKTV+KxVUXZo36f5wR4ee4N
 uTsSLfWA4n75TZAh76BEh5E5aysY+iAjZ69Iw+RvnqyNqfUolHtSmmGlt4vdXNwSY2sdlsd6axb
 wkC1VEsq8Anl2AVf9XRuw9FNL1NCek17wkgSi
X-Gm-Gg: ASbGncsrLi2CjWg4PLnISrdpAR2jbleY1hLOP5+DkDsxum4HvfCjSEqjyEO6AnDy/oY
 aSyqthHGEV9UWn43H/hsyNtTrGqgjko7HpxA4FTIZlaOtlzvSziMbA8fwY626o9M7aWa3FMCpS/
 nnDC76NZ3L2KqQB6SpozsRv/aiqIGoVQCfDct0o20p0kQ=
X-Google-Smtp-Source: AGHT+IED9jCKrKs2cZcxuJt2Fp9lW077td9/3IG22yV4B3uDFQf5vZBNSJsI3xCyXPo4s96LiiZup4H2qKdQDJTXxOY=
X-Received: by 2002:a2e:a373:0:b0:32b:7cdb:aa4d with SMTP id
 38308e7fff4ca-32e0d0801d1mr6454711fa.31.1751526849363; Thu, 03 Jul 2025
 00:14:09 -0700 (PDT)
MIME-Version: 1.0
References: <1357026734.2146730.1751514908956.ref@mail.yahoo.com>
 <1357026734.2146730.1751514908956@mail.yahoo.com>
 <841434c8abd6b45226a822a871722e37b83b6320.camel@physik.fu-berlin.de>
In-Reply-To: <841434c8abd6b45226a822a871722e37b83b6320.camel@physik.fu-berlin.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 3 Jul 2025 10:13:57 +0300
X-Gm-Features: Ac12FXxXNhZZaLih6ZGSCHpcoJM5nYDk2FiUU71lbLsrc8L41VRq4F4NcITU3-k
Message-ID: <CAEaD8JNo4fWaRn66E_-wqtX1gqufyHDdh+CfuacdXFBHsZOTtQ@mail.gmail.com>
Subject: Re: Suggestion
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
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
Content-Type: multipart/mixed; boundary="===============9149105272874758334=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============9149105272874758334==
Content-Type: multipart/alternative; boundary="000000000000abc6440639011fa6"

--000000000000abc6440639011fa6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Regards
Vladimir 'phcoder' Serbinenko

Le jeu. 3 juil. 2025, 09:34, John Paul Adrian Glaubitz <
glaubitz@physik.fu-berlin.de> a =C3=A9crit :

> Hello Brian,
>
> On Thu, 2025-07-03 at 03:55 +0000, Brian Goodwin via Grub-devel wrote:
> > My name is Brian Goodwin. I've been using the GRUB bootloader for a
> > long time and would like to make a suggestion.
> >
> > Bootloaders for a lot of other systems have the ability to shut
> down/reboot
> > the device by simply selecting an option within the menu. For example,
> the
> > "Turn off this PC" button can be used to shut down the device in the
> modern
> > boot menu for Windows.
>
> GRUB is supported on a large variety of platforms and implementing such
> feature
> would only make sense if it could be made available on all of these
> platforms and
> not just x86_64.
>
> I'm not sure that this is feasible.
>
Not just feasible but I'd already done on all of them that support it. We
even use them in tests

>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer
> `. `'   Physicist
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000abc6440639011fa6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div=
><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Le jeu. 3 juil. 2025, 09:34, John Paul Adrian Glaubitz &lt=
;<a href=3D"mailto:glaubitz@physik.fu-berlin.de">glaubitz@physik.fu-berlin.=
de</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hell=
o Brian,<br>
<br>
On Thu, 2025-07-03 at 03:55 +0000, Brian Goodwin via Grub-devel wrote:<br>
&gt; My name is Brian Goodwin. I&#39;ve been using the GRUB bootloader for =
a<br>
&gt; long time and would like to make a suggestion.<br>
&gt; <br>
&gt; Bootloaders for a lot of other systems have the ability to shut down/r=
eboot<br>
&gt; the device by simply selecting an option within the menu. For example,=
 the<br>
&gt; &quot;Turn off this PC&quot; button can be used to shut down the devic=
e in the modern<br>
&gt; boot menu for Windows.<br>
<br>
GRUB is supported on a large variety of platforms and implementing such fea=
ture<br>
would only make sense if it could be made available on all of these platfor=
ms and<br>
not just x86_64.<br>
<br>
I&#39;m not sure that this is feasible.<br></blockquote></div></div><div di=
r=3D"auto">Not just feasible but I&#39;d already done on all of them that s=
upport it. We even use them in tests</div><div dir=3D"auto"><div class=3D"g=
mail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Adrian<br>
<br>
-- <br>
=C2=A0.&#39;&#39;`.=C2=A0 John Paul Adrian Glaubitz<br>
: :&#39; :=C2=A0 Debian Developer<br>
`. `&#39;=C2=A0 =C2=A0Physicist<br>
=C2=A0 `-=C2=A0 =C2=A0 GPG: 62FF 8A75 84E0 2956 9546=C2=A0 0006 7426 3B37 F=
5B5 F913<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000abc6440639011fa6--


--===============9149105272874758334==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============9149105272874758334==--

