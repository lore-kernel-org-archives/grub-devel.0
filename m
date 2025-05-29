Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C212DC5B549
	for <grub-devel@archiver.kernel.org>; Thu, 29 May 2025 23:57:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKn7B-0004yb-Vd; Thu, 29 May 2025 19:56:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uKn79-0004up-8d
 for grub-devel@gnu.org; Thu, 29 May 2025 19:56:47 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uKn77-0000pn-1L
 for grub-devel@gnu.org; Thu, 29 May 2025 19:56:46 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-adb2e9fd208so128487566b.3
 for <grub-devel@gnu.org>; Thu, 29 May 2025 16:56:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748563002; x=1749167802; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Z6IcZoC4vACZSbdbScsrJcyWjfWfMcADN2FJoFM0GbQ=;
 b=CaDy/txCVDJOZkaaqRwjzG/LUWrZIoaPbFe1G2+htkqbBq9pOU9kcEscFDTrFIDUJd
 GyOAjczxNNMnhdIuFDH3RFJo/mJ/LYZ6wJLv483SQOLfJYvTGkQBKQjckas8pm9DVc5p
 MQkTmZDSSFXg0RHdcQVshYQjajDz+jHOGGGlP2KqXCgUV563QqrsTbcbY5goHmh++2g9
 zLnPA+3q3Oh+y2SkK+te3pZa7uulrMd5ivB4KwVjEUnZIW5Qn8k50AkF0fpG5ANrj9GX
 k4N8qecCBPyklr26f/FegKqSvuRQ/t0ahyiRnt4VNVgtjq0bJmJ6X4uBwncRYeCWnQ7M
 OUgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748563002; x=1749167802;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Z6IcZoC4vACZSbdbScsrJcyWjfWfMcADN2FJoFM0GbQ=;
 b=bKatTUtSCbBiB6IvecTHHDPWt1f2jnDHWhUga5fNTa3BIAWbvwlkwFjzYRXXapT/Uw
 qIh9BfOfaVK0EV2K90ALhM7/TTtgpiXXm3xTNKdDbyjqSOe9ecCvLBlIqIfcvuimBFKd
 KpmcacYS1TC88k6E94FAjeD/xdWE877vqI7RRpGQoAcI50YryMYflTK+FZTyz+pH5FXQ
 3vuGFefnk9MCfjuENtCV3sjgMtGOCxPU3vwAmEV6RC76ySHrWwX5nYjGi1HZAJ+ze2Ms
 7s2KgatWuKvt4dnudndE8IKHqc4xmhTSKczrXDlLmjlv3SKsCzoTf3rQ+5NS/1Iss86Y
 H3VA==
X-Gm-Message-State: AOJu0YythpIiJIjOjomaYvnnOSaL1fgAKLpDJRrKV7YWNdRe7qUuErbU
 7o/vq0iOHh4CLDjkqjkyHThdz3wLQXYRvTBwOib0w9rLpUsrSDSoghjw4T2k3CagzON8hrVuSUE
 MJRSLT4FvRmmRfY8tJD1PLtm0UwakFMjJyA==
X-Gm-Gg: ASbGncthoc5H9LNnxBO4i9/BenVobdYwN75AXj1Vh+ncTGFOr1wbsSVZikiH5xND7Dv
 GHb0inMGw8FA4PzdDRKsUy2TxwL+8SW6Wsj0tXfHUXtYjGINAZZU6vZzP9cHRhVq9yJ0Jt/aN6c
 5sVebXiOhSLZP91vlC2r6NFMiaqt8agdc7908=
X-Google-Smtp-Source: AGHT+IHlwaPsvajoUatRWKGlVEzKMCQcEJ0JczxcPh9BLhSKJIeQvNCDlYJT2A0/oU+Uo8lewuMMLC3pwp+jlhlw7wc=
X-Received: by 2002:a17:907:1c09:b0:ad5:5b2e:655b with SMTP id
 a640c23a62f3a-adb322afc94mr123469266b.25.1748563002229; Thu, 29 May 2025
 16:56:42 -0700 (PDT)
MIME-Version: 1.0
References: <CAMKe+6ptzoCwwZub4Qqq=SRa5vdJGLzPcd=aV7J1x11+HVahTg@mail.gmail.com>
In-Reply-To: <CAMKe+6ptzoCwwZub4Qqq=SRa5vdJGLzPcd=aV7J1x11+HVahTg@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 29 May 2025 18:56:30 -0500
X-Gm-Features: AX0GCFuOZJgzjy51aLFw11RhH9ETWrdxTjW8PdV_3g1Zlbzo4rNTvm-t8cIABUg
Message-ID: <CA+04=Dbr-WO35E8Bs+WtUb5opx2Ar_REsD32xHh5QfvC8S1org@mail.gmail.com>
Subject: Re: Interest in GRUB Development and Learning Internals
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x634.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FREEMAIL_REPLY=1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============4732824435039451245=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4732824435039451245==
Content-Type: multipart/alternative; boundary="0000000000009d876506364f0cc0"

--0000000000009d876506364f0cc0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

It may be helpful to read the Install instructions here to see how to build
GRUB from source
https://cgit.git.savannah.gnu.org/cgit/grub.git/tree/INSTALL

