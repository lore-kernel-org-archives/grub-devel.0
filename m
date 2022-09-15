Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oYpTL-0005Pq-Vc
	for mharc-grub-devel@gnu.org; Thu, 15 Sep 2022 10:04:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45318)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oYpTG-0005O4-01
 for grub-devel@gnu.org; Thu, 15 Sep 2022 10:04:03 -0400
Received: from ams.source.kernel.org ([2604:1380:4601:e00::1]:37528)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oYpTB-0002p3-QS
 for grub-devel@gnu.org; Thu, 15 Sep 2022 10:04:01 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id EDDD9B8204B
 for <grub-devel@gnu.org>; Thu, 15 Sep 2022 14:03:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D2EC4347C
 for <grub-devel@gnu.org>; Thu, 15 Sep 2022 14:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1663250629;
 bh=7b3dFidlWZicIAJfrptydviM0bhQ7vOxBMIY7sd7bII=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=PI/M49H9qPsJy6CC993S0BZzMagwSpmqtUyVTowTBtm/1+AydnDe70sgJYNcoJSlD
 pRI409zcrLX5zFyUKmdpwAdMT0lwUfcIfgeQXPyVV+9l3nQMXmxcA332FQepvWGHI8
 tpR91Nf+vXZnOT1ho2OIwUQcJeqJr5QGEn8JMCxZJSAHTN9w+plFm4UJeEdy9my2xm
 8CF/L1lAdmNLxmxnshpPqwVlufioFNQ29Kb7zLuPIoGdUZHpHRR0/z02LnHkvgFHiP
 tesYeDfScs1psm6A4imxsG54LGvUOQiqxM1JPB0vYX58UDOzyYtPHXrA84ZaV+9rve
 Odr+7sXeOQP7w==
Received: by mail-lf1-f44.google.com with SMTP id a8so30470658lff.13
 for <grub-devel@gnu.org>; Thu, 15 Sep 2022 07:03:49 -0700 (PDT)
X-Gm-Message-State: ACrzQf1DAQ5etgxIslcUYc1V02jnWtZ3XCNdUafAV28m+B3Kix1a7c21
 wqZer7FRpSOsMJEEhRNS7/nMYQXruX9lEDDSSN4=
X-Google-Smtp-Source: AMsMyM7IcDAM8HdvYXopiLnA/SuMyMBFQBxpr00y/aZNLIQe6UXr3xucp2RlyoUgKS0shGS+aqyumhPLS35z8FiQVVk=
X-Received: by 2002:a05:6512:c0f:b0:49b:1e8c:59fd with SMTP id
 z15-20020a0565120c0f00b0049b1e8c59fdmr20003lfu.426.1663250627574; Thu, 15 Sep
 2022 07:03:47 -0700 (PDT)
MIME-Version: 1.0
References: <20220908133017.1464494-1-ardb@kernel.org>
 <20220908133017.1464494-2-ardb@kernel.org>
 <YyMYJo0fvY9T6/oo@qc-i7.hemma.eciton.net>
In-Reply-To: <YyMYJo0fvY9T6/oo@qc-i7.hemma.eciton.net>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 15 Sep 2022 16:03:36 +0200
X-Gmail-Original-Message-ID: <CAMj1kXHdYSCT-36xkZ3C+p0ZWjsXSEUkN-SaEqSseD7khtEhSw@mail.gmail.com>
Message-ID: <CAMj1kXHdYSCT-36xkZ3C+p0ZWjsXSEUkN-SaEqSseD7khtEhSw@mail.gmail.com>
Subject: Re: [PATCH v4 1/6] efi: move MS-DOS stub out of generic PE header
 definition
To: Leif Lindholm <quic_llindhol@quicinc.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, 
 Huacai Chen <chenhuacai@loongson.cn>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 dann frazier <dann.frazier@canonical.com>, 
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4601:e00::1;
 envelope-from=ardb@kernel.org; helo=ams.source.kernel.org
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
X-List-Received-Date: Thu, 15 Sep 2022 14:04:03 -0000

