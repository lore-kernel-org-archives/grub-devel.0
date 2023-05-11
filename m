Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxETj-0005xX-IK
	for mharc-grub-devel@gnu.org; Thu, 11 May 2023 18:09:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pxETi-0005xJ-21
 for grub-devel@gnu.org; Thu, 11 May 2023 18:09:38 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pxETg-0000tq-0c
 for grub-devel@gnu.org; Thu, 11 May 2023 18:09:37 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 1891664F5C
 for <grub-devel@gnu.org>; Thu, 11 May 2023 22:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A875C433EF
 for <grub-devel@gnu.org>; Thu, 11 May 2023 22:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1683842967;
 bh=exy/6cZfHeYTivVIf/MljooxeBrgNDGgOrxjSpdnONg=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=CaSuGH67z90DueaA+YJGv57cvUuMIYVUyuUNfR5l/1gYXb0FBNuVtZ1yP1BGohrH9
 l6haJ20mP3SMO456pa3eFUowxLNAylqRQEN1KQPJ2Sco/YO0wfIZBiooPCktWdFKcE
 9DRrZ+ZmQ+kkbb5uzkBKVtRV2mZZQlQ7r1TTr6k+5jN9FJYB3Lv3cudp7zg8sFS95C
 r/nwW38INxO+EuqPTsPWUtHNeuDG+Z2zqRs6j2WMX6EDLaiywKbf18Soz1DM6dMQON
 9QJr5MkxDYK9RfboNGn6f8Mqv9121yGlLIw8Lc36DmqYLjkAJiwGh7e8DwVFxJvtG7
 9yyN/3TNyu4eg==
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-4ec8133c59eso10487187e87.0
 for <grub-devel@gnu.org>; Thu, 11 May 2023 15:09:27 -0700 (PDT)
X-Gm-Message-State: AC+VfDzGOpGlQq6ADToLp59Ufozvc6HoIb+QDKC74MTowihViXgLHHol
 Suo/2lU7Scph9/ScfR86PxbVnMwzss2trpR7SjQ=
X-Google-Smtp-Source: ACHHUZ59KBWcPcQiVZttWc/ZnNL6h7JvGEN5u2S1JYC0CXdLn+ofp0EUF00VZ35uCPdit/dJ3MEGKjyUcrnuMfKT4aw=
X-Received: by 2002:ac2:4573:0:b0:4ec:8615:303e with SMTP id
 k19-20020ac24573000000b004ec8615303emr3104973lfm.33.1683842965491; Thu, 11
 May 2023 15:09:25 -0700 (PDT)
MIME-Version: 1.0
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
 <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
 <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
 <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
 <d76516a8f3e4191037f67dff04cb1e26@matoro.tk>
In-Reply-To: <d76516a8f3e4191037f67dff04cb1e26@matoro.tk>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 12 May 2023 00:09:14 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFsy0afqfgmnnvEV7AdSQd+K39ZxUeU3s73BqEeqg5d1g@mail.gmail.com>
Message-ID: <CAMj1kXFsy0afqfgmnnvEV7AdSQd+K39ZxUeU3s73BqEeqg5d1g@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] ia64: Remove support
To: matoro <matoro_mailinglist_grub-devel@matoro.tk>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 dkiper@net-space.pl, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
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
X-List-Received-Date: Thu, 11 May 2023 22:09:38 -0000

