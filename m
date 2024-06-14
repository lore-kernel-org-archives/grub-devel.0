Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68D80C27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 15:22:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI8lA-000472-Ir; Fri, 14 Jun 2024 11:22:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sI8l8-00046a-Mp
 for grub-devel@gnu.org; Fri, 14 Jun 2024 11:22:34 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sI8l6-0007OG-Pc
 for grub-devel@gnu.org; Fri, 14 Jun 2024 11:22:34 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2ebe0a81dc8so24369061fa.2
 for <grub-devel@gnu.org>; Fri, 14 Jun 2024 08:22:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718378550; x=1718983350; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Tuzz74o9wmcz43JEQisXXyCVLMNXf8BRq4Inj/1ur8U=;
 b=HR3SOp8Mjj5goyrxMVdHeyEILPl3U2jYIiYpxzXPON9+F0KsmfOR6iFIugBwe3OtLk
 Ix/NsnzvBC3o55fqMAk4xdj3FG0myicIqXH4OdMRBiJXpBOQg5wG6XRvrd2tjUs3GV05
 rexpbCPugJqoQamJ2c6duuzI2Z4cS1wsvvOv5tPIuh3pXvVg8mbuZBpOcaqugP7BXxMd
 KrBKtsKmqjR00hjJV4ifZgRwyMouOAC3Q55fPgiQ9ABMROim/mixaKM597gQesHnO8aC
 VrB3W8jqoxofL20bjPMhGVRm0gJeVOaHBveHvnyFXhKJVNe8RwRwcCcoJAQ48umLOYc6
 FUgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718378550; x=1718983350;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Tuzz74o9wmcz43JEQisXXyCVLMNXf8BRq4Inj/1ur8U=;
 b=B0PZU/5diVVe1tTKJ/FPr0IUHQIAo13tmms7JF7PoUp4mcOetiXw2J3pDUwZP3O/pc
 z5UCRcSBIVAsJZBVe6zq18WlmuWQZ+Ar4oZik2UjPZGjN+1l3lutrDseDRYzH+YGIxzY
 7juCMJCLJb6SZKbDng7UcAg2mnZEjv6pKuv/Fhqkv3BOl7oYA94P/UwWNgtcs6ntdIi9
 0o/3sOdXb7H2gi0HjwwNxig2s0yzzEu2eYKmMFNVrDVNZAz5a2ShXm2d7UIAq+1r1NIc
 +zz5E7S6rJbkBGw8EdFu/rid+a7CfkNLKVuMO0Ib9QWp3pEP8PXTrKMV14S2bMzrivlg
 fdEA==
X-Gm-Message-State: AOJu0YxCC7OpCSmxHkvGI+UqqwyjRvCxcwzT8cXr20421n21n1DX6xGI
 9CULJMnw3itPKoXgtUQjVw23dgoaz7nmh6e+jNP6guIB0l7yRcok29KX9j8rirXhNaO+u1jHF87
 hjdU2pBFnXjiTmimKqWqc+0e0cwiIG62nSSw=
X-Google-Smtp-Source: AGHT+IEPknDhyRmE0uQxR+wyegIGfQFK1LwelqkNBciuDIeKeohbfVSuOKWlOJ8PCxQrBTvfx/fI2diOu3ukYujFCwQ=
X-Received: by 2002:a05:651c:1425:b0:2ec:17e6:f9e0 with SMTP id
 38308e7fff4ca-2ec17e6fa7dmr17056391fa.8.1718378550063; Fri, 14 Jun 2024
 08:22:30 -0700 (PDT)
MIME-Version: 1.0
References: <14273315194362440938@scdbackup.webframe.org>
In-Reply-To: <14273315194362440938@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 14 Jun 2024 18:22:18 +0300
Message-ID: <CAEaD8JNdTJsB_VQQDKueZ8JC9xpp5JVSG0KEsw-pr0v8dakUFg@mail.gmail.com>
Subject: Re: How to test the git clone without "make install" ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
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
Content-Type: multipart/mixed; boundary="===============6345247532734035144=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6345247532734035144==
Content-Type: multipart/alternative; boundary="00000000000010fa6c061adb2f7d"

