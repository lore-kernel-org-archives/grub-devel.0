Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6wAR-0003a1-U1
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 11:33:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54690)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1o6wAQ-0003Zq-Es
 for grub-devel@gnu.org; Thu, 30 Jun 2022 11:33:18 -0400
Received: from dfw.source.kernel.org ([139.178.84.217]:59540)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1o6wAO-0008CT-Gb
 for grub-devel@gnu.org; Thu, 30 Jun 2022 11:33:18 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 699D3615B5
 for <grub-devel@gnu.org>; Thu, 30 Jun 2022 15:33:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD525C341CD
 for <grub-devel@gnu.org>; Thu, 30 Jun 2022 15:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1656603192;
 bh=Js7uMRBSjZUpRwwXhNcMmXoDGE+ZmcveJMgIRU12Q6A=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=FHBgqUwYs5I6hz6LPFUHO7Uoc9v7IvuSRYkZBy1r4wyYWWEeeDxNpXLvwuegyGmcl
 ogX9JFO2qQPuBjxRw3DnyUPk400cXbKlcYq/KhQdD7tIl3FhwD9gFgxaWPlyjeQa54
 rao1jYsBr5n+3R+RlIKFtXi8Ys/sr3st+wp5COqvBPZTudnOTJKQUxXnAvalPesBU3
 Ll62ScjgqwCCaxEEjSH5Y7tsQUPZHtt3sPy3Euvssx4DoaSrSY4YNnP5FjlRkcJYyo
 UogsYU1U2zSg3I4KorFLEiRQRsZzbcb5W6/1DY1y2fGZYG/m198rtuQ8TQN+pbxKs1
 nsXcChVN0D5DQ==
Received: by mail-oa1-f45.google.com with SMTP id
 586e51a60fabf-fb6b4da1dfso26291625fac.4
 for <grub-devel@gnu.org>; Thu, 30 Jun 2022 08:33:12 -0700 (PDT)
X-Gm-Message-State: AJIora8/YVNtjuJKa1PyoKjOUUwfUuCpnMOr5NFqxTGdqziXX8QD/jg5
 ZBqiTaUxyFiTXz2NExyq0hvacl2OsR5ce1SWyrA=
X-Google-Smtp-Source: AGRyM1t2CV1GDzYg3xeeag6VAd/lWn0drf2pHadKMPGH/JXLOSVv6ZpnHUZhUDtYkWTlscvXQz+A1ZwNu8quWA09gZ8=
X-Received: by 2002:a05:6870:e98b:b0:fe:219a:2449 with SMTP id
 r11-20020a056870e98b00b000fe219a2449mr6383406oao.228.1656603191943; Thu, 30
 Jun 2022 08:33:11 -0700 (PDT)
MIME-Version: 1.0
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <20220630130018.hrlw3zzijfxda7ks@tomti.i.net-space.pl>
In-Reply-To: <20220630130018.hrlw3zzijfxda7ks@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 30 Jun 2022 17:32:58 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGRSVcCR5wKPky=Tw7nEh65g6JsxJmUU=0s+URgdrgFAA@mail.gmail.com>
Message-ID: <CAMj1kXGRSVcCR5wKPky=Tw7nEh65g6JsxJmUU=0s+URgdrgFAA@mail.gmail.com>
Subject: Re: GRUB 2.12 release, etc.
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>, 
 The development of GNU GRUB <grub-devel@gnu.org>, WANG Xuerui <git@xen0n.name>,
 Nikita Ermakov <arei@altlinux.org>, 
 Atish Patra <atish.patra@wdc.com>, Leif Lindholm <leif@nuviainc.com>,
 tekkamanninja@gmail.com, Heinrich Schuchardt <xypron.glpk@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -71
X-Spam_score: -7.2
X-Spam_bar: -------
X-Spam_report: (-7.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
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
X-List-Received-Date: Thu, 30 Jun 2022 15:33:18 -0000

On Thu, 30 Jun 2022 at 15:01, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> Hi,
>
> Adding Ard, Atish, Fu, Heinrich, Leif and Nikita...
>
> On Tue, Jun 14, 2022 at 05:48:39PM +0800, Xiaotian Wu wrote:
> > Hi Daniel.
> >
> > Thank you for your release plan.
> >
> > I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?
>
> Sure, I will start reviewing them in the following weeks...
>
> > LoongArch is a RISC instruction set from China. Currently, Linux-5.19 adds
> > LoongArch CPU support and will support complete EFIStub in version 5.20.
> >
> > On GRUB, including 2 patch sets:
> >
> > 1. Add the basic support of LoongArch so that GRUB can run on the LoongArch
> > machine. See https://github.com/loongarch64/grub/tree/dev/patchwork/base
> >

Can we get rid of the magic number check at the same time? I noticed
this is still in the arm64 code as well, but for pure PE/COFF EFI
boot, there is really no point in checking the image for magic numbers
- we are doing essentially the same as a chainload, and we could boot
arbitrary PE/COFF binaries from GRUB if we wanted to.

> > 2. Add the loader for kernel, but it depends on a series of patch of
> > Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork/efi
>
> Oh, LoadFile2, I think it would be nice if somebody revives this patch
> series [1], [2]. I sent my comments a few months ago and nothing happened.
> Nikita or anybody else, could you take my comments into account and post v4?
>
> > These patchs are already available, and tested on CLFS and Archlinux for
> > LoongArch.
> >
> > If we plan to support LoongArch in GRUB-2.12, I will update these patchs and
> > release the 4th version of the patch for review.
>
> If you could rebase them on latest master that would be perfect.
>

Please cc me when sending out the patches, and I will take time to
review the pieces that are specific to EFI and Linux.

Thanks,
Ard.

