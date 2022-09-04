Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oUxrC-0003xz-Pt
	for mharc-grub-devel@gnu.org; Sun, 04 Sep 2022 18:12:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55266)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oUxrA-0003xa-VL
 for grub-devel@gnu.org; Sun, 04 Sep 2022 18:12:45 -0400
Received: from dfw.source.kernel.org ([139.178.84.217]:34582)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oUxr8-0001Ms-Rb
 for grub-devel@gnu.org; Sun, 04 Sep 2022 18:12:44 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id C084761036
 for <grub-devel@gnu.org>; Sun,  4 Sep 2022 22:12:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180ACC433C1
 for <grub-devel@gnu.org>; Sun,  4 Sep 2022 22:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1662329559;
 bh=Rdg7340Mtm3LcnpIyok+4LylTCnl7oPWTbUYsQvukDo=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=ZTCUuh7eRB4f4Y5E8YNwpDyLMZksz1tOfNzsg+mURMh9BFr0sM5ebi0JGNyGng3Dg
 mNvs42loA5625u8hb1ax6JmgQfg9YyYmnxG+pAj3pLbWXpQeGSO4bxdmVFrx4O0sDA
 +C4T8UW55YvezxcVEfa3yrACAQnC4su5AKvEOD/ovNXN0sLm54re4jfiDbDjDV5ACy
 okJ9dtH83DJUTADPJsHxEDtT4K5HMMwFAyQwXml13TSeSCLi48hnjw2Z4lvRiZePqD
 sq2vvPOcmwtQ6fPs60esqh7wZOK73YhVZcwQYGjqxbZsPisFyADCIZeHv+DVZMZUdz
 bQjZD1eWp1pTw==
Received: by mail-lf1-f48.google.com with SMTP id p7so10759815lfu.3
 for <grub-devel@gnu.org>; Sun, 04 Sep 2022 15:12:38 -0700 (PDT)
X-Gm-Message-State: ACgBeo3HyNI2KnNYwr1W10GdKtpisQT9IOWWh0SEFPLxhFKH7/G5b6AC
 Jrg2Hg2NhhpOZy+iHZzihBAQIl51I9Hkx5zZA9k=
X-Google-Smtp-Source: AA6agR6uPsHz+alZx5AgKLvkGlRcNKhXLo98eTkcjErw/d9bop5UkwdMqtle0i9dp1QCINNuSoD8Wm+NmfxDot2KIFw=
X-Received: by 2002:a05:6512:150e:b0:492:d9fd:9bdf with SMTP id
 bq14-20020a056512150e00b00492d9fd9bdfmr14828929lfb.583.1662329557062; Sun, 04
 Sep 2022 15:12:37 -0700 (PDT)
MIME-Version: 1.0
References: <20220818145135.2208251-1-ardb@kernel.org>
 <20220818145135.2208251-6-ardb@kernel.org>
 <be2ddf89-5892-3b9e-e81b-c634265229fc@canonical.com>
In-Reply-To: <be2ddf89-5892-3b9e-e81b-c634265229fc@canonical.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 5 Sep 2022 00:12:25 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGRbHuATB-e=kzvx6iYfuxendLS+kyuvVO_HT5ZynmhMA@mail.gmail.com>
Message-ID: <CAMj1kXGRbHuATB-e=kzvx6iYfuxendLS+kyuvVO_HT5ZynmhMA@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] linux/arm: account for COFF headers appearing at
 unexpected offsets
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>, 
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, 
 Huacai Chen <chenhuacai@loongson.cn>, dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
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
X-List-Received-Date: Sun, 04 Sep 2022 22:12:45 -0000

On Fri, 2 Sept 2022 at 12:02, Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> On 8/18/22 16:51, Ard Biesheuvel wrote:
> > The way we load the Linux and PE/COFF image headers depends on a fixed
> > placement of the COFF header at offset 0x40 into the file. This is a
> > reasonable default, given that this is where Linux emits it today.
> > However, in order to comply with the PE/COFF spec, which allows this
> > header to appear anywhere in the file, let's ensure that we read the
> > header from where it actually appears in the file if it is not located
> > at offset 0x40.
> >
> > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> > ---
> >   grub-core/loader/arm64/linux.c | 15 +++++++++++++++
> >   1 file changed, 15 insertions(+)
> >
> > diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> > index 7c0f17cf933d..56ba8d0a6ea3 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -63,6 +63,21 @@ grub_arch_efi_linux_load_image_header (grub_file_t file,
> >     grub_dprintf ("linux", "UEFI stub kernel:\n");
> >     grub_dprintf ("linux", "PE/COFF header @ %08x\n", lh->hdr_offset);
> >
> > +  /*
> > +   * The PE/COFF spec permits the COFF header to appear anywhere in the file, so
> > +   * we need to double check whether it was where we expected it, and if not, we
> > +   * must load it from the correct offset into the coff_image_header field of
> > +   * struct linux_arch_kernel_header.
> > +   */
> > +  if ((grub_uint8_t *) lh + lh->hdr_offset != (grub_uint8_t *) &lh->coff_image_header)
> > +    {
> > +      grub_file_seek (file, lh->hdr_offset);
> > +
> > +      if (grub_file_read (file, &lh->coff_image_header, sizeof(struct grub_coff_image_header))
> > +         != sizeof(struct grub_coff_image_header))
> > +       return grub_error(GRUB_ERR_FILE_READ_ERROR, "failed to read COFF image header");
> > +    }
>
> Why do we use multiple reads? We need the whole binary for booting.

We need multiple reads because the PE/COFF header describes the
mapping from file offsets to memory offsets - even if Linux kernels
generally use a 1:1 mapping between the location of a PE/COFF section
in the file and in memory, the PE/COFF spec does not require this at
all.

So reading the whole file into memory might require multiple
memcpy/memmove calls to rearrange the copied file in memory so it
matches the section layout as the header describes it.

Therefore, reading just the header is a reasonable thing to do here.
And note that the second read only happens when the header layout
deviates from the expected default.

> Reading the complete file into memory once should be good enough. But
> that seems to be more a question of overall design.
>
> In grub_efi_modules_addr() the same logic is needed.

Not really. grub_efi_modules_addr() is only used to load GRUB's own
PE/COFF image, and its layout is known a priori. So having this logic
there is essentially dead code.

> It is not ARM
> specific. Please, move it to a common code module.
>

That makes sense - I'll move it to an appropriate common source file.


> >     return GRUB_ERR_NONE;
> >   }
> >
>

