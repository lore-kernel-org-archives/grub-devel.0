Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osgER-00014P-UE
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 03:14:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osgEP-000115-GO
 for grub-devel@gnu.org; Wed, 09 Nov 2022 03:14:45 -0500
Received: from ams.source.kernel.org ([145.40.68.75])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osgEM-0002SH-Mf
 for grub-devel@gnu.org; Wed, 09 Nov 2022 03:14:44 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id BDA9DB81D46
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 08:14:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09B6C433B5
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 08:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1667981678;
 bh=Wd7wmJ+urQJnGm+8RRtBdpNkJrmNsfpNEXLL5y9rqwg=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=MILV7f0ysgyHS27bu27YOnskcTVJlS1Fd7Gqs7vON7+eSSfY+LyxAKOP/XlmQX+Fx
 Ijf84r9A22PcrYZ3mr7Ywy40KMGl5Npu/bb6waZf+Y7Hk6RypbFHm9wj7C6g+WLjP2
 +7wQlRpO9hsLPnfK7CwLhDGEnrlVdQfsu+iaJXt5S0X9gl+k99XlJwZNlboay5z6Su
 GgY5CloV1bgE21JS+DHs15QRn6bzNSwa8IRPZkdATIdAlmVLz6aa0xmSBKZqx7ZSVA
 MjksxE3oPP8Z1KM0FvfIXDAmaWuzw9HvDkMhoSbbRdzKijhN4lSAsvTTz/ZWzEGMJU
 fjvJ2rYAYg+ZA==
Received: by mail-lf1-f47.google.com with SMTP id b3so24565583lfv.2
 for <grub-devel@gnu.org>; Wed, 09 Nov 2022 00:14:38 -0800 (PST)
X-Gm-Message-State: ACrzQf0NInw1X4ChIJ9VheAAS46Utsx1AzogAsOZf/96XDwYIjnE4lw6
 opvAwtxEhVrgrO5uwEitVsVXuDeSvF3FutsdmtY=
X-Google-Smtp-Source: AMsMyM7RpzbCZNDX2TUPkE5CvkLrCsVF5WnlTE1Gybpdg/en2HjLA3By5cZIUxL3DB9Ibe/LDHzTFygFjpZ2oDC+ZT4=
X-Received: by 2002:a19:4f53:0:b0:4b1:1f35:279b with SMTP id
 a19-20020a194f53000000b004b11f35279bmr14577123lfk.637.1667981676834; Wed, 09
 Nov 2022 00:14:36 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <CAHBxVyH9uswUq8=c0f0U59tSccPnhaON0UtsNjE_5Ve56-D5NA@mail.gmail.com>
In-Reply-To: <CAHBxVyH9uswUq8=c0f0U59tSccPnhaON0UtsNjE_5Ve56-D5NA@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 9 Nov 2022 09:14:25 +0100
X-Gmail-Original-Message-ID: <CAMj1kXErE3XQLjehc7AorLCyJinwri0ZvRh9PS1Eoz9JrBxRKg@mail.gmail.com>
Message-ID: <CAMj1kXErE3XQLjehc7AorLCyJinwri0ZvRh9PS1Eoz9JrBxRKg@mail.gmail.com>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
To: Atish Kumar Patra <atishp@rivosinc.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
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
X-List-Received-Date: Wed, 09 Nov 2022 08:14:46 -0000

On Wed, 9 Nov 2022 at 09:13, Atish Kumar Patra <atishp@rivosinc.com> wrote:
>
>
>
> On Tue, Nov 8, 2022 at 8:37 AM Ard Biesheuvel <ardb@kernel.org> wrote:
>>
>> On Tue, 8 Nov 2022 at 16:59, Daniel Kiper <dkiper@net-space.pl> wrote:
>> >
>> > On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:
>> > > Update the RISC-V Linux kernel image headers as per the current header.
>> > >
>> > > Reference:
>> > > <Linux kernel source>/Documentation/riscv/boot-image-header.rst
>> > >
>> > > 474efecb65dc: ("riscv: modify the Image header to improve compatibility with the ARM64 header")
>> >
>> > The latest commit which updates Documentation/riscv/boot-image-header.rst is
>> > 1d5c17e47028 (RISC-V: Typo fixes in image header and documentation).
>> >
>> > > Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
>> > > Signed-off-by: Atish Patra <atishp@rivosinc.com>
>> >
>> > The order of these lines should be reversed...
>> >
>> > > ---
>> > >  include/grub/riscv32/linux.h | 19 ++++++++++---------
>> > >  include/grub/riscv64/linux.h | 19 +++++++++++--------
>> > >  2 files changed, 21 insertions(+), 17 deletions(-)
>> > >
>> > > diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
>> > > index 512b777c8a41..a884d4f4760c 100644
>> > > --- a/include/grub/riscv32/linux.h
>> > > +++ b/include/grub/riscv32/linux.h
>> > > @@ -19,21 +19,22 @@
>> > >  #ifndef GRUB_RISCV32_LINUX_HEADER
>> > >  #define GRUB_RISCV32_LINUX_HEADER 1
>> > >
>> > > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
>> > > -
>> > > -/* From linux/Documentation/riscv/booting.txt */
>> > > +/* From linux/Documentation/riscv/boot-image-header.rst */
>> > >  struct linux_riscv_kernel_header
>> > >  {
>> > >    grub_uint32_t code0;               /* Executable code */
>> > >    grub_uint32_t code1;               /* Executable code */
>> > > -  grub_uint64_t text_offset; /* Image load offset */
>> > > -  grub_uint64_t res0;                /* reserved */
>> > > -  grub_uint64_t res1;                /* reserved */
>> > > +  grub_uint64_t text_offset; /* Image load offset, little endian */
>> > > +  grub_uint64_t image_size;  /* Effective Image size, little endian */
>> > > +  grub_uint64_t flags;               /* kernel flags, little endian */
>> > > +  grub_uint32_t version;     /* Version of this header */
>> > > +  grub_uint32_t res1;                /* reserved */
>> > >    grub_uint64_t res2;                /* reserved */
>> > > -  grub_uint64_t res3;                /* reserved */
>> > > -  grub_uint64_t res4;                /* reserved */
>> > > -  grub_uint32_t magic;               /* Magic number, little endian, "RSCV" */
>> > > +  grub_uint64_t magic;               /* magic (RISC-V specifc, deprecated)*/
>> > > +  grub_uint32_t magic2;              /* Magic number 2 (to match the ARM64 'magic' field pos) */
>> > >    grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
>> >
>> > I can agree that hdr_offset makes more sense but
>> > Documentation/riscv/boot-image-header.rst names this member as res3.
>> > So, I would rename hdr_offset to res3 too. Or fix
>> > Documentation/riscv/boot-image-header.rst in the kernel. Or, least
>> > preferred, explain in the commit message why you do not rename this
>> > member and add to the comment that this member is named res3 in the
>> > documentation.
>> >
>>
>> Can we get rid of these header definitions entirely?
>>
>> The only GRUB code that seems to care about the fields that are not
>> defined in the PE/COFF spec is grub_cmd_file(), which currently parses
>> the magic field, but given that we only support EFI boot anyway, that
>> code should just parse the PE machine type instead.
>
>
> If I understand you correctly, you are suggesting to remove the linux_arm64_kernel_header/linux_riscv_kernel_header
> and just define a generic linux_arch_kernel_header which has pe_image_header at the correct offset.
> grub_cmd_file() can just compare the machine type instead of the magic number for the IS_ARM64_LINUX case.
> The other places using linux_arm64_kernel_header will just use the generic structure to compute the section_alignment field from the PE header.
>

Exactly.

