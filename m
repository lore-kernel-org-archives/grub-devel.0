Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mQ9CG-0000jR-Sq
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2021 10:14:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59970)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1mQ9CE-0000j6-Ss
 for grub-devel@gnu.org; Tue, 14 Sep 2021 10:14:02 -0400
Received: from woodpecker.gentoo.org
 ([2001:470:ea4a:1:5054:ff:fec7:86e4]:37973 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1mQ9CB-0006P9-2h
 for grub-devel@gnu.org; Tue, 14 Sep 2021 10:14:01 -0400
Received: by mail-yb1-f177.google.com with SMTP id v10so28495720ybq.7
 for <grub-devel@gnu.org>; Tue, 14 Sep 2021 07:13:49 -0700 (PDT)
X-Gm-Message-State: AOAM530+x5woskcYwsDAeNTM6nK3/71WVXMeORHZ/6/NwFxMBvCuLx93
 Ktik2896RzAakZSM2ZSUb6ICo5UUPllCgt6JVO8=
X-Google-Smtp-Source: ABdhPJy2io75j61UghYL7IcQ0P+piZAOc0dEsWE5W4qB9CdZEtA58JX5BL6m/FaDUIIjHbze0vTCseAd5c6PE7K106Q=
X-Received: by 2002:a25:afd3:: with SMTP id d19mr22490204ybj.78.1631628827303; 
 Tue, 14 Sep 2021 07:13:47 -0700 (PDT)
MIME-Version: 1.0
References: <20210802094115.19377-1-mchang@suse.com>
 <20210805130721.ajskggdw6ma6emzj@tomti.i.net-space.pl>
 <20210809043759.GA13488@mercury>
In-Reply-To: <20210809043759.GA13488@mercury>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 14 Sep 2021 10:13:36 -0400
X-Gmail-Original-Message-ID: <CAJ0EP40U+0VJ39Er9PHBOB4mL9Yq_SgSEjLq+ASy9UjafzMSeA@mail.gmail.com>
Message-ID: <CAJ0EP40U+0VJ39Er9PHBOB4mL9Yq_SgSEjLq+ASy9UjafzMSeA@mail.gmail.com>
Subject: Re: [PATCH] Fix build error in binutils 2.36
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 14 Sep 2021 14:14:03 -0000

On Mon, Aug 9, 2021 at 12:37 AM Michael Chang via Grub-devel
<grub-devel@gnu.org> wrote:
>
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
>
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
>
> Thanks,
> Michael

Just wondering if there has been any progress on this issue.

A few people have commented on the related bug [1] for Gentoo Linux
and a couple have confirmed that this patch fixes the build failure.
However, I haven't found anyone able to test if the resulting code
actually works at run time.

[1] https://bugs.gentoo.org/787221

