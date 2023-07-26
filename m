Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qOmNn-0001aO-Qy
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2023 17:49:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qOmNm-0001aF-GZ
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:49:22 -0400
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qOmNj-0007JG-M4
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:49:22 -0400
Received: by mail-io1-xd30.google.com with SMTP id
 ca18e2360f4ac-77ac14ff51bso9117539f.3
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 14:49:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1690408157; x=1691012957;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=agH/NyiBhUfdUkt8L6Sf7GCwTtCDXussDhMYz9rwVi0=;
 b=PEdc3JKkAdm7R9FxS3SXETuOdXOr1nJncBRCv47DBEVo/6YXmK1LS5xIXAMkjns1Y5
 84/5MFf8qgyYBtikstgSz22Y7JeCqc5w5ruFcjaUXhUX1id05nxvEyvJVcI8k/kp2FkA
 QtrzkR8yy//v5a+J+107YnInyZFHQU6KbuBovKrxJ4pdJ9xsTwPnp1iIFBDL52XrknTs
 6DwFHicLmhZcBvZOU2NzpbgpTBQ5Au6grhWM0evbR2Yrwkql1lweve+l4YK+UiaQRq0g
 IQPppt9al3Ddiv2rFAXT9ttSMQZBAZ/buVPdDm0e/ondV4a1Ln4BkU5r8twozV6sybRI
 Ka+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690408157; x=1691012957;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=agH/NyiBhUfdUkt8L6Sf7GCwTtCDXussDhMYz9rwVi0=;
 b=BJzk1vV+bTyYLW7gfqcAb2aUPWuNBHhgcoNHTRwsEt4VzRiyzR9Z1HXYWxV0aPbTA8
 FTohZoU78tCOf+zt1mXte6tJBgZ9cZLR1sLolecag4/cL379mDgW2cOsH+WwErOkqGJc
 sSJnCO345+70PZR8T0Saih8b81MKQoIN/zdlXZJ0YUftl2j/XsFfHhKgNm9v+KUemA7a
 GmMuJ4rR32Rdx/EutWtQap5Olhzh5mzLYhpBU3dSKvQHGnJHADVuPEZegseaxkZ+7lOv
 83ZcNn9Wx7QiYXPZVEW90vPxRnTHobtgaF0nDyUx93bEiE9ClcDLZdGKFV+0vmgUoKFy
 aUSg==
X-Gm-Message-State: ABy/qLY15jDxLy9njVAU7cVDgtyIT54VYu65tXMLzlqet+xVL8LHewGy
 AT2g6j4i/5wkjXvakedUgB9flM4Ya8HPNx32b6pvXt+Rp2DKVvI5
X-Google-Smtp-Source: APBJJlEqj8hg5+sKu2oWr1zhcJk7bkRYwXk2nTGTSY7GrYPKvsLzA+2BePfkgXUmOoA7a8vi0KPD1c3x/buZxSAds0A=
X-Received: by 2002:a05:6602:3355:b0:785:ccac:a4db with SMTP id
 c21-20020a056602335500b00785ccaca4dbmr3727467ioz.2.1690408157508; Wed, 26 Jul
 2023 14:49:17 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1690405064.git.development@efficientek.com>
In-Reply-To: <cover.1690405064.git.development@efficientek.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Jul 2023 00:49:06 +0300
Message-ID: <CAEaD8JNHLpKrJtPL2cE0iqBjo+N5hH0BYh2dzer9k2jhhj8h6Q@mail.gmail.com>
Subject: Re: [PATCH 0/4] EFI envblk
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000c0f67d06016ad1f7"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d30;
 envelope-from=phcoder@gmail.com; helo=mail-io1-xd30.google.com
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
X-List-Received-Date: Wed, 26 Jul 2023 21:49:22 -0000

--000000000000c0f67d06016ad1f7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Have you considered that some firmwares brick if EFI storage is over 50%
full? Why not having a file on ESP instead?

Le jeu. 27 juil. 2023, 00:09, Glenn Washburn <development@efficientek.com>
a =C3=A9crit :

