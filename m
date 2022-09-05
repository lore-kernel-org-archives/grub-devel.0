Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVF2s-0004g9-19
	for mharc-grub-devel@gnu.org; Mon, 05 Sep 2022 12:33:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41328)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oVF2q-0004ei-Kl
 for grub-devel@gnu.org; Mon, 05 Sep 2022 12:33:56 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1]:57582)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oVF2o-0002MC-NM
 for grub-devel@gnu.org; Mon, 05 Sep 2022 12:33:56 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 1543A61384
 for <grub-devel@gnu.org>; Mon,  5 Sep 2022 16:33:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02215C43140
 for <grub-devel@gnu.org>; Mon,  5 Sep 2022 16:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1662395630;
 bh=bleMCRkGlzPFZVBL/hUx7jXU6/oLxporWu+yu9H4UbQ=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=BttsgGhe5Hie20jSQIjrvK4HXADwhOHM1XdSbGYzvwXxdg2tu+6YwrJEw96BM+Up+
 iStDuTbixZUWTNZdaCP81ISjfhZoGOTXd+mFEYCNq1AfSqhYgw2ZoBuH4PfI1Z57Fk
 I7NAcHsSyBjJ1/hmn0VtXTpoOQa+4h7ms1Dnq2s/4rUKUNzokQWaLVBkVqppw1kf97
 CUf1Op31YqtUFc4AoXmJGQp6yAchU3lHaDscCrEeZ/KR+97QKsBScm/pfLlUba1nSi
 73gJPEuWUTlCUfh4fRo2vEJm7Pho2/UfEHoNttl4RNek7Vdab3YCSztBuKmFIPboSg
 okNt81pB9oiMA==
Received: by mail-lf1-f51.google.com with SMTP id g7so13752519lfe.11
 for <grub-devel@gnu.org>; Mon, 05 Sep 2022 09:33:49 -0700 (PDT)
X-Gm-Message-State: ACgBeo1cFfrgjhJMIFx7C6RjlQMcEAHalSIgkL5DfWGcts5VuvjG35tm
 NRg5etZKyrrpgZUZr4B3PaQyhmdzrOqpMkOB5jU=
X-Google-Smtp-Source: AA6agR5pNSC5YfzKDXOss6Q1G2N1IgLQlnnYjbs/adlvgxxNyRV2vC29eTWLTmwOKTO3b8ikuCnUdb6r83wdUVhVvCw=
X-Received: by 2002:a05:6512:2294:b0:494:8dc5:10af with SMTP id
 f20-20020a056512229400b004948dc510afmr7710620lfu.426.1662395627883; Mon, 05
 Sep 2022 09:33:47 -0700 (PDT)
MIME-Version: 1.0
References: <20220818145135.2208251-1-ardb@kernel.org>
 <20220818145135.2208251-6-ardb@kernel.org>
 <be2ddf89-5892-3b9e-e81b-c634265229fc@canonical.com>
 <CAMj1kXGRbHuATB-e=kzvx6iYfuxendLS+kyuvVO_HT5ZynmhMA@mail.gmail.com>
In-Reply-To: <CAMj1kXGRbHuATB-e=kzvx6iYfuxendLS+kyuvVO_HT5ZynmhMA@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 5 Sep 2022 18:33:36 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFVNVN9GLo6KmHrKi1bRY02mBK_F1KY_XDE0asuG72KPQ@mail.gmail.com>
Message-ID: <CAMj1kXFVNVN9GLo6KmHrKi1bRY02mBK_F1KY_XDE0asuG72KPQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] linux/arm: account for COFF headers appearing at
 unexpected offsets
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>, 
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, 
 Huacai Chen <chenhuacai@loongson.cn>, dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 05 Sep 2022 16:33:56 -0000

On Mon, 5 Sept 2022 at 00:12, Ard Biesheuvel <ardb@kernel.org> wrote:
>
> On Fri, 2 Sept 2022 at 12:02, Heinrich Schuchardt
> <heinrich.schuchardt@canonical.com> wrote:
> >
> > On 8/18/22 16:51, Ard Biesheuvel wrote:
> > > The way we load the Linux and PE/COFF image headers depends on a fixed
> > > placement of the COFF header at offset 0x40 into the file. This is a
> > > reasonable default, given that this is where Linux emits it today.
> > > However, in order to comply with the PE/COFF spec, which allows this
> > > header to appear anywhere in the file, let's ensure that we read the
> > > header from where it actually appears in the file if it is not located
> > > at offset 0x40.
> > >
> > > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> > > ---
> > >   grub-core/loader/arm64/linux.c | 15 +++++++++++++++
> > >   1 file changed, 15 insertions(+)
> > >
> > > diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> > > index 7c0f17cf933d..56ba8d0a6ea3 100644
> > > --- a/grub-core/loader/arm64/linux.c
> > > +++ b/grub-core/loader/arm64/linux.c
> > > @@ -63,6 +63,21 @@ grub_arch_efi_linux_load_image_header (grub_file_t file,
> > >     grub_dprintf ("linux", "UEFI stub kernel:\n");
> > >     grub_dprintf ("linux", "PE/COFF header @ %08x\n", lh->hdr_offset);
> > >
> > > +  /*
> > > +   * The PE/COFF spec permits the COFF header to appear anywhere in the file, so
> > > +   * we need to double check whether it was where we expected it, and if not, we
> > > +   * must load it from the correct offset into the coff_image_header field of
> > > +   * struct linux_arch_kernel_header.
> > > +   */
> > > +  if ((grub_uint8_t *) lh + lh->hdr_offset != (grub_uint8_t *) &lh->coff_image_header)
> > > +    {
> > > +      grub_file_seek (file, lh->hdr_offset);
> > > +
> > > +      if (grub_file_read (file, &lh->coff_image_header, sizeof(struct grub_coff_image_header))
> > > +         != sizeof(struct grub_coff_image_header))
> > > +       return grub_error(GRUB_ERR_FILE_READ_ERROR, "failed to read COFF image header");
> > > +    }
> >
> > Why do we use multiple reads? We need the whole binary for booting.
>
> We need multiple reads because the PE/COFF header describes the
> mapping from file offsets to memory offsets - even if Linux kernels
> generally use a 1:1 mapping between the location of a PE/COFF section
> in the file and in memory, the PE/COFF spec does not require this at
> all.
>
> So reading the whole file into memory might require multiple
> memcpy/memmove calls to rearrange the copied file in memory so it
> matches the section layout as the header describes it.
>
> Therefore, reading just the header is a reasonable thing to do here.
> And note that the second read only happens when the header layout
> deviates from the expected default.
>
> > Reading the complete file into memory once should be good enough. But
> > that seems to be more a question of overall design.
> >
> > In grub_efi_modules_addr() the same logic is needed.
>
> Not really. grub_efi_modules_addr() is only used to load GRUB's own
> PE/COFF image, and its layout is known a priori. So having this logic
> there is essentially dead code.
>
> > It is not ARM
> > specific. Please, move it to a common code module.
> >
>
> That makes sense - I'll move it to an appropriate common source file.
>

Actually, this is not as straight-forward as it may seem: struct
linux_arch_kernel_header is used in this function, which is specific
to linux so it does not belong in the generic EFI part of the code.

I am going to leave this as-is for the time being.

