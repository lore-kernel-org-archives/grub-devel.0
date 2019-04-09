Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDpfQ-0008V1-CF
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2019 08:15:56 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41730)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDpfN-0008Uv-S7
	for grub-devel@gnu.org; Tue, 09 Apr 2019 08:15:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDpfK-00006S-28
	for grub-devel@gnu.org; Tue, 09 Apr 2019 08:15:52 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:45769)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hDpfI-00005E-UY
	for grub-devel@gnu.org; Tue, 09 Apr 2019 08:15:49 -0400
Received: by mail-ed1-x544.google.com with SMTP id o26so1401297edv.12
	for <grub-devel@gnu.org>; Tue, 09 Apr 2019 05:15:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=eZQf9ugbh92HvLXAv86j9ZOKK1cUn/NPUJC2yKJ7APs=;
	b=GJ9dEGpPHDL1ei9BNrobUu7QdWOw7/s1v2TTwGD0Xs1HfOq6Rm82zND9IVHP8xyQhV
	+6SJTPdJZwkQyvVfZmJw/18GFJ6CBdljfQ3COoWrn6pQQQbZnnOcgs4x9+HKYoawn+cl
	Sb49EO2KCZ9bM4wls5tOgOdRVlcBE9mr9wvZ1HezpMOOaYk8ITTZgqMoKJYj349NfDip
	9RMAp4TV7HpycVlqpOlWnTDsuJ3e+y9vehRqxSFmH1mQAJ/7zgmZTZE5zl7jDRy3uUXS
	Iybe+y1/U3r8IDDenGloOva/iPLdgHw1iQG6fbajcMomjkYkptUuT3b9xJW+j+7UMFol
	989A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=eZQf9ugbh92HvLXAv86j9ZOKK1cUn/NPUJC2yKJ7APs=;
	b=lKonYQ5RQeOTcJvvGNTqnnu6tgZrszBU2V60SeBHi+gInvg9NBxhrjQw5i2La/QoS0
	2kxsXcOSyNGTtT15WE+3gpT5i+l6eSkAtqYMHC/kl0RMmq2RV1f10JzvCouy2R86DaS/
	fmxaEU1hOFbW3eApHB/zZWPgKc6wcEaMEqBbFTWFaMjFdOOM7Sz70l0jr6UVN9FljKUg
	LMKCJChp7OxqmVNxTynCigM4dPzhYr4lkB0SOnSb4IpvicN/1Pb2suVAURYEEVr7KjFV
	qq+WyT4ZFpiA8lfiJtgzMnKIz7eok3K50NfBvfzVgUShZEPQ7fBWDhS2Eu67KYfT9WHT
	Eu9Q==
X-Gm-Message-State: APjAAAWHS6kLTnaXEGV5/iNgZkaqUVM4JaeD6tbVYiwN2FSKWjQfhzc6
	V0Ru7H/k1akrqqy3QRItKIEB5595TD78vSJOw/6cCXwxlAk=
X-Google-Smtp-Source: APXvYqxI61/fqA/ygAgCPfHR/c2XTrhKG4qJKSVm7QH/fa7wMgBr2xFwZRWYMlW9D218fU+BHiwURftrLnO0XMjdEwg=
X-Received: by 2002:a17:906:4058:: with SMTP id
	y24mr20553786ejj.20.1554812146789; 
	Tue, 09 Apr 2019 05:15:46 -0700 (PDT)
MIME-Version: 1.0
References: <20190409104659.4125-1-mchang@suse.com>
	<CAEaD8JO1_=HvYth5MCJdkMrzjVCfD_7UtDnQaQEcSti8j+bSyg@mail.gmail.com>
	<20190409113952.GA5098@mercury>
In-Reply-To: <20190409113952.GA5098@mercury>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 9 Apr 2019 22:15:33 +1000
Message-ID: <CAEaD8JNVsL5dRrN2+XQQCxpz8FrZYn=4-uK8T+v1UF-xfxPWtQ@mail.gmail.com>
Subject: Re: [PATCH 0/8] fix gcc9 build with -Werror=address-of-packed-member
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Tue, 09 Apr 2019 12:15:55 -0000

On Tue, Apr 9, 2019 at 9:40 PM Michael Chang <mchang@suse.com> wrote:
>
> On Tue, Apr 09, 2019 at 08:57:25PM +1000, Vladimir 'phcoder' Serbinenko wrote:
> > On Tue, Apr 9, 2019 at 8:48 PM Michael Chang <mchang@suse.com> wrote:
> > >
> > > This patch set attempts to resolve the build failure in openSUSE build
> > > service equipped with new gcc 9 compiler, which has added a new warning
> > > flag -Waddress-of-packed-member.
> > >
> > > The new warning performs the check for taking the address of packed
> > > member directly to a pointer variable with higher alignment requirement
> > > and the outcome is risky to memory alignment fault on some architecture
> > > when deferencing it.
> > The problem here is that there is no way to tell the compiler to
> > create a structure without padding but a pointer to which is aligned.
> > This is very common in GRUB. Consider a struct like following:
> > grub_uint16_t a;
> > grub_uint32_t b;
> > grub_uint16_t c[40];
> >
> > This needs packed attribute as otherwise compiler will insert a
> > padding before b. Yet c is guaranteed to be aligned if the pointer to
> > the structure is aligned.
>
> But sometimes it is not easy to know as the packed structure could be
> embedded to another and also it could map to a specific portion in
> memory read from a file, with no guarantee where will be started (for eg
> via searching occurrence of specific magic number ..)
Yes. It's not easy. But that's why just following warnings isn't
always the good way to go [without going into specific details for
particular patches].
>
> Thanks,
> Michael
>
> > >
> > > Please help to review.
> > >
> > > Thanks.
> > >
> > > Michael Chang (8):
> > >   cpio: fix gcc9 error address-of-packed-member
> > >   jfs: fix gcc9 error address-of-packed-member
> > >   hfs: fix gcc9 error address-of-packed-member
> > >   hfsplus: fix gcc9 error address-of-packed-member
> > >   acpi: fix gcc9 error address-of-packed-member
> > >   usbtest: fix gcc9 error address-of-packed-member
> > >   chainloader: fix gcc9 error address-of-packed-member
> > >   efi: fix gcc9 error address-of-packed-member
> > >
> > >  grub-core/commands/usbtest.c       | 13 ++++++++-
> > >  grub-core/fs/cpio.c                |  5 ++--
> > >  grub-core/fs/cpio_be.c             |  5 ++--
> > >  grub-core/fs/hfsplus.c             | 57 ++++++++++++++++++++++++++------------
> > >  grub-core/fs/jfs.c                 |  5 ++--
> > >  grub-core/kern/efi/efi.c           | 27 ++++++++++++++++--
> > >  grub-core/loader/efi/chainloader.c | 12 ++++++--
> > >  include/grub/acpi.h                |  2 +-
> > >  include/grub/hfs.h                 |  2 +-
> > >  9 files changed, 96 insertions(+), 32 deletions(-)
> > >
> > > --
> > > 2.16.4
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > --
> > Regards
> > Vladimir 'phcoder' Serbinenko
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