On Thu, 15 Sept 2022 at 14:21, Leif Lindholm <quic_llindhol@quicinc.com> wrote:
>
> On Thu, Sep 08, 2022 at 15:30:12 +0200, Ard Biesheuvel wrote:
> > The PE/COFF spec permits the COFF signature and file header to appear
> > anywhere in the file, and the actual offset is recorded in 4 byte
> > little endian field at offset 0x3c of the image.
> >
> > When GRUB is emitted as a PE/COFF binary, we reuse the 128 byte MS-DOS
> > stub (even for non-x86 architectures), putting the COFF signature and
> > file header at offset 0x80. However, other PE/COFF images may use
> > different values, and non-x86 Linux kernels use an offset of 0x40
> > instead.
> >
> > So let's get rid of the grub_pe32_header struct from pe32.h, given that
> > it does not represent anything defined by the PE/COFF spec. Instead,
> > introduce a minimal struct grub_msdos_image_header type based on the
> > PE/COFF spec's description of the image header, and use the offset
> > recorded at file position 0x3c to discover the actual location of the PE
> > signature and the COFF image header.
> >
> > The remaining fields are moved into a struct grub_coff_image_header,
> > which we will use later to access COFF header fields of arbitrary
> > images (and which may therefore appear at different offsets)
> >
> > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> > ---
> >  grub-core/kern/efi/efi.c |  8 ++++++--
> >  include/grub/efi/pe32.h  | 16 ++++++++++++----
> >  2 files changed, 18 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> > index e8a976a22f15..f85587d66635 100644
> > --- a/grub-core/kern/efi/efi.c
> > +++ b/grub-core/kern/efi/efi.c
> > @@ -302,7 +302,8 @@ grub_addr_t
> >  grub_efi_modules_addr (void)
> >  {
> >    grub_efi_loaded_image_t *image;
> > -  struct grub_pe32_header *header;
> > +  struct grub_msdos_image_header *dos_header;
> > +  struct grub_coff_image_header *header;
> >    struct grub_pe32_coff_header *coff_header;
> >    struct grub_pe32_section_table *sections;
> >    struct grub_pe32_section_table *section;
> > @@ -313,7 +314,10 @@ grub_efi_modules_addr (void)
> >    if (! image)
> >      return 0;
> >
> > -  header = image->image_base;
> > +  dos_header = (struct grub_msdos_image_header *)image->image_base;
> > +
> > +  header = (struct grub_coff_image_header *) ((char *) dos_header
> > +                                              + dos_header->pe_signature_offset);
> >    coff_header = &(header->coff_header);
>
> This is where I get semantically confused.
> We now have a coff_image_header called header (pointing at the space
> for the PE\0\0 signature, which comes immediately before the COFF
> header, and isn't part of it).
>
> And then we have a pe32_coff_header called coff_header, pointing at
> the machine field (the start) of the COFF header.
>
> Since "header" is no longer referring to an image header, could we
> chuck out the signature as well from the structure and add
> GRUB_PE32_SIGNATURE_SIZE when calculating?
>
> I.e. drop "header" altogether and do:
>
>   dos_header = (struct grub_msdos_image_header *)image->image_base;
>
>   coff_header = (struct grub_coff_image_header *) ((char *) dos_header
>                                               + dos_header->pe_signature_offset
>                                               + GRUB_PE32_SIGNATURE_SIZE
>                                               );
> ?
>

I suppose that should work, but it does mean we have to add  a 'char
signature[GRUB_PE32_SIGNATURE_SIZE];' member to the existing structs
that incorporate grub_coff_image_header, along with adding
GRUB_PE32_SIGNATURE_SIZE every time we refer to the PE header offset.


> >    sections
> >      = (struct grub_pe32_section_table *) ((char *) coff_header
> > diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
> > index 0ed8781f0376..6688d96c0046 100644
> > --- a/include/grub/efi/pe32.h
> > +++ b/include/grub/efi/pe32.h
> > @@ -48,6 +48,17 @@
> >
> >  #define GRUB_PE32_MAGIC                      0x5a4d
> >
> > +struct grub_msdos_image_header
> > +{
> > +  /* This is always 'MZ'. (GRUB_PE32_MAGIC)  */
> > +  grub_uint16_t msdos_magic;
> > +
> > +  grub_uint16_t reserved[29];
> > +
> > +  /* The file offset of the PE signature and COFF image header. */
> > +  grub_uint32_t pe_signature_offset;
> > +};
> > +
> >  /* According to the spec, the minimal alignment is 512 bytes...
> >     But some examples (such as EFI drivers in the Intel
> >     Sample Implementation) use 32 bytes (0x20) instead, and it seems
> > @@ -254,11 +265,8 @@ struct grub_pe32_section_table
> >
> >  #define GRUB_PE32_SIGNATURE_SIZE 4
> >
> > -struct grub_pe32_header
> > +struct grub_coff_image_header
> >  {
> > -  /* This should be filled in with GRUB_PE32_MSDOS_STUB.  */
> > -  grub_uint8_t msdos_stub[GRUB_PE32_MSDOS_STUB_SIZE];
> > -
> >    /* This is always PE\0\0.  */
> >    char signature[GRUB_PE32_SIGNATURE_SIZE];
> >
> > --
> > 2.35.1
> >

