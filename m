Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mQzEl-0003SJ-Jz
	for mharc-grub-devel@gnu.org; Thu, 16 Sep 2021 17:48:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56246)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mQzEk-0003SB-9K
 for grub-devel@gnu.org; Thu, 16 Sep 2021 17:48:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43150)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mQzEi-00016W-GQ
 for grub-devel@gnu.org; Thu, 16 Sep 2021 17:48:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60604 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097774AbhIPVsA (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Sep 2021 23:48:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Sep 2021 23:47:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix build error in binutils 2.36
Message-ID: <20210916214757.qm7iu6ozrb5bk45g@tomti.i.net-space.pl>
References: <20210802094115.19377-1-mchang@suse.com>
 <20210805130721.ajskggdw6ma6emzj@tomti.i.net-space.pl>
 <20210809043759.GA13488@mercury>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210809043759.GA13488@mercury>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 16 Sep 2021 21:48:06 -0000

On Mon, Aug 09, 2021 at 12:37:59PM +0800, Michael Chang via Grub-devel wrote:
> On Thu, Aug 05, 2021 at 03:07:21PM +0200, Daniel Kiper wrote:
> > On Mon, Aug 02, 2021 at 05:41:15PM +0800, Michael Chang via Grub-devel wrote:
> > > The xen build fails on binutils 2.36 with the following error.
> > >
> > > /usr/lib64/gcc/x86_64-suse-linux/10/../../../../x86_64-suse-linux/bin/ld:
> > > section .note.gnu.property VMA [0000000000400158,0000000000400187]
> > > overlaps section .bss VMA [000000000000f000,000000000041e1af]
> >
> > Could you send us full command which is failing?
>
> It is reproducible on xen platfrom with all defaults.
>
>  git clone https://git.savannah.gnu.org/git/grub.git
>  cd grub
>  ./bootstrap
>  mkdir build-xen
>  cd build-xen
>  ../configure --with-platform=xen
>  make
>
> > Anyway, I would consider writing our own linker script which is dropping
> > .note.gnu.property if we do not need it.
>
> Dropping it from the assembler output is a cleaner cleanup than linker
> script IMHO. We also faced similar issue in the past to stripping off
> this section from soruces of objcopy to produce correct binary.
>
>  6643507ce build: Fix GRUB i386-pc build with Ubuntu gcc
>
> To avoid falling into such trap again when manipulating on object files
> we'd better use assmbler option as the fix once and for all.

May I ask you to expand commit message with the information above?

> > > The most significant factor is that new assembler (gnu as) generates the
> >
> > Could you give us gas version which does that?
>
>  # as --version
>  GNU assembler (GNU Binutils; openSUSE Tumbleweed) 2.36.1.20210326-4
>  Copyright (C) 2021 Free Software Foundation, Inc.
>  This program is free software; you may redistribute it under the terms of
>  the GNU General Public License version 3 or later.
>  This program has absolutely no warranty.
>  This assembler was configured for a target of `x86_64-suse-linux'.
>
> > > .note.gnu.property section as default. This note section overlaps with
> > > .bss because it doesn't reposition with -Wl,-Ttext,0 with which the base
> > > address of .text section is set, rather the address of
> > > .note.gnu.property is calculated for some reason from 0x400000 where the
> > > elf executable defaults to start.
> >
> > Is not it linker bug?
>
> The binutils upstream apparently doesn't seem to consider this as a bug ...
>
> https://sourceware.org/bugzilla/show_bug.cgi?id=27377

Please add this information and the link to the bug to the commit message too.
Additionally, I think it is worth mentioning Gentoo Linux bug [1] in it.

I treat this patch more as a workaround than real fix. However, after digging
deeper into this issue I think we do not have better choice here... :-(

Daniel

[1] https://bugs.gentoo.org/787221

