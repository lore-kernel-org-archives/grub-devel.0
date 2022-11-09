Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oslEY-0008Ky-9H
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 08:35:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oslEK-0008J2-6B
 for grub-devel@gnu.org; Wed, 09 Nov 2022 08:35:06 -0500
Received: from ams.source.kernel.org ([145.40.68.75])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oslE1-0006rw-JR
 for grub-devel@gnu.org; Wed, 09 Nov 2022 08:34:58 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 11D54B81EBF
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 13:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3845FC4347C
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 13:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1668000875;
 bh=6YXRboXBa8Gx/yX8W6cJIC9jTFEZhcC9UTwOV0T3RsM=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=i6TRoKclOHcBWWCGKC6bSbnSHvS9XyhvMQ9yp6NBll4gclTfmxx25wqaJjT5D1UI/
 t+A03aCcaXq+V4w0lvSSiZ79jhbbmK2ScMO+FrLSNDL6oL67/TMl7yZGDJRhreYdok
 L7RKmERtfF33V6VsaPHWcEmdlhoUGN20kYTAPdiBsXqjF/MP2ooWv4lItgjfkJtG8r
 1dZ2S3fM5eRMy6A4nvEeCCz9+IregTLOwFgbZdmkrUQEuFLuL79TmPaiYdmbseY1sz
 l6tPwxamz9JYh3YXnDtBD5voB5rYMxqOwVVUQdnE64l43sWpF8rc/Xxsiwpj07w3tt
 MLzcVt3TKrk6Q==
Received: by mail-lj1-f178.google.com with SMTP id s24so25773820ljs.11
 for <grub-devel@gnu.org>; Wed, 09 Nov 2022 05:34:35 -0800 (PST)
X-Gm-Message-State: ACrzQf3NWUTd1BMYP8gD0SPyDgf3f8mEhFiPgbt6I80mDSi8MvI/u6Qs
 2mXr/SvjXEJZGIlyPzs52SeJdBRrnzis3onkrmI=
X-Google-Smtp-Source: AMsMyM40ut/urURULRCGmcKV04Us64UDbrmGMklT+IHzi5vD6+IOsVH+j75xNwTcKzJu23JouU1LDJ+gvx0FnwRMld0=
X-Received: by 2002:a2e:6119:0:b0:277:593e:c2af with SMTP id
 v25-20020a2e6119000000b00277593ec2afmr18219175ljb.516.1668000873096; Wed, 09
 Nov 2022 05:34:33 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
 <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
 <Y2uWkYdGelqBQYw9@qc-i7.hemma.eciton.net>
 <CAMj1kXH2EWjNiV1G09zBwvCZL9txcfh=QeRqMDVVw_f5zpj3xA@mail.gmail.com>
 <Y2ufPInuQftRvM2i@qc-i7.hemma.eciton.net>
 <CAMj1kXGznJiKDHiVhUvNYKXN=mrwy9mLnHt55JSc5yNFWJr_2Q@mail.gmail.com>
In-Reply-To: <CAMj1kXGznJiKDHiVhUvNYKXN=mrwy9mLnHt55JSc5yNFWJr_2Q@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 9 Nov 2022 14:34:21 +0100
X-Gmail-Original-Message-ID: <CAMj1kXF4B=5s0OY+ate4czZFouyHtazJrMCh+QxJ_rAVspWciA@mail.gmail.com>
Message-ID: <CAMj1kXF4B=5s0OY+ate4czZFouyHtazJrMCh+QxJ_rAVspWciA@mail.gmail.com>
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
Received-SPF: pass client-ip=145.40.68.75; envelope-from=ardb@kernel.org;
 helo=ams.source.kernel.org
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 09 Nov 2022 13:35:06 -0000

