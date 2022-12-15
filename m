Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5s8l-0005hQ-I3
	for mharc-grub-devel@gnu.org; Thu, 15 Dec 2022 12:35:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1p5s8j-0005gy-EQ
 for grub-devel@gnu.org; Thu, 15 Dec 2022 12:35:25 -0500
Received: from ams.source.kernel.org ([2604:1380:4601:e00::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1p5s8h-0007cH-EE
 for grub-devel@gnu.org; Thu, 15 Dec 2022 12:35:25 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 56DDCB81C22
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 17:35:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02504C433D2
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 17:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1671125716;
 bh=J2/3ZW4tEeq+N3MTqdFIMU5G8/aIHxRWCtzNqb8ya9c=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=tewyN1kOAxlyBzU8X5+KhCExBRqafrYmCXsegA8vWEV3HqRYNGgbYQiBnb03cWRpO
 wmqIcfBkRXvFrxIz+xbpsiteAgg9GHJrJbQfTuFEaI7oo/14Ggyfaczc/KYkuTrKPd
 qBkDriHSALFKA0iIVa+0lYlv0hWRZ6NI7l5UhmdLzqFbzjStuph27TscAlxyrA989p
 iZLqqaMfBTzp+QTVxYFQlRwRovz//Vk43PIqxmrsY28whirRoIX4UJgMxVKXr94bVF
 vsocIkAQj9wfgrYwC25CXQE0+iE5NlyaEZgWpxxJM5BAPgytxWT9BCy/LVpcTYVg+y
 339WzPNZ1BCcA==
Received: by mail-lf1-f52.google.com with SMTP id g7so16795291lfv.5
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 09:35:15 -0800 (PST)
X-Gm-Message-State: AFqh2kpmDVmCgajADt9ZSvjmqZEtZqdts6YZVdUydfWAZ3FwYzyVQU9w
 xQWvKH6vYFU0nPSoRWtBv77fyNby48kpcZuv5F0=
X-Google-Smtp-Source: AMrXdXtMhKHh3z/52fvWxaXPsJ23XzoeIHRmBlcomht7niNkOadM5j2T+JB15N2Os1Wosuap2zJHd3Dn02OQ3FWwgA4=
X-Received: by 2002:a05:6512:3718:b0:4b8:9001:a694 with SMTP id
 z24-20020a056512371800b004b89001a694mr456368lfr.426.1671125714026; Thu, 15
 Dec 2022 09:35:14 -0800 (PST)
MIME-Version: 1.0
References: <20221214132149.2tbx3qla75g7yhns@jak-t14-g3>
 <20221214151118.pwccfqw7qk2ngc3f@tomti.i.net-space.pl>
 <20221215142852.lkfumhmn4h3rvher@jak-t14-g3>
In-Reply-To: <20221215142852.lkfumhmn4h3rvher@jak-t14-g3>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 15 Dec 2022 18:35:02 +0100
X-Gmail-Original-Message-ID: <CAMj1kXHi7sf+du-SVpHxefWTDB_-iqGSF=PRbDURe1ciFsSLkQ@mail.gmail.com>
Message-ID: <CAMj1kXHi7sf+du-SVpHxefWTDB_-iqGSF=PRbDURe1ciFsSLkQ@mail.gmail.com>
Subject: Re: Handling large allocations (bypassing mm?)
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Jeremy Szu <jeremy.szu@canonical.com>, arei@altlinux.org, 
 heinrich.schuchardt@canonical.com, ilias.apalodimas@linaro.org, 
 quic_llindhol@quicinc.com, tobias.powalowski@googlemail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4601:e00::1;
 envelope-from=ardb@kernel.org; helo=ams.source.kernel.org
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
X-List-Received-Date: Thu, 15 Dec 2022 17:35:25 -0000

On Thu, 15 Dec 2022 at 15:29, Julian Andres Klode
<julian.klode@canonical.com> wrote:
>
> On Wed, Dec 14, 2022 at 04:11:18PM +0100, Daniel Kiper wrote:
> > Adding a few folks who may be interested in this discussion too...
> >
> > On Wed, Dec 14, 2022 at 02:21:49PM +0100, Julian Andres Klode wrote:
> > > Hi,
> > >
> > > so I want to bring this discussion here that I had mostly with myself
> > > in the past days on IRC.
> > >
> > > As some of you know, we had a couple issues with large initrds in
> > > Ubuntu, Jeremy posted a patch series earlier about mmunlimited.
> >
> > I skimmed through it but at first sight I do not like it. I will comment
> > the patches more extensively in the following days.
> >
> > > I wanted to propose a more fine-grained approach, as well as a
> > > more generic approach to handling large allocations.
> > >
> > > The first issue one experiences when opening large initrds is
> > > that grub_file_open() calls grub_verifier_open() which simply
> > > grub_malloc()s a buffer for the size of the file.
> > >
> > > Later, for initrd, we have to allocate it a second time, in
> > > the upstream tree that happens via relocator, in the rhboot
> > > tree it allocates directly from EFI.
> > >
> > > Now my basic proposal is quite simple: We make grub_malloc()
> > > and that relocator allocation code bypass the grub memory
> > > management altogether and just do raw EFI page allocations
> > > (provide two function pointers grub_mm_allocate_pages and
> > > grub_mm_free_pages, and just call them if allocation size
> > > is large[1]). e.g. at the start of grub_malloc:
> >
> > In general I think we should stop using legacy Linux loader on UEFI
> > platforms and migrate to LoadFile2 protocol. Relevant patches for ARM64
> > are in master now. We are waiting for patches from Atish which will
> > merge ARM64 implementation into RISC-V (you can find earlier version
> > of the patch set here [1]). Then it could be extended into other
> > architectures including AMD64. Of course this will not solve problem
> > with extra allocation in verifiers. However, at least we should not
> > have problems with large initrds and we will not deal with relocator
> > on EFI platforms.
> >
> > WRT verifiers extra allocation, as you said, this is a problem but it can
> > be solved later. Now at least we should be sure it is possible to load
> > big initrds with LoadFile2 protocol and there are no obstacles in the
> > GRUB code for this thing.
>
> To my knowledge, that is incorrect and LoadFile2 suppoort does nothing
> to address the issue of large initrds:
>

It does.

You should only need 1x the space for the initrd with LoadFile2(), and
given that it is the EFI stub itself that performs the allocation,
whether or not it is above 4 GB or meets some other arch-specific
requirement is completely immaterial to GRUB.

The initrd data will only be loaded once, when the EFI stub asks for
it, and if it doesn't, GRUB will never access the file (or more
accurately, never call grub_file_read() on it).

For verification and other purposes, GRUB is free to authenticate,
decompress or do other things to the payload after loading it into the
buffer but before returning from the callback, and if needed, it can
wipe the buffer again and return an error code to the EFI stub, which
will cause it to give up and return back to GRUB (provided that you
are not using the terminally broken EFI handover protocol)

As for supporing kernels from 2012: I don't see why upstream GRUB
should care about that. If your distro fork supports those today, you
will simply need to carry those patches out of tree a bit longer.