On Thu, 11 May 2023 at 20:59, matoro
<matoro_mailinglist_grub-devel@matoro.tk> wrote:
>
> On 2023-05-11 10:29, Ard Biesheuvel wrote:
> > On Thu, 11 May 2023 at 15:34, John Paul Adrian Glaubitz
> > <glaubitz@physik.fu-berlin.de> wrote:
> >>
> >> On Thu, 2023-05-11 at 14:17 +0200, Ard Biesheuvel wrote:
> >> > On Thu, 11 May 2023 at 14:14, John Paul Adrian Glaubitz
> >> > <glaubitz@physik.fu-berlin.de> wrote:
> >> > >
> >> > > On Thu, 2023-05-11 at 14:06 +0200, Ard Biesheuvel wrote:
> >> > > > Itanium IA-64 support is obsolete, and implements its own flavor of EFI
> >> > > > boot that deviates from other architectures. Given that IA64 is unused
> >> > > > and unmaintained, it makes no sense to pretend that the EFI changes we
> >> > > > are making are tested or supported on IA64, so let's just get rid of it.
> >> > >
> >> > > But I just recently tested GRUB from git on IA64 and it worked without
> >> > > any problems. We're using GRUB to boot Debian on IA64.
> >> > >
> >> >
> >> > IA-64 is a dead platform, and a waste of electricity.
> >>
> >> I was just making a statement regarding the testability of the code.
> >> That's all.
> >>
> >
> > Fair enough. That is good to know actually - that way, we have a known
> > working state right before we remove it.
> >
> >> > Feel free to keep using it, but please stop demanding that our people
> >> > keep wasting their time on it. If you want to support it in Debian,
> >> > you can carry it as a downstream patch and shoulder the maintenance
> >> > burden.
> >>
> >> Who is "our people"? Do you think that you are part of the community
> >> and
> >> I am not? I don't think this kind of hostility is justified. Neither
> >> you
> >> nor I own this project.
> >>
> >
> > Apologies - I had meant to type 'other people' not 'our people'. I
> > rarely contribute to GRUB myself, so I wouldn't consider myself more a
> > part of this community than anyone else.
> >
> > But my point remains: I have inferred from your response (and your
> > involvement in similar discussions around the Linux kernel) that you
> > would prefer Itanium support to be retained, right?
> >
> > So could you explain who you think should carry the maintenance
> > burden? IA64 will be the only EFI architecture in GRUB that does not
> > boot via an EFI stub in Linux, and this deviation means that retaining
> > support for it is going to take actual developer and maintainer
> > bandwidth. GRUB gets very little of that as it is, which means that
> > keeping IA64 support alive comes at the cost of worse support for
> > other architectures and platforms. (The series that this patch is part
> > of breaks the ia64 build, and i i struggle to see why i should care
> > about that)
> >
> > Very few of those people have access to such systems to begin with
> > (probably none), and the companies that manufactured them stopped
> > supporting them in the open source years ago, so testing these changes
> > is not straight-forward, making it unreasonable to demand this from
> > contributors. Also, it is unclear to me why the needs of the few
> > people that do still run such a system are not served by a build based
> > on today's GRUB tree, and why ia64 support needs to be retained going
> > forward.
> >
> > I'll leave it to the maintainers whether to merge this patch or not,
> > but if this needs to keep working on ia64 as well, someone else will
> > have to step up.
>
> Hi, I also have a functioning GRUB install on ia64 EFI.  My machine is
> fully open and available for debugging work, including on kernel and
> bootloader (hard resets can be done via management console).
>
> If there is any way this support can be saved or at least delayed by
> providing real hardware to work on, please reach out.  The environment
> is completely remote and available for anybody who would like to give it
> a try.

Thanks, this could be helpful if we manage to find people that have
the bandwidth to keep working on this. Would you be willing to spend
time and development effort yourself on building and installing GRUB
from the upstream repository on this machine (which is a bit more
complicated than running kernels or user space programs)? Which distro
and version are you using btw?

And just out of curiosity, why does this matter to you? Given that the
ia64 firmware, the hardware and the linux boot protocol have not
changed in a decade, wouldn't it make much more sense to stick with a
stable, current version of GRUB, assuming that these are machines that
need to be kept in working order? What kind of workloads are you
running on these machines?

For ia64, there are no upsides to running newer GRUB code with changes
applied to the EFI layer, as these involve protocols and other
functionality that the ia64 firmware simply does not implement. In the
best case, it works exactly the same as it does today. In the worst
case, it bricks your box and someone has to go down and reinstall the
bootloader (or more) using some kind of rescue image. Future EFI work
will be focused on tightening memory permissions and implementing
other robustness and hardening improvements, and these changes might
tickle bugs in older firmware in ways we cannot anticipate at this
point.

So what exactly would we be trying to achieve by keeping ia64
supported in upstream GRUB? Is it really important enough to justify
asking contributors to spend time and effort on it rather than on
something else?