--00000000000010fa6c061adb2f7d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Set pkgdatadir environment variable

Le ven. 14 juin 2024, 16:17, Thomas Schmitt via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Hi,
>
> on occasion of
>   https://savannah.gnu.org/bugs/index.php?65880
>   "heap-buffer-overflow in grub-mkrescue.c"
> i try to get grub-mkrescue running from git.
>
> My problem is that grub_util_get_pkglibdir() returns
>   /usr/local/lib/grub
> and grub_util_get_pkgdatadir() returns
>   /usr/local/share/grub
> which of course do not come with a Debian installation.
> So grub-mkrescue produces only a very small ISO with no boot lures or
> boot programs. Quite unrealistic for testing.
>
> I was able to overcome this obstacle by
>   ln -s /usr/lib/grub /usr/local/lib/grub
>   ln -s /usr/share/grub /usr/local/share/grub
> but i understand that now my grub-mkrescue actually copies the ISO conten=
t
> from the Debian installation and not from the git clone.
>
> The manual
>   https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html
> does not give me a clue how i would get the /usr/local/*/grub
> directories populated with the files made from the git clone.
> I guess "make install" would do it for me, but i fear that this does
> too many other things to the GRUB installation of my vanilla Debian.
> In general i would prefer to keep the git files away from any system
> directory.
>
> So what can i do to make the files built from git available to
> ./grub-mkrescue built from git, without frankensteining my Debian 12 ?
>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000010fa6c061adb2f7d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Set pkgdatadir environment=C2=A0variable</div><div dir=3D"=
auto"></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_=
attr">Le ven. 14 juin 2024, 16:17, Thomas Schmitt via Grub-devel &lt;<a hre=
f=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt=
; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex">Hi,<br>
<br>
on occasion of<br>
=C2=A0 <a href=3D"https://savannah.gnu.org/bugs/index.php?65880" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/index.p=
hp?65880</a><br>
=C2=A0 &quot;heap-buffer-overflow in grub-mkrescue.c&quot;<br>
i try to get grub-mkrescue running from git.<br>
<br>
My problem is that grub_util_get_pkglibdir() returns<br>
=C2=A0 /usr/local/lib/grub<br>
and grub_util_get_pkgdatadir() returns<br>
=C2=A0 /usr/local/share/grub<br>
which of course do not come with a Debian installation.<br>
So grub-mkrescue produces only a very small ISO with no boot lures or<br>
boot programs. Quite unrealistic for testing.<br>
<br>
I was able to overcome this obstacle by<br>
=C2=A0 ln -s /usr/lib/grub /usr/local/lib/grub<br>
=C2=A0 ln -s /usr/share/grub /usr/local/share/grub<br>
but i understand that now my grub-mkrescue actually copies the ISO content<=
br>
from the Debian installation and not from the git clone.<br>
<br>
The manual<br>
=C2=A0 <a href=3D"https://www.gnu.org/software/grub/manual/grub-dev/grub-de=
v.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://www.gnu.org=
/software/grub/manual/grub-dev/grub-dev.html</a><br>
does not give me a clue how i would get the /usr/local/*/grub<br>
directories populated with the files made from the git clone.<br>
I guess &quot;make install&quot; would do it for me, but i fear that this d=
oes<br>
too many other things to the GRUB installation of my vanilla Debian.<br>
In general i would prefer to keep the git files away from any system<br>
directory.<br>
<br>
So what can i do to make the files built from git available to<br>
./grub-mkrescue built from git, without frankensteining my Debian 12 ?<br>
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000010fa6c061adb2f7d--


--===============6345247532734035144==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6345247532734035144==--

