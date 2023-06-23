Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qChxm-0006vT-6M
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 10:40:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qChxk-0006uy-RX
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:40:36 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qChxi-0008Jx-Kb
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:40:36 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 85FA13F732
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 14:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1687531232;
 bh=/n/YjSaeki80k7OFAfckf3B0Rgm86YwH9+6yyZHCIeI=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=uqB2MNrBT/9memybO9SxwBakBpAL/jUL0rk4zePNF3kF67KTv5Gh7yF/BROqoNC7+
 YHzNtA+6IFz1N+jpQEnWbXsOcPYSL8NUr+wFB2TGfEdvYzs2uRRARMY4tWi20GavWu
 dHrqb6bPcIx5vV6zDxx63LmmZewMdktVZLw2KFkeoxFfLhjRb4TsFxAHTgCwWI0kkm
 GB+HqFN2vDmNwjed5EhOhvgSgzU5J1xBZN6qZhKV4+pEGFBvi8LBHXlmv6kB3LO1Bh
 cMV1RmvmpLIgAeaVQPxSu4TdghqXyS8WgNYcO/EKgcgVAQxd6mashXfYFOOE5j/U60
 HiugsTQF6A+0Q==
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-3129750e403so381172f8f.3
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 07:40:32 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687531231; x=1690123231;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/n/YjSaeki80k7OFAfckf3B0Rgm86YwH9+6yyZHCIeI=;
 b=DM1dCSMx1mSWx0docwRHqIvIkY6gK1KCdLRbbO/nTlbEZffBSSD5dupPheKUwaKB4U
 LVRo3TiKTlllAr1+fSu2/w3uKWx0LSMMNakL9b+zxiIzngfWW/jp673z0zc3r1zUq8wL
 82EgWCR6lCAtITbQreMj8W7ok05ga/5a87T6HoKSlk0b2FUE7L3LLUPo6QaVovyo0SGL
 u2FMfW5BLXYXEG8I9XO5g3/OtJxwEAGwlLu/MEyQe86wQxqT4VO2yCqFrWI8ri8JHLME
 0rb8ZVGPeyCKMwBj7r2JZJdy0FATJCY+g/w82NGZhQtx+0+77iUsAGVblyIuv2UYsN4V
 8fUg==
X-Gm-Message-State: AC+VfDxz+MUU0xMMCbjcm+HFadShu8lOpXEKkgSg6eTsUarUQr6NcFVD
 BIxwSLrBO5HCrvCyVYXPDFfyBKWsYEC6Tg785ITAVNLH6PccBi3r1bVZCUzX5WdXL0UllaS9OSv
 iCMhEjqqqQO6zoxNHsXg+QI3WX/eRQUjIVorIrfW1WuKMDB/w2mUs
X-Received: by 2002:a5d:4525:0:b0:306:30e8:eb34 with SMTP id
 j5-20020a5d4525000000b0030630e8eb34mr17236540wra.48.1687531231288; 
 Fri, 23 Jun 2023 07:40:31 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ552oSmU/yle3PtTvDbgxFZ0pwRZrYra2zny5BXjjKRZydLd7MRzQ+bXXTxy4jWlw/tSUNiF7/cCwY5CIR+9dM=
X-Received: by 2002:a5d:4525:0:b0:306:30e8:eb34 with SMTP id
 j5-20020a5d4525000000b0030630e8eb34mr17236525wra.48.1687531230917; Fri, 23
 Jun 2023 07:40:30 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
 <CAMj1kXGy70WSX3ZMbNAq2gsKGmPEOESOVYONQ=EyU1nwoQNK2w@mail.gmail.com>
 <CAHfPjO8VARZrHfsizmWk_jJnRE8hZENhaxSxL26P4Y=T=rgzjA@mail.gmail.com>
 <CAMj1kXGRP=RvkjPZFbS69sT2Ety=_DYjUuDXt-9JNdkJd_xWgw@mail.gmail.com>
In-Reply-To: <CAMj1kXGRP=RvkjPZFbS69sT2Ety=_DYjUuDXt-9JNdkJd_xWgw@mail.gmail.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Fri, 23 Jun 2023 15:39:54 +0100
Message-ID: <CADWks+ZyPkZFAnsx2eVh43p27ZVkKA2BMJFvd2kV_siqKn_mpQ@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 23 Jun 2023 14:40:37 -0000

On Fri, 23 Jun 2023 at 15:12, Ard Biesheuvel <ardb@kernel.org> wrote:
>
> On Fri, 23 Jun 2023 at 15:46, Tobias Powalowski
> <tobias.powalowski@googlemail.com> wrote:
> >
> >
> >
> > Am Fr., 23. Juni 2023 um 15:41 Uhr schrieb Ard Biesheuvel <ardb@kernel.org>:
> >>
> >> On Thu, 22 Jun 2023 at 11:41, Tobias Powalowski
> >> <tobias.powalowski@googlemail.com> wrote:
> >> >
> >> > Hi tackled it down to this commit:
> >> > https://git.savannah.gnu.org/cgit/grub.git/commit/?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
> >> > starting with this commit shim verification fails for kernel hash with bad shim verification and makes Secure Boot impossible.
> >>
> >> Could you elaborate on your setup? How are you signing and
> >> authenticating the kernel image?
> >>
> >> GRUB calls LoadImage/StartImage, and these calls will be intercepted
> >> by shim to implement its own authentication. The expectation here is
> >> that the kernel's PE image is signed with a MOK key.
> >
> > Hi,
> > here is  how it worked before:
> > Add the kernel and grub hashes through MOK manager. After adding those grub was able to boot the hashed kernel.
> > On the installation medium I cannot expect someone already has a MOK certificate, though hashes needs to be used in first place.
>
> Apparently, SHIM hooks LoadImage and StartImage, but does not actually
> perform any verification against the MOK db in this case.

To be fair it should fail, as kernels typically do not have an SBAT section.

>
> This probably implies that upstream GRUB in its current state (without
> the EFI stub boot patches that the distros are carrying) should
> fallback to 'legacy' x86 EFI boot when secure boot is enabled and the
> shim lock verifier is active.

Which likely will become unusable going forward on x86 as well, when
users and kernels rely on functionality only available via
loadimage/startimage.

-- 
okurrr,

Dimitri

