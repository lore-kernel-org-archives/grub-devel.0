Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDWWf-0007b1-1s
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 11:49:37 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeffrey.l.hugo@gmail.com>) id 1hDWWc-0007Zt-L8
	for grub-devel@gnu.org; Mon, 08 Apr 2019 11:49:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeffrey.l.hugo@gmail.com>) id 1hDWWa-00036g-Nw
	for grub-devel@gnu.org; Mon, 08 Apr 2019 11:49:33 -0400
Received: from mail-io1-xd31.google.com ([2607:f8b0:4864:20::d31]:43401)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jeffrey.l.hugo@gmail.com>)
	id 1hDWWa-000364-HB
	for grub-devel@gnu.org; Mon, 08 Apr 2019 11:49:32 -0400
Received: by mail-io1-xd31.google.com with SMTP id x3so11419837iol.10
	for <grub-devel@gnu.org>; Mon, 08 Apr 2019 08:49:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=sh3SdgZKrMDFrgxQ47C65QIGrFdtKUd9uCESeRhsEsU=;
	b=uzqka0jpDmDhzp4X10tnGvD4GT1CraP67SNyooLTQ0wlbyBrsHKx0UopaLiDUv936W
	RhEggCkjYlasPB7U3xnBLVJ/zfRbpiwqsODvLmfi4EM+D5IiQHtdgLVUMxk8mgWkinbu
	sCrf9h92CTj06q2JjsvflcGMYYDUwPw3oyvoCRe1Y+sg9K9DzUU96a4NUrseaCgY8kOz
	OZeHjc329cZd0kOxl4epsT3iw8+u0pYz65pOHVDv4BeYagWbBGR9Uam3xgHLXrJCOXZk
	+eDKs7dO9byc2xK84Mv9BJ84tlXK/icF4tx0bHGxnJxdMGcV4kA88azXLHtxDxujoR5k
	2U7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=sh3SdgZKrMDFrgxQ47C65QIGrFdtKUd9uCESeRhsEsU=;
	b=oRCj3nYPYSNnfBRJO0Sw1s8X2dMx2SU6Om428RV0uHAPUVp8KmrScPh/WYx/f05xmt
	sC03NNcqDl/FcVMmCzJV9cqW4X63ODTufbMj5IB/2vCFXcc3LMh8yVHZoHhINKd1jGG6
	3wNvUE90d68GGCgbeReK+PVCL6WBpDrZtSHvOmsBvPaXL6WTrTcK1KJEErA/UpUKwM8F
	D7A8tbG5pFszsMLYaLqCwfk6aFeV/jNA1KKMfHCG6sCJ2RtJEDUN5A52wnPhEWAhN5OF
	ihjBg4XbmlPHwmoTeGrMOAcxZ38AeXKmGj1bW0AzjQdUjvm6yriK98jL6UL2JCULXaV3
	Qfmg==
X-Gm-Message-State: APjAAAXqhCvkmCex6sVUEeloKW1K3nOqqzuoAvCizZ/9sFniG8k3ehsa
	4271TfvJRmz2qcMK/03TrImvrKXBgKsy+thDYOk=
X-Google-Smtp-Source: APXvYqzHIXLpNerghp8f23QtIWBhwvPl2UTWfknarSkSxs8ogvsvuJt/Nv6wgDNSYK2xyEoH1kNKa5RCyv/zhyogDv8=
X-Received: by 2002:a6b:8f96:: with SMTP id r144mr9531103iod.153.1554738571823;
	Mon, 08 Apr 2019 08:49:31 -0700 (PDT)
MIME-Version: 1.0
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
	<20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
	<20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
	<a6bc0b5c-6274-b465-5903-e5cdc0889c9b@csgraf.de>
	<20190408095635.kxny3zhlnlozyaee@bivouac.eciton.net>
	<CAOCk7NrO9xpFAM=8BGvSdXdoC8mjhLgGOoqMOiR-dwevx+Nvhw@mail.gmail.com>
In-Reply-To: <CAOCk7NrO9xpFAM=8BGvSdXdoC8mjhLgGOoqMOiR-dwevx+Nvhw@mail.gmail.com>
From: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Date: Mon, 8 Apr 2019 09:49:21 -0600
Message-ID: <CAOCk7NqNxw3yiyvE2prskDBsK-YScEOhMgvCP=EYvNLqgvJLfg@mail.gmail.com>
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Alexander Graf <agraf@csgraf.de>,
	The development of GNU GRUB <grub-devel@gnu.org>, 
	Daniel Kiper <dkiper@net-space.pl>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::d31
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 08 Apr 2019 15:49:35 -0000

On Mon, Apr 8, 2019 at 7:47 AM Jeffrey Hugo <jeffrey.l.hugo@gmail.com> wrote:
>
> On Mon, Apr 8, 2019 at 3:56 AM Leif Lindholm <leif.lindholm@linaro.org> wrote:
> >
> > On Mon, Apr 08, 2019 at 12:19:05PM +0300, Alexander Graf wrote:
> > > On 05.04.19 06:06, Leif Lindholm wrote:
> > > > This does bring to mind the clunkiness of the above. Marking
> > > > *everything* executable bypasses the improved security provided by the
> > > > firmware. Should I register a bug on Savannah to address this?
> > > > (blatantly not for the upcoming release)
> > >
> > > I quite frankly don't understand why we need to mark the PE binary as
> > > CODE in the first place. I thought the whole point of invoking the UEFI
> > > loader protocol was to ensure that the placement of sections from that
> > > binary into CODE/DATA happens properly?
> >
> > You have a point, but I don't think Jeffrey found this through code
> > review.
> >
> > It is possible that my belt-and-braces approach of both adding a
> > memory mapped device path and setting SourceBuffer breaks assumptions
> > in the UEFI implementation.
> >
> > Jeffrey - could you try changing
> >   status = b->load_image (0, grub_efi_image_handle,
> >                           (grub_efi_device_path_t *) mempath,
> >                           (void *) addr,
> >                           size, &image_handle);
> > to
> >   status = b->load_image (0, grub_efi_image_handle,
> >                           NULL,
> >                           (void *) addr,
> >                           size, &image_handle);
> > and see if that makes the problem go away without changing the
> > allocation type?
>
> I'll give that a shot and report back.

Hmm.  I apparently wasn't very methodical about my previous testing.
Mainline GRUB doesn't appear to have the original issue, thus my fix
would appear to be not needed.
However, downstream distro GRUB appears to be affected (I was
originally attempting to use Ubuntu).

I suspect this change, which appears to remove the load_image call
while adding Secure Boot support -
https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/commit/grub-core/loader/arm64/linux.c?h=ubuntu&id=98bc4f52034abb18e7bd028d424bde15375c14af

Sorry for the noise, although I would appreciate some pointers on how
this should be addressed.  Should I go file bugs against the distros?

>
> >
> > > Or are we not calling LoadImage?
> >
> > We are.
> >
> > /
> >     Leif

