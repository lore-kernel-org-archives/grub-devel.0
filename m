Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2UBz-0003tg-UM
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 04:24:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1p2UBy-0003tU-EP
 for grub-devel@gnu.org; Tue, 06 Dec 2022 04:24:46 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1p2UBw-000089-6H
 for grub-devel@gnu.org; Tue, 06 Dec 2022 04:24:46 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 q17-20020a17090aa01100b002194cba32e9so17488444pjp.1
 for <grub-devel@gnu.org>; Tue, 06 Dec 2022 01:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atishpatra.org; s=google;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qfLDQ0ju5J27vqoEvYniYSlAeJjxEIkBUbg4N4ARF/0=;
 b=ZKBaju7Jhsu5g32ecGaOOpcvERGk1uFiXozzLfeP4lkMvrGPbag4bajd/BXPh+MCBq
 vAkd5Tznd9sWbkudrrKsk4qWk4khJ8tdkNjZ3KTElInkZiLyp3FF8cG50k2a4oBJKc6J
 RQUFK5BzPmNeghymb9uit3CFCNfbR3FmwT0Xo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qfLDQ0ju5J27vqoEvYniYSlAeJjxEIkBUbg4N4ARF/0=;
 b=yXw/D4QlMJY2oRUaVOhTIaETz7zQpz2Oav8E0fFP1AFe4oZ+QFr362rw0IjS/NLcpY
 TB2IvuUzsFP1hNLs42hHwMHMa6X6924eJDXnVXa6R2772O99qfHtoAMJY6pN1v9T4l1+
 /eJy6+S3lyu96p2gME2N6WfZfiqVNXNjxe4Ebo1cQYgbXm66ya6QXL2Hg7KegjDgSpII
 GkpE88hn0oDnpRQRaAJ8YHl5HimGm6fcq2tWFFfJ/5XR5uTlyL3eOiIknLvluI1knQiU
 XkrZYMo35mzOVzno+bD7udpAOQUVKutycYqYGuJR8qygBXit1eIJHK7HUZdxS5b/jGLd
 24rg==
X-Gm-Message-State: ANoB5pkFnfKfUNlz3IJ01YJ/gatqKpc6bLLxV5RVsmRz3/i6O9wlA/GY
 8itOt7gGHr8DvcU0YTVm6QG+H3Mw4pNXN1+Gj+zM
X-Google-Smtp-Source: AA0mqf5/Cf5V9gm3c+fzls0I3KctdPQ18XpFfvLgyCuf0l763GudyZPumBS7J6mmcPieYUgag1pW9YARPKNyyuSC4hY=
X-Received: by 2002:a17:902:7b8d:b0:189:b0a3:cf55 with SMTP id
 w13-20020a1709027b8d00b00189b0a3cf55mr26285769pll.71.1670318681809; Tue, 06
 Dec 2022 01:24:41 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAHBxVyHP67U0MyyvLgb+EbxtPmUu5XNqygD4+1LoVVMLuS00-w@mail.gmail.com>
 <bdc5a92d67cc3d3b8f29c00f6fcc85973996ad52.camel@loongson.cn>
In-Reply-To: <bdc5a92d67cc3d3b8f29c00f6fcc85973996ad52.camel@loongson.cn>
From: Atish Patra <atishp@atishpatra.org>
Date: Tue, 6 Dec 2022 01:24:30 -0800
Message-ID: <CAOnJCUKJd4VWy4fMh6Y4u_f3zkAGp0rRFAeDtYuXL=6Wayq+oQ@mail.gmail.com>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ard Biesheuvel <ardb@kernel.org>, 
 Fu Wei <tekkamanninja@gmail.com>, Leif Lindholm <quic_llindhol@quicinc.com>, 
 Nikita Ermakov <arei@altlinux.org>,
 Julian Andres Klode <julian.klode@canonical.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=atishp@atishpatra.org; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 06 Dec 2022 09:24:46 -0000

On Wed, Nov 23, 2022 at 1:11 AM Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
>
> Is there a new patch?
>

Not sure if you are asking about this series or Ard's series [1].
I got busy with other day jobs and did not get time to revise this
series as that requires a bit of work
to make sure that it doesn't break ARM64 (by removing the arch
specific header files).
I am planning to look into this during the holidays. If anybody else
has some free cycles to revise
the series, please let me know. Apologies for the delay.

[1] https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00153.html

