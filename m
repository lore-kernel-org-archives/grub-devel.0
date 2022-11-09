Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osjLW-00082A-VP
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 06:34:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osjLU-00081b-Pj
 for grub-devel@gnu.org; Wed, 09 Nov 2022 06:34:16 -0500
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1osjLS-0006rT-Dq
 for grub-devel@gnu.org; Wed, 09 Nov 2022 06:34:15 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id CC2FC61A0D
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 11:34:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFE21C43146
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 11:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1667993651;
 bh=6IYZPkjnxnlTg7nnwijnnIBT02T9pR/kZdtEcOwmoe0=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=Ryb9uHr7GI1y0jQkQ5HdTrTmJr/CIUyJluzAiDf2Pcc02JJw0AU1qXrSnYDqMlAbC
 TOZrGfNBk6fU2dcNh/mYGIG2z94YYIoFSd4jLHd4e6nryX7h/1ahkfhY/tZnIboZys
 IvocbMsydpPvxNSa/v9FgKxnNMTcLuUIYCF65gpP3SreRIoRzCXLTX5qeR6xRQ9czJ
 QTgAJgwF5oM2AD01zUDGkPHd88/n7Tz2gbRRQ7Ab4QsVLyn/TlkD/3S5toia3A+RDB
 ke2zBUrBkxQePEerRSxSEZzwkAzf0AQ/GM3TXWcCC363liB7j5Ok+XUwzjAUE4arf1
 KtfFYUohYSaRg==
Received: by mail-lf1-f48.google.com with SMTP id c1so23551313lfi.7
 for <grub-devel@gnu.org>; Wed, 09 Nov 2022 03:34:11 -0800 (PST)
X-Gm-Message-State: ACrzQf2BQqN4a7KWfG+3jUj/jC6DDHkCFo8MPl3/gXxVWGTiE01pFXMd
 16A/CswY2IuKpTe5oc47JPNYYEaggdll1q1XYlk=
X-Google-Smtp-Source: AMsMyM7XUqhaJVMkvZDaA5gB559LuhNU13jpSLQ2/criO7XYebMfhkasq5sdseH7DDY4X4grGwh7idyXH3OMiL9Bg4A=
X-Received: by 2002:ac2:4c47:0:b0:4a2:c07b:4b62 with SMTP id
 o7-20020ac24c47000000b004a2c07b4b62mr19628801lfk.426.1667993649657; Wed, 09
 Nov 2022 03:34:09 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
In-Reply-To: <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 9 Nov 2022 12:33:58 +0100
X-Gmail-Original-Message-ID: <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
Message-ID: <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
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
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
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
X-List-Received-Date: Wed, 09 Nov 2022 11:34:17 -0000

On Wed, 9 Nov 2022 at 12:21, Leif Lindholm <quic_llindhol@quicinc.com> wrote:
>
> On Tue, Nov 08, 2022 at 17:36:51 +0100, Ard Biesheuvel wrote:
> > > I can agree that hdr_offset makes more sense but
> > > Documentation/riscv/boot-image-header.rst names this member as res3.
> > > So, I would rename hdr_offset to res3 too. Or fix
> > > Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> > > preferred, explain in the commit message why you do not rename this
> > > member and add to the comment that this member is named res3 in the
> > > documentation.
> >
> > Can we get rid of these header definitions entirely?
> >
> > The only GRUB code that seems to care about the fields that are not
> > defined in the PE/COFF spec is grub_cmd_file(), which currently parses
> > the magic field, but given that we only support EFI boot anyway, that
> > code should just parse the PE machine type instead.
>
> Right, so your patch from August dropped that check in the loader
> itself. I missed that one.
>
> The drawback to that is that not all EFI executables are destined for
> the Linux loader. So while trying to boot them using the linux loader
> is definitely user error, that change removed a potentially useful
> user-visible error message.
>

The new EFI zboot images don't have the arch specific magic numbers
either, and those are Linux images too.

So pretending that Linux EFI PE/COFF images are always hybrid images
that could also boot in bare metal mode is no longer appropriate in
any case, and we should really just deal with the fact that the linux
loader and the chainloader are mostly the same thing on EFI-only
architectures.

