Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJxLi-0008IL-L4
	for mharc-grub-devel@gnu.org; Sat, 28 Aug 2021 08:22:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38108)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1mJxLg-0008IC-NY
 for grub-devel@gnu.org; Sat, 28 Aug 2021 08:22:12 -0400
Received: from air.basealt.ru ([194.107.17.39]:49240)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1mJxLd-0000Od-23
 for grub-devel@gnu.org; Sat, 28 Aug 2021 08:22:12 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 0A38758980A; Sat, 28 Aug 2021 12:22:01 +0000 (UTC)
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com
 [209.85.167.43])
 by air.basealt.ru (Postfix) with ESMTPSA id D602A589887
 for <grub-devel@gnu.org>; Sat, 28 Aug 2021 12:21:57 +0000 (UTC)
Received: by mail-lf1-f43.google.com with SMTP id m18so6269093lfl.10
 for <grub-devel@gnu.org>; Sat, 28 Aug 2021 05:21:57 -0700 (PDT)
X-Gm-Message-State: AOAM533hcwbJs90c/5zOR+VdzsiGchn5LRsAMOJQThLsancO/8FsV2N0
 fGKj2uXKD5jtLtksalnjoQ+sC0cgzZ1OyCm4ag0=
X-Google-Smtp-Source: ABdhPJzoVahPng8Jq3LtyeLsnkUCoLCPQ6kDww8n2wynYCFPLR7Gm7fYXJZQvpXfKWp6Lqug7Pree9XsZkK+JjNL1Og=
X-Received: by 2002:a05:6512:2315:: with SMTP id
 o21mr10775981lfu.138.1630153317369; 
 Sat, 28 Aug 2021 05:21:57 -0700 (PDT)
MIME-Version: 1.0
References: <20210602211235.377366-1-arei@altlinux.org>
 <CAOnJCU+SPskjrvrypSMe6A9wRCuZEtDTy86D1WwY=+2xXvrQmg@mail.gmail.com>
 <CA+HMz3hJUcAhaK9C6MuxgO66=_JqOdu_EPoV3c948q2VLJGRkg@mail.gmail.com>
In-Reply-To: <CA+HMz3hJUcAhaK9C6MuxgO66=_JqOdu_EPoV3c948q2VLJGRkg@mail.gmail.com>
From: Nikita Ermakov <arei@altlinux.org>
Date: Sat, 28 Aug 2021 15:21:21 +0300
X-Gmail-Original-Message-ID: <CANA1cBK6nR5uPN2mTpeH8WwTJU-GJj1vYWCxUBNyPXpbj3EHKw@mail.gmail.com>
Message-ID: <CANA1cBK6nR5uPN2mTpeH8WwTJU-GJj1vYWCxUBNyPXpbj3EHKw@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
To: Fu Wei <tekkamanninja@gmail.com>, Atish Patra <atishp@atishpatra.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, 
 Atish Patra <Atish.Patra@wdc.com>, Daniel Kiper <dkiper@net-space.pl>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Leif Lindholm <leif.lindholm@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=194.107.17.39; envelope-from=arei@altlinux.org;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Aug 2021 12:22:13 -0000

Hi Atish, Fu,

On Fri, 27 Aug 2021 at 19:29, Fu Wei <tekkamanninja@gmail.com> wrote:
>
> Hi Atish,
>
> Great thanks for adding me the loop!
>
> I have tested this these whole patchset on Starlight board and Allwinner =
D1 ,
>
> https://github.com/tekkamanninja/grub/tree/riscv_devel_Nikita_V2
>
> I would be nice If you can add my Tested-by for this patchset!
>
> Tested-by: Wei Fu <tekkamanninja@gmail.com>
>
Fu, thank you for the test and the patch regarding boot-hartid.
I can send V3 with "Tested-by: Wei Fu <tekkamanninja@gmail.com>"
appended to the patchset and add the 8'th patch to set boot-hartid.
Is it ok?

> Atish Patra <atishp@atishpatra.org> =E4=BA=8E2021=E5=B9=B48=E6=9C=8828=E6=
=97=A5=E5=91=A8=E5=85=AD =E4=B8=8A=E5=8D=8812:22=E5=86=99=E9=81=93=EF=BC=9A
> >
> > On Wed, Jun 2, 2021 at 2:13 PM Nikita Ermakov <arei@altlinux.org> wrote=
:
> > >
> > > Hello,
> > >
> > > This is the second version of the patch series. The patch series is a=
lmost the
> > > same as the previous one except that the Heinrich's suggestions were
> > > implemented.
> > >
> > > This series contains patches to add support for LoadFile2 protocol to=
 load
> > > initrd on EFI systems. Also it contains patches to load Linux kernel =
with EFI
> > > stub on riscv platforms and unites arm and riscv codes together into =
common
> > > loader code for EFI systems.
> >
> > + Wei Fu who tested this series on Beagleboard.
> >
> > According to Wei we do another patch to add a boot-hartid entry in the
> > chosen node if DTB is
> > loaded from grub instead of U-Boot [1].
> >
> > [1] https://github.com/tekkamanninja/grub/commit/99c5dc1ba897e506f185eb=
19d4dadc6d41937214
> > >
> > > Ard Biesheuvel (3):
> > >   efi: add definition of LoadFile2 protocol
> > >   efi: implemented LoadFile2 initrd loading protocol for Linux
> > >   linux: ignore FDT unless we need to modify it
> > >
> > > Atish Patra (3):
> > >   loader: Move arm64 linux loader to common code
> > >   RISC-V: Update image header
> > >   RISC-V: Use common linux loader
> > >
> > > Nikita Ermakov (1):
> > >   loader: drop argv[] argument in grub_initrd_load()
> > >
> > >  grub-core/Makefile.core.def               |   8 +-
> > >  grub-core/commands/efi/lsefi.c            |   1 +
> > >  grub-core/loader/arm/linux.c              |   2 +-
> > >  grub-core/loader/efi/fdt.c                |   7 +-
> > >  grub-core/loader/{arm64 =3D> efi}/linux.c   | 143 ++++++++++++++++++=
+---
> > >  grub-core/loader/i386/linux.c             |   2 +-
> > >  grub-core/loader/i386/pc/linux.c          |   2 +-
> > >  grub-core/loader/i386/xen.c               |   3 +-
> > >  grub-core/loader/ia64/efi/linux.c         |   2 +-
> > >  grub-core/loader/linux.c                  |   4 +-
> > >  grub-core/loader/mips/linux.c             |   2 +-
> > >  grub-core/loader/powerpc/ieee1275/linux.c |   2 +-
> > >  grub-core/loader/riscv/linux.c            |  59 ---------
> > >  grub-core/loader/sparc64/ieee1275/linux.c |   2 +-
> > >  include/grub/arm/linux.h                  |   2 +-
> > >  include/grub/arm64/linux.h                |   2 +-
> > >  include/grub/efi/api.h                    |  15 +++
> > >  include/grub/linux.h                      |   2 +-
> > >  include/grub/riscv32/linux.h              |  16 +--
> > >  include/grub/riscv64/linux.h              |  16 +--
> > >  20 files changed, 185 insertions(+), 107 deletions(-)
> > >  rename grub-core/loader/{arm64 =3D> efi}/linux.c (72%)
> > >  delete mode 100644 grub-core/loader/riscv/linux.c
> > >
> > > --
> > > 2.29.3
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > --
> > Regards,
> > Atish

--=20
Thanks,
Nikita
B8 00 4C CD 21

