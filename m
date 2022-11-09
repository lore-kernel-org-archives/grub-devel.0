Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oskLg-0002qc-2F
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 07:38:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1oskLe-0002pp-5p
 for grub-devel@gnu.org; Wed, 09 Nov 2022 07:38:30 -0500
Received: from alexa-out-sd-02.qualcomm.com ([199.106.114.39])
 by eggs.gnu.org with esmtps (TLS1.2:RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1oskLb-0002oH-U1
 for grub-devel@gnu.org; Wed, 09 Nov 2022 07:38:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=quicinc.com; i=@quicinc.com; q=dns/txt; s=qcdkim;
 t=1667997507; x=1699533507;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=DYlpIGzO+P5lvt6joFJmTr0156u61cmHLzzOC7l/Tf4=;
 b=vEWelGucZZy2vg7be7DfRO2KM9LtxgN26lJeo5qRdZ+VU4nQk7mWNb/U
 RrOniOA5UVssmeAtr7f5y1wx+yjjiRvFxU5ezrfTVuflL6c4vwFBlXBGC
 4/q6E73hQZ2i2NYlcQU2M6yOfzeEoffqk2lCk/LyBKx57NNFHuB9ThlBp g=;
Received: from unknown (HELO ironmsg04-sd.qualcomm.com) ([10.53.140.144])
 by alexa-out-sd-02.qualcomm.com with ESMTP; 09 Nov 2022 04:38:25 -0800
X-QCInternal: smtphost
Received: from nasanex01c.na.qualcomm.com ([10.45.79.139])
 by ironmsg04-sd.qualcomm.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Nov 2022 04:38:25 -0800
Received: from qc-i7.hemma.eciton.net (10.80.80.8) by
 nasanex01c.na.qualcomm.com (10.45.79.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.986.29; Wed, 9 Nov 2022 04:38:23 -0800
Date: Wed, 9 Nov 2022 12:38:20 +0000
From: Leif Lindholm <quic_llindhol@quicinc.com>
To: Ard Biesheuvel <ardb@kernel.org>
CC: Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atishp@rivosinc.com>,
 <grub-devel@gnu.org>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>, Fu Wei <tekkamanninja@gmail.com>, Nikita
 Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, Julian
 Andres Klode <julian.klode@canonical.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
Message-ID: <Y2ufPInuQftRvM2i@qc-i7.hemma.eciton.net>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
 <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
 <Y2uWkYdGelqBQYw9@qc-i7.hemma.eciton.net>
 <CAMj1kXH2EWjNiV1G09zBwvCZL9txcfh=QeRqMDVVw_f5zpj3xA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <CAMj1kXH2EWjNiV1G09zBwvCZL9txcfh=QeRqMDVVw_f5zpj3xA@mail.gmail.com>
X-Originating-IP: [10.80.80.8]
X-ClientProxiedBy: nasanex01b.na.qualcomm.com (10.46.141.250) To
 nasanex01c.na.qualcomm.com (10.45.79.139)
Received-SPF: pass client-ip=199.106.114.39;
 envelope-from=quic_llindhol@quicinc.com; helo=alexa-out-sd-02.qualcomm.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 09 Nov 2022 12:38:31 -0000

On Wed, Nov 09, 2022 at 13:10:29 +0100, Ard Biesheuvel wrote:
> > > > The drawback to that is that not all EFI executables are destined for
> > > > the Linux loader. So while trying to boot them using the linux loader
> > > > is definitely user error, that change removed a potentially useful
> > > > user-visible error message.
> > >
> > > The new EFI zboot images don't have the arch specific magic numbers
> > > either, and those are Linux images too.
> > >
> > > So pretending that Linux EFI PE/COFF images are always hybrid images
> > > that could also boot in bare metal mode is no longer appropriate in
> > > any case,
> >
> > Is that true for arm32 as well?
> 
> Is what true?

That arm32 linux images containing an EFI stub do not always contain
the magic field?

> > Certainly for arm64, *a* change was needed.
> 
> RISC-V, arm64 and LoongArch now all use the same compressed format,
> which can decompress itself when executed as a EFI binary, or be
> decompressed by a non-EFI loader using the metadata in the header.
> 
> So it might make sense for GRUB to be able to identify this image type
> specifically as well, but only if that information is useful in some
> way.

In order to be able to indicate to a user, who may *not* be a kernel
developer, or even be aware of the concept of different types of
kernel images, that they picked the wrong image some other way than
the boot failing.

> > > and we should really just deal with the fact that the linux
> > > loader and the chainloader are mostly the same thing on EFI-only
> > > architectures.
> >
> > Architectures that only support *linux* booting via EFI.
> > Which arm32 isn't.
> 
> I am not following you here.
> 
> > *Dealing* with that would mean merging the linux- and chain-
> > loaders. Not dropping sanity checks and keeping both.
> 
> The sanity check had to be dropped because not all EFI Linux images
> carry the magic number.

No, the sanity check had to be *changed* because not all EFI Linux
images carry the magic number.

If there really is no way to tell the EFI xboot kernel from any other
EFI executable for the same architecture, then:
- that's going to be reasonably annoying also from within the OS when
  using the file command.
- we have lost the ability to warn users they (or their cross-upgrade)
  picked the wrong file.

> Whether or not the chainloader and the linux loader are the same thing
> is a different matter.

You brought that point up, not me.
I agree the chainloader should not go looking for further magic.

> > The change may have been the appropriate compromise, but it wasn't
> > treated as one.
> 
> It is not a compromise. GRUB should not reason about whether or not a
> Linux EFI image is also bootable via the bare metal boot protocol
> which it does not implement.

GRUB should, where reasonable, provide helpful messages to end users.

That means a loader for a specific operating system should do basic
sanity checks to verify that the image is for that operating system
where at all possible. Otherwise, it should not be using an
os-specific loader.

Of course, if the operating system decides that's an antifeature, it
can always choose to not provide identifiable images.

/
    Leif

