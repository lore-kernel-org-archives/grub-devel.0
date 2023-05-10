Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pwnoS-0003FZ-V7
	for mharc-grub-devel@gnu.org; Wed, 10 May 2023 13:41:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pwnoO-0003AR-Hu
 for grub-devel@gnu.org; Wed, 10 May 2023 13:41:14 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pwnoL-0002oT-PS
 for grub-devel@gnu.org; Wed, 10 May 2023 13:41:12 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id AA76D6321A
 for <grub-devel@gnu.org>; Wed, 10 May 2023 17:40:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C465C433D2
 for <grub-devel@gnu.org>; Wed, 10 May 2023 17:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1683740459;
 bh=lHlA0iCnorCSuFZoEvqyZxHFXaf3VkzBWbFuR8j1ND8=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=kqugFkF8fOmaFWHyZ5URNbYfrKidvVGJExsQ7lssQv3YCjRKagNWiQWdVAc+PZLUN
 Svhpy/JVu8qUeU/48fEX1JWcgpiZ4SoMRxe1NsYa6C+IAVgN0JhTZtf9Sciud83KH1
 v1ikkJMZVUP68fipqrjo5Dq0nkr3EF37AnaXoGi4CpS8NtMWpXjGL+5RyHC3mlqFmr
 c3WdtblGnAVSHR0NA7R2/Bsd92XbyBt/ubJNcm9OTuBBqUX30hHmizVg5AcFrpzP1+
 EaA+VGLQ9eVHSAN2i1z9Kb3ttbOHxnHLBcof96PErTP1gEsed7rQljEFpcdnSretfD
 w0JiU1TP8Pw/Q==
Received: by mail-lj1-f169.google.com with SMTP id
 38308e7fff4ca-2ac79d4858dso81697161fa.2
 for <grub-devel@gnu.org>; Wed, 10 May 2023 10:40:59 -0700 (PDT)
X-Gm-Message-State: AC+VfDwEqwh/dcL5NAvlr1fGR7pUYM4upGltqVRGFyOido/HKmdqHmhB
 1k3lHzULScuCG0FNk+4LMDM+sH3MuWQwjuufhL8=
X-Google-Smtp-Source: ACHHUZ5iwVZnYMdTAhaqrtaGZ1RmwVdZ0gKqU3r1W0qDQLDRz6WdCMsV9X6JwnpBVN9AImUXNqYZzAJRk9I5e3Ra4JY=
X-Received: by 2002:a2e:9c8c:0:b0:2a8:c42f:6913 with SMTP id
 x12-20020a2e9c8c000000b002a8c42f6913mr2139156lji.36.1683740456907; Wed, 10
 May 2023 10:40:56 -0700 (PDT)
MIME-Version: 1.0
References: <20230509165341.1609558-1-ardb@kernel.org>
 <20230509165341.1609558-6-ardb@kernel.org>
 <CAMj1kXG5eW2ND8RQSnsjqNkBts=CWXN0bYr6+WqqPcUJ-Y+=Og@mail.gmail.com>
 <20230510121744.zmpbq7fflyvjjusu@tomti.i.net-space.pl>
In-Reply-To: <20230510121744.zmpbq7fflyvjjusu@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 10 May 2023 19:40:45 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFGVYvhfQ176X6titijhvS6T-PPY4vhcPmJ_KYb0xCrRA@mail.gmail.com>
Message-ID: <CAMj1kXFGVYvhfQ176X6titijhvS6T-PPY4vhcPmJ_KYb0xCrRA@mail.gmail.com>
Subject: Re: [PATCH 5/5] efi: Use generic EFI loader for x86_64
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Wed, 10 May 2023 17:41:14 -0000

On Wed, 10 May 2023 at 15:15, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Wed, May 10, 2023 at 12:40:30PM +0200, Ard Biesheuvel wrote:
> > On Tue, 9 May 2023 at 18:53, Ard Biesheuvel <ardb@kernel.org> wrote:
> > >
> > > Switch the x86_64 build to the generic EFI loader, which exposes the
> > > initrd via the LoadFile2 protocol instead of the x86-specific setup
> > > header. This will launch the Linux kernel via its EFI stub, which
> > > performs its own initialization in the EFI boot services context before
> > > calling ExitBootServices() and performing the bare metal Linux boot.
> > >
> > > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> > > ---
> > >  grub-core/Makefile.core.def  |  6 +-----
> > >  grub-core/kern/efi/mm.c      |  2 +-
> > >  grub-core/loader/efi/linux.c | 12 ++++++++++++
> > >  include/grub/efi/efi.h       |  2 ++
> > >  4 files changed, 16 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > > index c17d022195b3fdca..f9e89a0cc4389dd0 100644
> > > --- a/grub-core/Makefile.core.def
> > > +++ b/grub-core/Makefile.core.def
> > > @@ -1822,7 +1822,6 @@ module = {
> > >
> > >  module = {
> > >    name = linux;
> > > -  x86 = loader/i386/linux.c;
> > >    i386_xen_pvh = loader/i386/linux.c;
> > >    xen = loader/i386/xen.c;
> > >    i386_pc = lib/i386/pc/vesa_modes_table.c;
> > > @@ -1832,11 +1831,8 @@ module = {
> > >    sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
> > >    ia64_efi = loader/ia64/efi/linux.c;
> > >    arm_coreboot = loader/arm/linux.c;
> > > -  arm_efi = loader/efi/linux.c;
> > > +  efi = loader/efi/linux.c;
> >
> > This change breaks the build for i386_efi. Any suggestions on how to
> > rephrase this?

Also, I think the command line piece is missing - I'll fix that up for v2.

>
> I will do more test builds in the following days and get back to you
> with results. And probably some fixes...
>
> Anyway, thank you for making this patch set.
>
> Daniel