As part of that you can do =E2=80=98make html=E2=80=99 to generate the late=
st version of
the GRUB manual which has a bunch of info. There is an older version
published online but it doesn=E2=80=99t have as much info on modules availa=
ble
https://www.gnu.org/software/grub/manual/grub/grub.html

This has some more info on developing GRUB which may be helpful
https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html

Multiboot2 related
https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html

This historical discussion on this mailing list
https://lists.gnu.org/archive/html/grub-devel/

Hopefully this helps some.

Andrew

On Thu, May 29, 2025 at 2:14=E2=80=AFPM abouelabbes abdellatif <
abouabdellatif.9@gmail.com> wrote:

> Dear GRUB Development Team,
>
> My name is Abdellatif Abouelabbes, and I am currently studying and
> experimenting with operating system development. As part of this learning
> process, I have been exploring the GRUB bootloader and how it interacts
> with the Multiboot2 specification.
>
> I am very interested in understanding the internals of GRUB 2 and possibl=
y
> contributing to the project in the future. I would appreciate any guidanc=
e
> on how to get started with building GRUB from source, understanding its
> modular architecture, and participating in development discussions.
>
> Thank you for maintaining such an important and powerful open-source
> project. I look forward to learning from this community and contributing
> where I can.
>
> Best regards,
>
> Abdellatif Abouelabbes
> Azli, Marrakech, Morocco
> Email: abouabdellatif.9@gmail.com
> GitHub: https://github.com/abdellatif71
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000009d876506364f0cc0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello,</div><div dir=3D"auto"><br></div><div dir=3D"auto"=
>It may be helpful to read the Install instructions here to see how to buil=
d GRUB from source</div><div dir=3D"auto"><div><a href=3D"https://cgit.git.=
savannah.gnu.org/cgit/grub.git/tree/INSTALL">https://cgit.git.savannah.gnu.=
org/cgit/grub.git/tree/INSTALL</a></div><br></div><div dir=3D"auto">As part=
 of that you can do =E2=80=98make html=E2=80=99 to generate the latest vers=
ion of the GRUB manual which has a bunch of info. There is an older version=
 published online but it doesn=E2=80=99t have as much info on modules avail=
able=C2=A0</div><div dir=3D"auto"><div><a href=3D"https://www.gnu.org/softw=
are/grub/manual/grub/grub.html">https://www.gnu.org/software/grub/manual/gr=
ub/grub.html</a></div><br></div><div dir=3D"auto">This has some more info o=
n developing GRUB which may be helpful</div><div dir=3D"auto"><div><a href=
=3D"https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html">https:=
//www.gnu.org/software/grub/manual/grub-dev/grub-dev.html</a></div><br></di=
v><div dir=3D"auto">Multiboot2 related</div><div dir=3D"auto"><div><a href=
=3D"https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html">htt=
ps://www.gnu.org/software/grub/manual/multiboot2/multiboot.html</a></div><b=
r></div><div dir=3D"auto">This historical discussion on this mailing list</=
div><div dir=3D"auto"><div><a href=3D"https://lists.gnu.org/archive/html/gr=
ub-devel/">https://lists.gnu.org/archive/html/grub-devel/</a></div><div dir=
=3D"auto"><br></div><div dir=3D"auto">Hopefully this helps some.</div><div =
dir=3D"auto"><br></div><div dir=3D"auto">Andrew</div><br><div class=3D"gmai=
l_quote gmail_quote_container" dir=3D"auto"><div dir=3D"ltr" class=3D"gmail=
_attr">On Thu, May 29, 2025 at 2:14=E2=80=AFPM abouelabbes abdellatif &lt;<=
a href=3D"mailto:abouabdellatif.9@gmail.com">abouabdellatif.9@gmail.com</a>=
&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left-width:1px;border-left-style:solid;padding-left:1e=
x;border-left-color:rgb(204,204,204)"><div dir=3D"ltr">Dear GRUB Developmen=
t Team,<br><br>My name is Abdellatif Abouelabbes, and I am currently studyi=
ng and experimenting with operating system development. As part of this lea=
rning process, I have been exploring the GRUB bootloader and how it interac=
ts with the Multiboot2 specification.<br><br>I am very interested in unders=
tanding the internals of GRUB 2 and possibly contributing to the project in=
 the future. I would appreciate any guidance on how to get started with bui=
lding GRUB from source, understanding its modular architecture, and partici=
pating in development discussions.<br><br>Thank you for maintaining such an=
 important and powerful open-source project. I look forward to learning fro=
m this community and contributing where I can.<br><br>Best regards, =C2=A0<=
/div><div dir=3D"ltr"><br>Abdellatif Abouelabbes =C2=A0<br>Azli, Marrakech,=
 Morocco =C2=A0<br>Email: <a href=3D"mailto:abouabdellatif.9@gmail.com" tar=
get=3D"_blank">abouabdellatif.9@gmail.com</a> =C2=A0<br>GitHub: <a href=3D"=
https://github.com/abdellatif71" target=3D"_blank">https://github.com/abdel=
latif71</a>=C2=A0=C2=A0<br></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--0000000000009d876506364f0cc0--


--===============4732824435039451245==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4732824435039451245==--

