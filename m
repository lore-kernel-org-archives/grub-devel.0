Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1px1T9-00010u-0Q
	for mharc-grub-devel@gnu.org; Thu, 11 May 2023 04:16:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1px1T6-0000gb-K4
 for grub-devel@gnu.org; Thu, 11 May 2023 04:16:08 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1px1T4-0003PY-Ob
 for grub-devel@gnu.org; Thu, 11 May 2023 04:16:08 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id DF1816190D
 for <grub-devel@gnu.org>; Thu, 11 May 2023 08:16:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D58C433D2
 for <grub-devel@gnu.org>; Thu, 11 May 2023 08:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1683792964;
 bh=iVETJKoyyTO1JQGGZ67lHnLqio9Bq5shYdyYDdmlpso=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=LZ34oOLePQhgKwbza4Fl+mxrrd6qLhFN1kiKNdlCgLlpFmIZYoYjcQ1/oGeIfQUdI
 A21HoN8qqlm9C/B6TMv5GAMS3HoW9ndNtVYuUeTGh6m0hH4sKknPDOSxTzV0EaeCQd
 teVptpePMAIgbslSzrvKri6s7YrJ1RXsspdbIE2JZC3YSKZlDZf9FSCEmOCtZ1EVT2
 DBsqiP7oOjmoclZlNPE1vbu2wGpdVJvbNQ0kjKhnfu3rvY+lFjkHUC1nCpPNbPOWor
 PBBy2EOFnbIAaEwn2qhhokb/jsnnomMIxhv2iF2dHnJJhThryzOe2J/YbI2dSAQMut
 3D7dktYp5s6xw==
Received: by mail-lf1-f51.google.com with SMTP id
 2adb3069b0e04-4f24d4900bbso5712575e87.3
 for <grub-devel@gnu.org>; Thu, 11 May 2023 01:16:04 -0700 (PDT)
X-Gm-Message-State: AC+VfDzdjNDIkWp2wycIaEcJ3LMr48HjrECwJiWcSffrv8s88bMXA3tc
 xNQYFkok4KnMpJrHqIhjTGCl3kM3EG7B88hQ1lQ=
X-Google-Smtp-Source: ACHHUZ4/NAi4vRTULLDVFbAsjYvupWY7be0X63CcNR6xXz/r27K2Uz19suydHBIyq5n/WNS5NSYoX26YlVUMOybHpL4=
X-Received: by 2002:a05:6512:924:b0:4f0:1149:c875 with SMTP id
 f4-20020a056512092400b004f01149c875mr2469200lft.31.1683792962210; Thu, 11 May
 2023 01:16:02 -0700 (PDT)
MIME-Version: 1.0
References: <20230509165341.1609558-1-ardb@kernel.org>
 <20230509165341.1609558-6-ardb@kernel.org>
 <CAMj1kXG5eW2ND8RQSnsjqNkBts=CWXN0bYr6+WqqPcUJ-Y+=Og@mail.gmail.com>
 <20230510121744.zmpbq7fflyvjjusu@tomti.i.net-space.pl>
 <CAMj1kXFGVYvhfQ176X6titijhvS6T-PPY4vhcPmJ_KYb0xCrRA@mail.gmail.com>
In-Reply-To: <CAMj1kXFGVYvhfQ176X6titijhvS6T-PPY4vhcPmJ_KYb0xCrRA@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 11 May 2023 10:15:51 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFKTa4KsxjF4FwewquhFptO-oqdEK-pNQ6bpyFcA91yNw@mail.gmail.com>
Message-ID: <CAMj1kXFKTa4KsxjF4FwewquhFptO-oqdEK-pNQ6bpyFcA91yNw@mail.gmail.com>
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
X-List-Received-Date: Thu, 11 May 2023 08:16:08 -0000

On Wed, 10 May 2023 at 19:40, Ard Biesheuvel <ardb@kernel.org> wrote:
>
> On Wed, 10 May 2023 at 15:15, Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > On Wed, May 10, 2023 at 12:40:30PM +0200, Ard Biesheuvel wrote:
> > > On Tue, 9 May 2023 at 18:53, Ard Biesheuvel <ardb@kernel.org> wrote:
> > > >
> > > > Switch the x86_64 build to the generic EFI loader, which exposes the
> > > > initrd via the LoadFile2 protocol instead of the x86-specific setup
> > > > header. This will launch the Linux kernel via its EFI stub, which
> > > > performs its own initialization in the EFI boot services context before
> > > > calling ExitBootServices() and performing the bare metal Linux boot.
> > > >
> > > > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> > > > ---
> > > >  grub-core/Makefile.core.def  |  6 +-----
> > > >  grub-core/kern/efi/mm.c      |  2 +-
> > > >  grub-core/loader/efi/linux.c | 12 ++++++++++++
> > > >  include/grub/efi/efi.h       |  2 ++
> > > >  4 files changed, 16 insertions(+), 6 deletions(-)
> > > >
> > > > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > > > index c17d022195b3fdca..f9e89a0cc4389dd0 100644
> > > > --- a/grub-core/Makefile.core.def
> > > > +++ b/grub-core/Makefile.core.def
> > > > @@ -1822,7 +1822,6 @@ module = {
> > > >
> > > >  module = {
> > > >    name = linux;
> > > > -  x86 = loader/i386/linux.c;
> > > >    i386_xen_pvh = loader/i386/linux.c;
> > > >    xen = loader/i386/xen.c;
> > > >    i386_pc = lib/i386/pc/vesa_modes_table.c;
> > > > @@ -1832,11 +1831,8 @@ module = {
> > > >    sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
> > > >    ia64_efi = loader/ia64/efi/linux.c;
> > > >    arm_coreboot = loader/arm/linux.c;
> > > > -  arm_efi = loader/efi/linux.c;
> > > > +  efi = loader/efi/linux.c;
> > >
> > > This change breaks the build for i386_efi. Any suggestions on how to
> > > rephrase this?
>
> Also, I think the command line piece is missing - I'll fix that up for v2.
>

Never mind - I was looking at distro GRUB, which looks quite different :-)

I'll replace this hunk with

--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1809,7 +1809,7 @@ module = {

 module = {
   name = linux;
-  x86 = loader/i386/linux.c;
+  i386 = loader/i386/linux.c;
   i386_xen_pvh = loader/i386/linux.c;
   xen = loader/i386/xen.c;
   i386_pc = lib/i386/pc/vesa_modes_table.c;
@@ -1823,6 +1823,7 @@ module = {
   arm64 = loader/efi/linux.c;
   riscv32 = loader/efi/linux.c;
   riscv64 = loader/efi/linux.c;
+  x86_64_efi = loader/efi/linux.c;
   emu = loader/emu/linux.c;
   common = loader/linux.c;
   common = lib/cmdline.c;

and we can always consolidate it later if we figure out how