On Wed, 9 Nov 2022 at 13:50, Ard Biesheuvel <ardb@kernel.org> wrote:
>
> On Wed, 9 Nov 2022 at 13:38, Leif Lindholm <quic_llindhol@quicinc.com> wrote:
> >
> > On Wed, Nov 09, 2022 at 13:10:29 +0100, Ard Biesheuvel wrote:
> > > > > > The drawback to that is that not all EFI executables are destined for
> > > > > > the Linux loader. So while trying to boot them using the linux loader
> > > > > > is definitely user error, that change removed a potentially useful
> > > > > > user-visible error message.
> > > > >
> > > > > The new EFI zboot images don't have the arch specific magic numbers
> > > > > either, and those are Linux images too.
> > > > >
> > > > > So pretending that Linux EFI PE/COFF images are always hybrid images
> > > > > that could also boot in bare metal mode is no longer appropriate in
> > > > > any case,
> > > >
> > > > Is that true for arm32 as well?
> > >
> > > Is what true?
> >
> > That arm32 linux images containing an EFI stub do not always contain
> > the magic field?
> >
>
> No, but I'm not sure how that matters. We will have a generic EFI
> loader for arm64, ARM and RISC-V, and shortly also for LoongArch.
> Those images may not have magic numbers because they do not support
> bare metal boot only EFI boot.
>
> The fact that none of the images in the latter category happen to be
> arm32 seems hardly relevant to me.
>
> > > > Certainly for arm64, *a* change was needed.
> > >
> > > RISC-V, arm64 and LoongArch now all use the same compressed format,
> > > which can decompress itself when executed as a EFI binary, or be
> > > decompressed by a non-EFI loader using the metadata in the header.
> > >
> > > So it might make sense for GRUB to be able to identify this image type
> > > specifically as well, but only if that information is useful in some
> > > way.
> >
> > In order to be able to indicate to a user, who may *not* be a kernel
> > developer, or even be aware of the concept of different types of
> > kernel images, that they picked the wrong image some other way than
> > the boot failing.
> >
>
> OK, so that information *is* useful in some way. Fair enough.
>
> > > > > and we should really just deal with the fact that the linux
> > > > > loader and the chainloader are mostly the same thing on EFI-only
> > > > > architectures.
> > > >
> > > > Architectures that only support *linux* booting via EFI.
> > > > Which arm32 isn't.
> > >
> > > I am not following you here.
> > >
> > > > *Dealing* with that would mean merging the linux- and chain-
> > > > loaders. Not dropping sanity checks and keeping both.
> > >
> > > The sanity check had to be dropped because not all EFI Linux images
> > > carry the magic number.
> >
> > No, the sanity check had to be *changed* because not all EFI Linux
> > images carry the magic number.
> >
> > If there really is no way to tell the EFI xboot kernel from any other
> > EFI executable for the same architecture, then:
> > - that's going to be reasonably annoying also from within the OS when
> >   using the file command.
> > - we have lost the ability to warn users they (or their cross-upgrade)
> >   picked the wrong file.
> >
>
> There is. The zboot image header clearly spells out 'zimg', the
> compression type and the start and size of the compressed payload
> inside the EFI binary.
>
> > > Whether or not the chainloader and the linux loader are the same thing
> > > is a different matter.
> >
> > You brought that point up, not me.
> > I agree the chainloader should not go looking for further magic.
> >
>
> Ok, at least we agree on something :-)
>
> > > > The change may have been the appropriate compromise, but it wasn't
> > > > treated as one.
> > >
> > > It is not a compromise. GRUB should not reason about whether or not a
> > > Linux EFI image is also bootable via the bare metal boot protocol
> > > which it does not implement.
> >
> > GRUB should, where reasonable, provide helpful messages to end users.
> >
> > That means a loader for a specific operating system should do basic
> > sanity checks to verify that the image is for that operating system
> > where at all possible. Otherwise, it should not be using an
> > os-specific loader.
> >
> > Of course, if the operating system decides that's an antifeature, it
> > can always choose to not provide identifiable images.
> >
>
> In that case, we should add something to the PE headers of Linux
> kernels built for any architecture to identify it as such. And we
> should add the same thing to the zboot images, so they are
> identifiable both as a zboot image and as a linux kernel.

OK, with the exception of arm32 (which should not hold us back imho),
we could use offset 0x30 in the DOS header of all architectures as
well as the zboot image to carry a magic number that conveys 'linux'

RISC-V and arm64 already put their own magic numbers there. I propose
to introduce a single new magic number value meaning 'generic linux,
go and look at the PE machine type' that we can use for loongarch and
for the zboot image, and for x86 in the future as well, once we merge
the EFI loader support with x86 too.

To Heinrich's point, I agree that rejecting a PE/COFF image that does
not carry the expected magic number does not make sense, and so
dropping the check in the loader patch was the right thing to do imo.

But for identifying Linux images as such, I agree it makes sense to
retain some of that logic.

So the generic linux arch efi image header will have the magic at
offset 0x30, and only arm32 will need to provide its own definition