> =E5=9C=A8 2022-11-08=E6=98=9F=E6=9C=9F=E4=BA=8C=E7=9A=84 23:59 -0800=EF=
=BC=8CAtish Kumar Patra=E5=86=99=E9=81=93=EF=BC=9A
> >
> >
> > On Tue, Nov 8, 2022 at 7:56 AM Daniel Kiper <dkiper@net-space.pl>
> > wrote:
> > > On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:
> > > > Update the RISC-V Linux kernel image headers as per the current
> > > > header.
> > > >
> > > > Reference:
> > > > <Linux kernel source>/Documentation/riscv/boot-image-header.rst
> > > >
> > > > 474efecb65dc: ("riscv: modify the Image header to improve
> > > > compatibility with the ARM64 header")
> > >
> > > The latest commit which updates Documentation/riscv/boot-image-
> > > header.rst is
> > > 1d5c17e47028 (RISC-V: Typo fixes in image header and
> > > documentation).
> > >
> > >
> >
> >
> > Yes. I was pointing out the commit the image header was actually
> > modified.
> > I will modify the commit text to reflect the latest commit for the
> > documentation as you suggested.
> >
> > > > Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > > > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> > >
> > > The order of these lines should be reversed...
> > >
> > >
> >
> >
> > Sure. Will do.
> >
> > > > ---
> > > >   include/grub/riscv32/linux.h | 19 ++++++++++---------
> > > >   include/grub/riscv64/linux.h | 19 +++++++++++--------
> > > >   2 files changed, 21 insertions(+), 17 deletions(-)
> > > >
> > > > diff --git a/include/grub/riscv32/linux.h
> > > > b/include/grub/riscv32/linux.h
> > > > index 512b777c8a41..a884d4f4760c 100644
> > > > --- a/include/grub/riscv32/linux.h
> > > > +++ b/include/grub/riscv32/linux.h
> > > > @@ -19,21 +19,22 @@
> > > >   #ifndef GRUB_RISCV32_LINUX_HEADER
> > > >   #define GRUB_RISCV32_LINUX_HEADER 1
> > > >
> > > > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > > > -
> > > > -/* From linux/Documentation/riscv/booting.txt */
> > > > +/* From linux/Documentation/riscv/boot-image-header.rst */
> > > >   struct linux_riscv_kernel_header
> > > >   {
> > > >     grub_uint32_t code0;               /* Executable code */
> > > >     grub_uint32_t code1;               /* Executable code */
> > > > -  grub_uint64_t text_offset; /* Image load offset */
> > > > -  grub_uint64_t res0;                /* reserved */
> > > > -  grub_uint64_t res1;                /* reserved */
> > > > +  grub_uint64_t text_offset; /* Image load offset, little endian
> > > > */
> > > > +  grub_uint64_t image_size;  /* Effective Image size, little
> > > > endian */
> > > > +  grub_uint64_t flags;               /* kernel flags, little
> > > > endian */
> > > > +  grub_uint32_t version;     /* Version of this header */
> > > > +  grub_uint32_t res1;                /* reserved */
> > > >     grub_uint64_t res2;                /* reserved */
> > > > -  grub_uint64_t res3;                /* reserved */
> > > > -  grub_uint64_t res4;                /* reserved */
> > > > -  grub_uint32_t magic;               /* Magic number, little
> > > > endian, "RSCV" */
> > > > +  grub_uint64_t magic;               /* magic (RISC-V specifc,
> > > > deprecated)*/
> > > > +  grub_uint32_t magic2;              /* Magic number 2 (to match
> > > > the ARM64 'magic' field pos) */
> > > >     grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
> > >
> > > I can agree that hdr_offset makes more sense but
> > > Documentation/riscv/boot-image-header.rst names this member as
> > > res3.
> > > So, I would rename hdr_offset to res3 too. Or fix
> > > Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> > > preferred, explain in the commit message why you do not rename this
> > > member and add to the comment that this member is named res3 in the
> > > documentation.
> > >
> > > > +
> > > > +  struct grub_pe_image_header pe_image_header;
> > >
> > > This struct should not be part of linux_riscv_kernel_header struct.
> > > Please take a look at the commit 6d7bb89ef (efi: Move MS-DOS stub
> > > out of
> > > generic PE header definition). And right now I can see this comes
> > > from
> > > ARM headers. I am not sure why we did not spotted and fixed this
> > > issue
> > > when we worked on LoadFile2 series. Atish, could you fix this too?
> > > Of
> > > course in separate patch before this one. And if you could align
> > > ARM
> > > headers structs with current Linux documentation that would be
> > > perfect...
> > >
> >
> >
> > > Same comments apply below...
> > >
> > > >   };
> > > >
> > > >   #define linux_arch_kernel_header linux_riscv_kernel_header
> > > > diff --git a/include/grub/riscv64/linux.h
> > > > b/include/grub/riscv64/linux.h
> > > > index 3630c30fbf1a..a69046de34ef 100644
> > > > --- a/include/grub/riscv64/linux.h
> > > > +++ b/include/grub/riscv64/linux.h
> > > > @@ -19,23 +19,26 @@
> > > >   #ifndef GRUB_RISCV64_LINUX_HEADER
> > > >   #define GRUB_RISCV64_LINUX_HEADER 1
> > > >
> > > > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > > > +#include <grub/efi/pe32.h>
> > > >
> > > >   #define GRUB_EFI_PE_MAGIC    0x5A4D
> > > >
> > > > -/* From linux/Documentation/riscv/booting.txt */
> > > > +/* From linux/Documentation/riscv/boot-image-header.rst */
> > > >   struct linux_riscv_kernel_header
> > > >   {
> > > >     grub_uint32_t code0;               /* Executable code */
> > > >     grub_uint32_t code1;               /* Executable code */
> > > > -  grub_uint64_t text_offset; /* Image load offset */
> > > > -  grub_uint64_t res0;                /* reserved */
> > > > -  grub_uint64_t res1;                /* reserved */
> > > > +  grub_uint64_t text_offset; /* Image load offset, little endian
> > > > */
> > > > +  grub_uint64_t image_size;  /* Effective Image size, little
> > > > endian */
> > > > +  grub_uint64_t flags;               /* kernel flags, little
> > > > endian */
> > > > +  grub_uint32_t version;     /* Version of this header */
> > > > +  grub_uint32_t res1;                /* reserved */
> > > >     grub_uint64_t res2;                /* reserved */
> > > > -  grub_uint64_t res3;                /* reserved */
> > > > -  grub_uint64_t res4;                /* reserved */
> > > > -  grub_uint32_t magic;               /* Magic number, little
> > > > endian, "RSCV" */
> > > > +  grub_uint64_t magic;               /* magic (RISC-V specifc,
> > > > deprecated)*/
> > > > +  grub_uint32_t magic2;              /* Magic number 2 (to match
> > > > the ARM64 'magic' field pos) */
> > > >     grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
> > > > +
> > > > +  struct grub_pe_image_header pe_image_header;
> > > >   };
> > >
> > > Daniel
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> --
> Best Regards
> Xiaotian Wu
>


--=20
Regards,
Atish

