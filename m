Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUl6d-0001Di-HF
	for mharc-grub-devel@gnu.org; Fri, 09 Apr 2021 02:59:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1lUl6Z-0001Bj-Bg
 for grub-devel@gnu.org; Fri, 09 Apr 2021 02:58:59 -0400
Received: from mail.kernel.org ([198.145.29.99]:57728)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1lUl6X-0005rG-3x
 for grub-devel@gnu.org; Fri, 09 Apr 2021 02:58:59 -0400
Received: by mail.kernel.org (Postfix) with ESMTPSA id 464E76115C
 for <grub-devel@gnu.org>; Fri,  9 Apr 2021 06:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1617951534;
 bh=xCeA8QMY+cxjdoG5vh1ZVFnQ3ZcMHgwKgWB0gy/oY/s=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=ljT83JPh/cPVtz668Pu9VMOqmeswpHrSBsoR/KEuUOoTf9IeZdjjD12el2yYXM5iy
 a0kAnwKIWClq5wbvTBLLIO0emZEK+8Fp4uOoUNa9MpdI4ed0sg9bIB/aci8WMkXdXq
 ZuDFYd5KzPldgECvYOV512k66YKqv6/SmNUXktdKrNo6V3qwU4QIuO2N0oiF7ZrEOv
 4RLcBCnZXUxiMM9ZeW+WV+glmA486wHo0bzwgJ+tcrAbZOe1CYGQjDpgCT/OCmBc/m
 W1GupbaimgAzoc8oneuWYau1KfZ/CiTTJXPWKDI2ceKKXEXAzERD+NKSdTv9154D2g
 9GcPJKwqUiJ7A==
Received: by mail-ot1-f49.google.com with SMTP id
 y19-20020a0568301d93b02901b9f88a238eso4748860oti.11
 for <grub-devel@gnu.org>; Thu, 08 Apr 2021 23:58:54 -0700 (PDT)
X-Gm-Message-State: AOAM530MQRlhKTW92NxZ/Toa/1PTjrrmdas97wnb6v+L2kE1j3a6qAjn
 vPL71l6DQfmjQWMujaglnB9ZuMWJ3JTpigSaDAw=
X-Google-Smtp-Source: ABdhPJzMoKfMNqxgd/oe2BEUzc5fLt8c1ZFQzXgx1TiYFCLQI8pKQCs70hiottlOef207R0GTYLJrjC1zl9bfmwu9xc=
X-Received: by 2002:a9d:7ccf:: with SMTP id r15mr10729108otn.108.1617951533642; 
 Thu, 08 Apr 2021 23:58:53 -0700 (PDT)
MIME-Version: 1.0
References: <20201025134941.4805-1-ard.biesheuvel@arm.com>
 <20201025134941.4805-6-ard.biesheuvel@arm.com>
 <70b3f147-b6d6-013e-fc65-e7228486d911@gmx.de>
 <CAMj1kXFC6OvBD2tDeKWbSWugurvheZdr9vw_F-r6WRwnpLsG2w@mail.gmail.com>
 <371cd2a9-1302-8e8c-9c2e-3fffb1be6a1e@gmx.de>
In-Reply-To: <371cd2a9-1302-8e8c-9c2e-3fffb1be6a1e@gmx.de>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 9 Apr 2021 08:58:42 +0200
X-Gmail-Original-Message-ID: <CAMj1kXHb=0nGF_KPxuvLwZW1AK526jOE+rpmwX1G5BUtWcNTMg@mail.gmail.com>
Message-ID: <CAMj1kXHb=0nGF_KPxuvLwZW1AK526jOE+rpmwX1G5BUtWcNTMg@mail.gmail.com>
Subject: Re: [PATCH v2 5/8] linux/arm: account for COFF headers appearing at
 unexpected offsets
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>,
 linux-efi <linux-efi@vger.kernel.org>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Leif Lindholm <leif@nuviainc.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=198.145.29.99; envelope-from=ardb@kernel.org;
 helo=mail.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 09 Apr 2021 06:58:59 -0000

On Fri, 9 Apr 2021 at 08:40, Heinrich Schuchardt <xypron.glpk@gmx.de> wrote:
>
> On 4/9/21 8:12 AM, Ard Biesheuvel wrote:
> > On Thu, 8 Apr 2021 at 20:57, Heinrich Schuchardt <xypron.glpk@gmx.de> wrote:
> >>
> >> On 10/25/20 2:49 PM, Ard Biesheuvel wrote:
> >>> The way we load the Linux and PE/COFF image headers depends on a fixed
> >>> placement of the COFF header at offset 0x40 into the file. This is a
> >>> reasonable default, given that this is where Linux emits it today.
> >>> However, in order to comply with the PE/COFF spec, which permits this
> >>> header to appear anywhere in the file, let's ensure that we read the
> >>> header from where it actually appears in the file if it is not located
> >>> at offset 0x40.
> >>>
> >>> Signed-off-by: Ard Biesheuvel <ard.biesheuvel@arm.com>
> >>> ---
> >>>    grub-core/loader/arm64/linux.c | 15 +++++++++++++++
> >>>    1 file changed, 15 insertions(+)
> >>>
> >>> diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> >>> index 915b6ad7292d..28ff8584a3b5 100644
> >>> --- a/grub-core/loader/arm64/linux.c
> >>> +++ b/grub-core/loader/arm64/linux.c
> >>> @@ -66,6 +66,21 @@ grub_arch_efi_linux_load_image_header (grub_file_t file,
> >>>      grub_dprintf ("linux", "UEFI stub kernel:\n");
> >>>      grub_dprintf ("linux", "PE/COFF header @ %08x\n", lh->hdr_offset);
> >>>
> >>> +  /*
> >>> +   * The PE/COFF spec permits the COFF header to appear anywhere in the file, so
> >>> +   * we need to double check whether it was where we expected it, and if not, we
> >>> +   * must load it from the correct offset into the coff_image_header field of
> >>> +   * struct linux_arch_kernel_header.
> >>> +   */
> >>> +  if ((grub_uint8_t *) lh + lh->hdr_offset != (grub_uint8_t *) &lh->coff_image_header)
> >>> +    {
> >>> +      grub_file_seek (file, lh->hdr_offset);
> >>
> >> Isn't this overly complicated? Why don't we first read the whole file
> >> into memory and then analyze it instead of using multiple accesses which
> >> only slows down the process?
> >>
> >
> > Given that the condition will never hold in practice, as the offset is
> > always going to be 0x40, this change is not expected to affect
> > performance at all.
>
> The PE COFF specification let's you specify any value. The linux command
> can be used to launch arbitrary EFI binaries if they have the Linux
> magic 'ARM\x64' in the right place.
>
> What I never understood is why the linux command is checking this Linux
> magic field at all instead of running any EFI binary thrown at it.
>

I don't disagree with you on that. The question is whether it should
be in scope for this change to fix all of that.

