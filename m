Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFWfa-0006nt-Fy
	for mharc-grub-devel@gnu.org; Mon, 16 Aug 2021 03:04:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53338)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1mFWfY-0006nN-Df
 for grub-devel@gnu.org; Mon, 16 Aug 2021 03:04:24 -0400
Received: from mail.kernel.org ([198.145.29.99]:45396)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1mFWfW-0006Yg-6E
 for grub-devel@gnu.org; Mon, 16 Aug 2021 03:04:23 -0400
Received: by mail.kernel.org (Postfix) with ESMTPSA id 9D1A361A8C
 for <grub-devel@gnu.org>; Mon, 16 Aug 2021 07:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1629097459;
 bh=VPS+S0Iu/PmleEf5ZzvCNQObUDHb5zHLnZbfq4dr+uo=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=TFk2GVZvLgP75ZDhWMRh4IBd3j1V/pI8OLPdIFOs760DYtiJ88kXPuxGOGMaeEZ/i
 S8IzPIsYSvnLIANHWVSrLcRilq8Mj2wSiDlhrXwydObULqH28+MmFhhq2Hs3T5Awfy
 SAR0TAx/CHIERL6eqXs6rQzsgM3apcAieCS9V/EcbAXu7B0Bog5Aq8V68mNhMVW2La
 qEVJbpVv61NTFrjPsBOVaMAnf3+PbS7VFHfcTfRWdl5nD+0S8W0x1bezhBi5bxaV3E
 Meiha4U3OuEU7VcUGKvGOPhXEdFDzJjOZ+zJmRqgl50RiRxLrecLnsqgIsEA1V8gru
 tGhseFaNxlh6w==
Received: by mail-ot1-f42.google.com with SMTP id
 61-20020a9d0d430000b02903eabfc221a9so19927320oti.0
 for <grub-devel@gnu.org>; Mon, 16 Aug 2021 00:04:19 -0700 (PDT)
X-Gm-Message-State: AOAM533hJPmRsa03Itcth0J66xxLFSjSj18trS29uaqS4A8cYPOktsOy
 i4Jz/TyBTZjLFxmYcftZOcAbRnJDarhMSktwrCY=
X-Google-Smtp-Source: ABdhPJwZbjpNujwUPV0RiOsM9vDZqpwifJy0ZqMu8Vw4iGWgKa5dKrVlHhymK0OkH2R4yR0Lnqz4xi37KBEAPhpL9jE=
X-Received: by 2002:a05:6830:47:: with SMTP id
 d7mr11280430otp.108.1629097459016; 
 Mon, 16 Aug 2021 00:04:19 -0700 (PDT)
MIME-Version: 1.0
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
 <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
 <20210802151842.2ycunjvbuulvwb34@tomti.i.net-space.pl>
 <67c43f0c-ff15-26d3-06a1-e00a553c0a07@canonical.com>
 <20210813202249.zwknppfd4lyoxmym@tomti.i.net-space.pl>
 <720C236D-B532-48F4-AD30-1B8DD88797E8@gmx.de>
In-Reply-To: <720C236D-B532-48F4-AD30-1B8DD88797E8@gmx.de>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 16 Aug 2021 09:04:08 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFb20khjaWEw3yVKxHT2q0-i4JJurfh5vREykvNRr=M1A@mail.gmail.com>
Message-ID: <CAMj1kXFb20khjaWEw3yVKxHT2q0-i4JJurfh5vREykvNRr=M1A@mail.gmail.com>
Subject: Re: [PATCH 0/2] efi: device tree fix-up
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Leif Lindholm <leif@nuviainc.com>, Grant Likely <grant.likely@arm.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, 
 Nikita Ermakov <arei@altlinux.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=198.145.29.99; envelope-from=ardb@kernel.org;
 helo=mail.kernel.org
X-Spam_score_int: -77
X-Spam_score: -7.8
X-Spam_bar: -------
X-Spam_report: (-7.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.699,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 16 Aug 2021 07:04:24 -0000

On Sat, 14 Aug 2021 at 00:39, Heinrich Schuchardt <xypron.glpk@gmx.de> wrote:
>
> Am 13. August 2021 22:22:49 MESZ schrieb Daniel Kiper <dkiper@net-space.pl>:
> >On Fri, Aug 13, 2021 at 06:22:49PM +0200, Heinrich Schuchardt wrote:
> >> On 8/2/21 5:18 PM, Daniel Kiper wrote:
> >> > Hi Heinrich,
> >> >
> >> > On Mon, Aug 02, 2021 at 03:00:55PM +0200, Heinrich Schuchardt wrote:
> >> > > Hello Daniel,
> >> > >
> >> > > I sent this series when you were in the middle of getting GRUB-2.06 out.
> >> > > Unfortunately I did not see any feedback yet. Could you, please, share your
> >> > > thoughts.
> >> >
> >> > Sure, I will try to do that next week.
> >> >
> >> > Daniel
> >> >
> >>
> >> The series conflicts with the RISC-V series patch
> >> "linux: ignore FDT unless we need to modify it"
> >> https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00010.html
> >>
> >> My priority would be to have the RISC-V series merged first. Then I can
> >> rebase my series upon it.
> >
> >OK...
> >
> >> But anyhow feedback for the concept of devicetree fixups will be helpful.
> >
> >At first sight it looks good to me. Though it would be nice if somebody
> >more familiar with DT than I would check the patches too. Leif?
> >
> >Heinrich, are you aware that devicetree command is disabled when UEFI
> >Secure Boot is enabled? I think you should take into account that
> >somehow in the next version of the patches.
>
> I wonder why the devicetree command is disabled while the initrd command is not. For an attacker the initrd is much more attractive.
>

The initrd is user space, whereas the DT affects the internal plumbing
of the kernel.

> For both the initrd and the dt it would be good to introduce signatures.
>

How the kernel authenticates the initrd is out of scope for secure boot.

> A devicetree before fixups is invariant and could be signed together with the kernel and checked against shims certificate database.
>
> Best regards
>
> Heinrich
>