> This patch series (for me) was motivated by the "gdb: Add more support fo=
r
> debugging on EFI platforms" patch series, which allowed printing in early
> EFI init of the GDB command for properly loading symbols. That approach o=
f
> having the functionality be included at compile time was ultimately
> rejected. During the discussion of that series, Robbie suggested[1] using
> patches by Peter and in the Redhat downstream repo which uses an EFI
> variable to store a GRUB env block. Using this, a user could store a
> variable in the env block stored in the EFI variable and then have GRUB
> load that env block in early init as a way to enable the printing of the
> GDB command.
>
> I've taken the original patches by Peter, made more suitable for includin=
g
> in GRUB, fixed some bugs, and added a minor feature. The first patch, add=
s
> env block loading in early EFI init from the GRUB_ENV EFI variable. The
> second patch is included to provide tools for GRUB to set this EFI env
> block itself, as opposed to needing to use the method suggested by
> Robbie[1], which requires GNU/Linux and the user-space grub2-editenv
> utility. Of course, if GRUB is crashing before one can run the
> efi-export-env command, then other ways of creating and setting the EFI
> envblk variable are necessary. The third patch adds a test which checks t=
he
> usability of the commands and the early init loading. And the last patch,
> whichvmotivated this series, prints the GDB command string if the GRUB
> variable named "enable_earlyinit_gdbinfo" is present and is set to "1",
> after
> the env block is loaded from the GRUB_ENV EFI variable. We might want a
> different name for the GRUB variable, I don't really have a preference.
>
> Glenn
>
> [1] https://mail.gnu.org/archive/html/grub-devel/2023-03/msg00072.html
>
> Glenn Washburn (2):
>   tests: Add efienv_test for testing efi-export-env and efi-load-env
>   efi: Print GDB command for loading symbols if variable exists
>
> Peter Jones (2):
>   efi: Load env block from GRUB_ENV EFI variable in early init
>   efi: Add efi-export-env and efi-load-env commands
>
>  Makefile.util.def            |   6 ++
>  docs/grub.texi               |  24 +++++
>  grub-core/Makefile.core.def  |   7 ++
>  grub-core/commands/efi/env.c | 182 +++++++++++++++++++++++++++++++++++
>  grub-core/kern/efi/efi.c     |   3 +
>  grub-core/kern/efi/init.c    |  37 +++++++
>  grub-core/lib/envblk.c       |  43 +++++++++
>  include/grub/efi/efi.h       |   5 +
>  include/grub/lib/envblk.h    |   3 +
>  tests/efienv_test.in         |  57 +++++++++++
>  10 files changed, 367 insertions(+)
>  create mode 100644 grub-core/commands/efi/env.c
>  create mode 100644 tests/efienv_test.in
>
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c0f67d06016ad1f7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Have you considered that some firmwares brick if EFI stor=
age is over 50% full? Why not having a file on ESP instead?</div><br><div c=
lass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 27 juil.=
 2023, 00:09, Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.=
com">development@efficientek.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">This patch series (for me) was motivated by the &=
quot;gdb: Add more support for<br>
debugging on EFI platforms&quot; patch series, which allowed printing in ea=
rly<br>
EFI init of the GDB command for properly loading symbols. That approach of<=
br>
having the functionality be included at compile time was ultimately<br>
rejected. During the discussion of that series, Robbie suggested[1] using<b=
r>
patches by Peter and in the Redhat downstream repo which uses an EFI<br>
variable to store a GRUB env block. Using this, a user could store a<br>
variable in the env block stored in the EFI variable and then have GRUB<br>
load that env block in early init as a way to enable the printing of the<br=
>
GDB command.<br>
<br>
I&#39;ve taken the original patches by Peter, made more suitable for includ=
ing<br>
in GRUB, fixed some bugs, and added a minor feature. The first patch, adds<=
br>
env block loading in early EFI init from the GRUB_ENV EFI variable. The<br>
second patch is included to provide tools for GRUB to set this EFI env<br>
block itself, as opposed to needing to use the method suggested by<br>
Robbie[1], which requires GNU/Linux and the user-space grub2-editenv<br>
utility. Of course, if GRUB is crashing before one can run the<br>
efi-export-env command, then other ways of creating and setting the EFI<br>
envblk variable are necessary. The third patch adds a test which checks the=
<br>
usability of the commands and the early init loading. And the last patch,<b=
r>
whichvmotivated this series, prints the GDB command string if the GRUB<br>
variable named &quot;enable_earlyinit_gdbinfo&quot; is present and is set t=
o &quot;1&quot;, after<br>
the env block is loaded from the GRUB_ENV EFI variable. We might want a<br>
different name for the GRUB variable, I don&#39;t really have a preference.=
<br>
<br>
Glenn<br>
<br>
[1] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-03/msg0007=
2.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://mail.gnu.or=
g/archive/html/grub-devel/2023-03/msg00072.html</a><br>
<br>
Glenn Washburn (2):<br>
=C2=A0 tests: Add efienv_test for testing efi-export-env and efi-load-env<b=
r>
=C2=A0 efi: Print GDB command for loading symbols if variable exists<br>
<br>
Peter Jones (2):<br>
=C2=A0 efi: Load env block from GRUB_ENV EFI variable in early init<br>
=C2=A0 efi: Add efi-export-env and efi-load-env commands<br>
<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A06 ++<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 24 +++++<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 |=C2=A0 =C2=A07 ++<br>
=C2=A0grub-core/commands/efi/env.c | 182 ++++++++++++++++++++++++++++++++++=
+<br>
=C2=A0grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A03 +<br>
=C2=A0grub-core/kern/efi/init.c=C2=A0 =C2=A0 |=C2=A0 37 +++++++<br>
=C2=A0grub-core/lib/envblk.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 43 +++++++++=
<br>
=C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A05 +<br=
>
=C2=A0include/grub/lib/envblk.h=C2=A0 =C2=A0 |=C2=A0 =C2=A03 +<br>
=C2=A0tests/<a href=3D"http://efienv_test.in" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">efienv_test.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 57 +++++++++++<br>
=C2=A010 files changed, 367 insertions(+)<br>
=C2=A0create mode 100644 grub-core/commands/efi/env.c<br>
=C2=A0create mode 100644 tests/<a href=3D"http://efienv_test.in" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">efienv_test.in</a><br>
<br>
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

--000000000000c0f67d06016ad1f7--

