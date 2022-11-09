Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osjuw-0003MK-TI
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 07:10:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osjup-0003GC-0K
 for grub-devel@gnu.org; Wed, 09 Nov 2022 07:10:48 -0500
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osjun-0001Ia-3w
 for grub-devel@gnu.org; Wed, 09 Nov 2022 07:10:46 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 98D006189B
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 12:10:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F62C433D7
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 12:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1667995843;
 bh=+yCwD0nuqaimI0DPk1H2FZGdUIhMv1N/B2vZpguWXLE=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=ofnvZ8p7GhM9f06MKuXw4kQ8xzgroU7kOk7Llhj9wvBJlQCYPzxfE6Yphe4ZqKXeQ
 r020QLJconexCJSIr2ZnRdbW/4kJV4ehgMS9m0dCGmhpDk5G2cEb9BsdfVVckVOSvw
 Xc6uGh+Uww/NIh1QmrzrRwgwKRW/YXlYFiMm0XeL5T2Zdu5N8796i8vQeeNIcB2Ve1
 4wSKqfC5VRBxxL7kdlqTx0MmInfsuVPPwYQ1KfQnc4c9J4Wy3WfV8hOOq/JXaxFI8O
 N7H6p9Me/jKdVxnexvIFRIKN7ArLNAr4j+Uk6nLcBzNZb2gLH+VIVzWvDDPGHaNn+x
 XdakBoHyBqymA==
Received: by mail-lj1-f173.google.com with SMTP id d3so25460642ljl.1
 for <grub-devel@gnu.org>; Wed, 09 Nov 2022 04:10:42 -0800 (PST)
X-Gm-Message-State: ACrzQf0Cu+eeehH8Um8Rpw0yyaHewDnS+LWFI8ZU7bpw1UoQLK0PHT1i
 fuRDzAJ73OvaMz0tWgRr+zzWwGYyLMpsjOkTM6Q=
X-Google-Smtp-Source: AMsMyM6FliwaK1RewS7+cgfirs8/YlX889IZmeHExQY/kroQTBRscEjSsMuue75XrPWZe/4j2ZHfLZAq5vF7tn71UvE=
X-Received: by 2002:a2e:3a1a:0:b0:277:7eef:1d97 with SMTP id
 h26-20020a2e3a1a000000b002777eef1d97mr6952951lja.516.1667995841013; Wed, 09
 Nov 2022 04:10:41 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
 <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
 <Y2uWkYdGelqBQYw9@qc-i7.hemma.eciton.net>
In-Reply-To: <Y2uWkYdGelqBQYw9@qc-i7.hemma.eciton.net>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 9 Nov 2022 13:10:29 +0100
X-Gmail-Original-Message-ID: <CAMj1kXH2EWjNiV1G09zBwvCZL9txcfh=QeRqMDVVw_f5zpj3xA@mail.gmail.com>
Message-ID: <CAMj1kXH2EWjNiV1G09zBwvCZL9txcfh=QeRqMDVVw_f5zpj3xA@mail.gmail.com>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
To: Leif Lindholm <quic_llindhol@quicinc.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atishp@rivosinc.com>,
 grub-devel@gnu.org, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Fu Wei <tekkamanninja@gmail.com>, 
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, 
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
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
X-List-Received-Date: Wed, 09 Nov 2022 12:10:49 -0000

On Wed, 9 Nov 2022 at 13:01, Leif Lindholm <quic_llindhol@quicinc.com> wrote:
>
> On Wed, Nov 09, 2022 at 12:33:58 +0100, Ard Biesheuvel wrote:
> > > > Can we get rid of these header definitions entirely?
> > > >
> > > > The only GRUB code that seems to care about the fields that are not
> > > > defined in the PE/COFF spec is grub_cmd_file(), which currently parses
> > > > the magic field, but given that we only support EFI boot anyway, that
> > > > code should just parse the PE machine type instead.
> > >
> > > Right, so your patch from August dropped that check in the loader
> > > itself. I missed that one.
> > >
> > > The drawback to that is that not all EFI executables are destined for
> > > the Linux loader. So while trying to boot them using the linux loader
> > > is definitely user error, that change removed a potentially useful
> > > user-visible error message.
> >
> > The new EFI zboot images don't have the arch specific magic numbers
> > either, and those are Linux images too.
> >
> > So pretending that Linux EFI PE/COFF images are always hybrid images
> > that could also boot in bare metal mode is no longer appropriate in
> > any case,
>
> Is that true for arm32 as well?
>

Is what true?

> Certainly for arm64, *a* change was needed.
>

RISC-V, arm64 and LoongArch now all use the same compressed format,
which can decompress itself when executed as a EFI binary, or be
decompressed by a non-EFI loader using the metadata in the header.

So it might make sense for GRUB to be able to identify this image type
specifically as well, but only if that information is useful in some
way.

> > and we should really just deal with the fact that the linux
> > loader and the chainloader are mostly the same thing on EFI-only
> > architectures.
>
> Architectures that only support *linux* booting via EFI.
> Which arm32 isn't.
>

I am not following you here.

> *Dealing* with that would mean merging the linux- and chain-
> loaders. Not dropping sanity checks and keeping both.
>

The sanity check had to be dropped because not all EFI Linux images
carry the magic number.

Whether or not the chainloader and the linux loader are the same thing
is a different matter.

> The change may have been the appropriate compromise, but it wasn't
> treated as one.
>

It is not a compromise. GRUB should not reason about whether or not a
Linux EFI image is also bootable via the bare metal boot protocol
which it does not implement.

