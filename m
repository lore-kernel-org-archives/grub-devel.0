Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qPUWI-00066H-A2
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2023 16:57:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qPUWD-000668-SJ
 for grub-devel@gnu.org; Fri, 28 Jul 2023 16:57:02 -0400
Received: from mail-vs1-xe34.google.com ([2607:f8b0:4864:20::e34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qPUW8-0007rd-2q
 for grub-devel@gnu.org; Fri, 28 Jul 2023 16:56:59 -0400
Received: by mail-vs1-xe34.google.com with SMTP id
 ada2fe7eead31-440b66adc81so1021896137.1
 for <grub-devel@gnu.org>; Fri, 28 Jul 2023 13:56:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1690577814;
 x=1691182614; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=VKe15DDtyo2iu8O2XIlgJyGoL5XiTNC/3M/ECbG9wyw=;
 b=vaUzs1aBLf1uOexqHkpJd27f9ljwoypzF2+mWIyPEwmYSHw286fo9Vy9JwZPFo2tf4
 zqhAZ4Dok+6x3Yu0cRJakao+SreAVwq0sbxRsQlASTHGF3dlQcCHtq4XRiyd+ddJ1v+C
 s+mP/BjKlHkTrYQWB/pWe9sVlT+1LbonPne4cfvxp6kPKPC83F2ySDdHEtvzntKgmqGq
 XezIC1payIfmPfSXv/dwSZyYTKBkct7zbmfzZgmoeNVOYYKhUmvxiFyxD1wTJWkgbTgj
 9D/0tTurHY14112UNhxmQrRMVRoLQM1pWfb5cmVH4rJeoEVhuq04X1J7jwEog0K9ZfO/
 bfEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690577814; x=1691182614;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=VKe15DDtyo2iu8O2XIlgJyGoL5XiTNC/3M/ECbG9wyw=;
 b=drBEpv8c5dxB84H//89chI37Gd6l+n9rF0XVhWFJUlolqAgzqU4ODhP9wmIxLAJlFY
 b+pOh8t8jBjd17nZdHxoNbGtQnJjmgxVFGrwyWjanitPtYAGuEnL3z8HmC+Fdm5WDx8Y
 i1ErYO0/J2p7b0mrqGYQw0DaWtVuiDgYCtcL93tgsH3vYZb9mveXBaaS7r16Y6gYgRkB
 F6kqgCkLSPNF+d+3Acmha9zJAm5NdiK0AxIS/zqHAmvw5mCiWmUPgldgVbnC70v+71sN
 vAlpmjMIBDdlEIQ2/dBPXYIdQZtSjs+UQN6LR86hqlFq/WuAQGw1yZJZsmRPVZVbaUoy
 tgUA==
X-Gm-Message-State: ABy/qLY2lzyMTcuqLlq8jROiowOLLDesblC1MxmiLvDT1Ur55L1PMz3J
 K9+TNOGTmJPpMgCcSIkT4YoERg==
X-Google-Smtp-Source: APBJJlF9Ax1NelJpkRqgWPd2p0FT6OamDQRcA2RuR+AA7tnoEa33EWxspQiza+Adno1IF+rYtQn0Mw==
X-Received: by 2002:a05:6102:3001:b0:443:51a7:b63d with SMTP id
 s1-20020a056102300100b0044351a7b63dmr3100446vsa.23.1690577814078; 
 Fri, 28 Jul 2023 13:56:54 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 d4-20020a67e104000000b004435819b6f9sm638007vsl.20.2023.07.28.13.56.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jul 2023 13:56:53 -0700 (PDT)
Date: Fri, 28 Jul 2023 15:56:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Peter Jones
 <pjones@redhat.com>
Subject: Re: [PATCH 0/4] EFI envblk
Message-ID: <20230728155647.2d5006de@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JNHLpKrJtPL2cE0iqBjo+N5hH0BYh2dzer9k2jhhj8h6Q@mail.gmail.com>
References: <cover.1690405064.git.development@efficientek.com>
 <CAEaD8JNHLpKrJtPL2cE0iqBjo+N5hH0BYh2dzer9k2jhhj8h6Q@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::e34;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe34.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 28 Jul 2023 20:57:02 -0000

On Thu, 27 Jul 2023 00:49:06 +0300
"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:

> Have you considered that some firmwares brick if EFI storage is over 50%
> full? Why not having a file on ESP instead?

What if the ESP is readonly? What if there is no ESP? I take your point
about crappy firmwares. As mentioned these patches come from RedHat's
downstream GRUB and I believe they are using them in production. So
apparently this hasn't been an issue for their users. Now I suspect
its probably almost never getting used, so perhaps its a low
probability that the issue you mention is seen.

Should there be giant warnings in the usage, documentation, or command
execution (with confirmation)? How big of a problem is it really
(considering the likelihood that this might be used on one of those
machines)?

Glenn

>=20
> Le jeu. 27 juil. 2023, 00:09, Glenn Washburn <development@efficientek.com>
> a =C3=A9crit :
>=20
> > This patch series (for me) was motivated by the "gdb: Add more support =
for
> > debugging on EFI platforms" patch series, which allowed printing in ear=
ly
> > EFI init of the GDB command for properly loading symbols. That approach=
 of
> > having the functionality be included at compile time was ultimately
> > rejected. During the discussion of that series, Robbie suggested[1] usi=
ng
> > patches by Peter and in the Redhat downstream repo which uses an EFI
> > variable to store a GRUB env block. Using this, a user could store a
> > variable in the env block stored in the EFI variable and then have GRUB
> > load that env block in early init as a way to enable the printing of the
> > GDB command.
> >
> > I've taken the original patches by Peter, made more suitable for includ=
ing
> > in GRUB, fixed some bugs, and added a minor feature. The first patch, a=
dds
> > env block loading in early EFI init from the GRUB_ENV EFI variable. The
> > second patch is included to provide tools for GRUB to set this EFI env
> > block itself, as opposed to needing to use the method suggested by
> > Robbie[1], which requires GNU/Linux and the user-space grub2-editenv
> > utility. Of course, if GRUB is crashing before one can run the
> > efi-export-env command, then other ways of creating and setting the EFI
> > envblk variable are necessary. The third patch adds a test which checks=
 the
> > usability of the commands and the early init loading. And the last patc=
h,
> > whichvmotivated this series, prints the GDB command string if the GRUB
> > variable named "enable_earlyinit_gdbinfo" is present and is set to "1",
> > after
> > the env block is loaded from the GRUB_ENV EFI variable. We might want a
> > different name for the GRUB variable, I don't really have a preference.
> >
> > Glenn
> >
> > [1] https://mail.gnu.org/archive/html/grub-devel/2023-03/msg00072.html
> >
> > Glenn Washburn (2):
> >   tests: Add efienv_test for testing efi-export-env and efi-load-env
> >   efi: Print GDB command for loading symbols if variable exists
> >
> > Peter Jones (2):
> >   efi: Load env block from GRUB_ENV EFI variable in early init
> >   efi: Add efi-export-env and efi-load-env commands
> >
> >  Makefile.util.def            |   6 ++
> >  docs/grub.texi               |  24 +++++
> >  grub-core/Makefile.core.def  |   7 ++
> >  grub-core/commands/efi/env.c | 182 +++++++++++++++++++++++++++++++++++
> >  grub-core/kern/efi/efi.c     |   3 +
> >  grub-core/kern/efi/init.c    |  37 +++++++
> >  grub-core/lib/envblk.c       |  43 +++++++++
> >  include/grub/efi/efi.h       |   5 +
> >  include/grub/lib/envblk.h    |   3 +
> >  tests/efienv_test.in         |  57 +++++++++++
> >  10 files changed, 367 insertions(+)
> >  create mode 100644 grub-core/commands/efi/env.c
> >  create mode 100644 tests/efienv_test.in
> >
> > --
> > 2.34.1
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

