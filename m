Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osRbB-0004hj-Gb
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 11:37:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osRb7-0004ev-9g
 for grub-devel@gnu.org; Tue, 08 Nov 2022 11:37:14 -0500
Received: from ams.source.kernel.org ([145.40.68.75])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osRb5-0000XH-HL
 for grub-devel@gnu.org; Tue, 08 Nov 2022 11:37:13 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 4B407B81B37
 for <grub-devel@gnu.org>; Tue,  8 Nov 2022 16:37:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83F0C433D7
 for <grub-devel@gnu.org>; Tue,  8 Nov 2022 16:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1667925424;
 bh=ZEIRUV/SaHkQKttCXg4XA3XjiQz4wENPJDdyAbxpjJ4=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=jS/Icw+XhUbWUGkecZS4/pm8wGo10T9gaqPJewO8HrZUiSPwkc6vQkLEAAr1t4FyI
 RwgzvPdVJNZTCBFY8HVwElJKg+Y90u8Dto2U7ha3sWUm/w1SWNAcObhLOOuAe5+9ll
 rfeGBLhoRswEEfrBtQ28cCQLFA61aN6EgJqXXI/WnOnPBQFTKAXt89TNkzOywIWQrO
 u5xS9LN6IYfcNpuNuTtLVbTcMk7JSfufJSo+3XisJ4L0PW77Mf6IdsLLdhE/5SOURa
 DKmCHjwDP+IbEMDqb+4YDPSr9e5f33wsO+DHMQdnUSS3o53r/xSHYz8w+PhoEL2sWR
 zLgks1AvGOysA==
Received: by mail-lj1-f182.google.com with SMTP id b9so21937848ljr.5
 for <grub-devel@gnu.org>; Tue, 08 Nov 2022 08:37:04 -0800 (PST)
X-Gm-Message-State: ACrzQf0NaFLU7n1Is+gxKiQOKMMTMQcX4EhzIz9paNwOlQzPuqeeDBUz
 Dr0ryAuCv755Ad5EkjYi3otZ7BU9hgl+kISG3d4=
X-Google-Smtp-Source: AMsMyM5dezd3Z2YIUavin87b2w6Sfte44fzT08AbPk0DRwV+uuIhIvSPmmH7FbeMmhjnfstZZ2/HXC07lJ+FNiQg/jA=
X-Received: by 2002:a2e:6119:0:b0:277:593e:c2af with SMTP id
 v25-20020a2e6119000000b00277593ec2afmr17114168ljb.516.1667925422934; Tue, 08
 Nov 2022 08:37:02 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
In-Reply-To: <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Tue, 8 Nov 2022 17:36:51 +0100
X-Gmail-Original-Message-ID: <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
Message-ID: <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Atish Patra <atishp@rivosinc.com>, grub-devel@gnu.org, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Fu Wei <tekkamanninja@gmail.com>, 
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>, 
 Atish Patra <atishp@atishpatra.org>,
 Julian Andres Klode <julian.klode@canonical.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=145.40.68.75; envelope-from=ardb@kernel.org;
 helo=ams.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 08 Nov 2022 16:37:14 -0000

On Tue, 8 Nov 2022 at 16:59, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:
> > Update the RISC-V Linux kernel image headers as per the current header.
> >
> > Reference:
> > <Linux kernel source>/Documentation/riscv/boot-image-header.rst
> >
> > 474efecb65dc: ("riscv: modify the Image header to improve compatibility with the ARM64 header")
>
> The latest commit which updates Documentation/riscv/boot-image-header.rst is
> 1d5c17e47028 (RISC-V: Typo fixes in image header and documentation).
>
> > Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > Signed-off-by: Atish Patra <atishp@rivosinc.com>
>
> The order of these lines should be reversed...
>
> > ---
> >  include/grub/riscv32/linux.h | 19 ++++++++++---------
> >  include/grub/riscv64/linux.h | 19 +++++++++++--------
> >  2 files changed, 21 insertions(+), 17 deletions(-)
> >
> > diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
> > index 512b777c8a41..a884d4f4760c 100644
> > --- a/include/grub/riscv32/linux.h
> > +++ b/include/grub/riscv32/linux.h
> > @@ -19,21 +19,22 @@
> >  #ifndef GRUB_RISCV32_LINUX_HEADER
> >  #define GRUB_RISCV32_LINUX_HEADER 1
> >
> > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > -
> > -/* From linux/Documentation/riscv/booting.txt */
> > +/* From linux/Documentation/riscv/boot-image-header.rst */
> >  struct linux_riscv_kernel_header
> >  {
> >    grub_uint32_t code0;               /* Executable code */
> >    grub_uint32_t code1;               /* Executable code */
> > -  grub_uint64_t text_offset; /* Image load offset */
> > -  grub_uint64_t res0;                /* reserved */
> > -  grub_uint64_t res1;                /* reserved */
> > +  grub_uint64_t text_offset; /* Image load offset, little endian */
> > +  grub_uint64_t image_size;  /* Effective Image size, little endian */
> > +  grub_uint64_t flags;               /* kernel flags, little endian */
> > +  grub_uint32_t version;     /* Version of this header */
> > +  grub_uint32_t res1;                /* reserved */
> >    grub_uint64_t res2;                /* reserved */
> > -  grub_uint64_t res3;                /* reserved */
> > -  grub_uint64_t res4;                /* reserved */
> > -  grub_uint32_t magic;               /* Magic number, little endian, "RSCV" */
> > +  grub_uint64_t magic;               /* magic (RISC-V specifc, deprecated)*/
> > +  grub_uint32_t magic2;              /* Magic number 2 (to match the ARM64 'magic' field pos) */
> >    grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
>
> I can agree that hdr_offset makes more sense but
> Documentation/riscv/boot-image-header.rst names this member as res3.
> So, I would rename hdr_offset to res3 too. Or fix
> Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> preferred, explain in the commit message why you do not rename this
> member and add to the comment that this member is named res3 in the
> documentation.
>

Can we get rid of these header definitions entirely?

The only GRUB code that seems to care about the fields that are not
defined in the PE/COFF spec is grub_cmd_file(), which currently parses
the magic field, but given that we only support EFI boot anyway, that
code should just parse the PE machine type instead.

