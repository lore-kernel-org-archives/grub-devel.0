Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olrsB-0005Ml-9k
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2022 09:15:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1olrs9-0005Gr-Sy
 for grub-devel@gnu.org; Fri, 21 Oct 2022 09:15:38 -0400
Received: from ams.source.kernel.org ([145.40.68.75])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1olrs8-0002Bp-35
 for grub-devel@gnu.org; Fri, 21 Oct 2022 09:15:37 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 51C6DB82B60
 for <grub-devel@gnu.org>; Fri, 21 Oct 2022 13:15:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12349C43140
 for <grub-devel@gnu.org>; Fri, 21 Oct 2022 13:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1666358124;
 bh=F66ZBEx3EPHTA6NvzCWlDP66WYHpqlrneO0cBPuZn5g=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=cKrCv3JVY4nhYqWJV5SrolrvGYxc/F9oxOoIHajeGh5p4H26e4qzFGmQ6Oc+R0Hb2
 Tqjl3dOCiL51W1wWOMpKPq0Gh2UUBxO3J3+D7g4xq7Q2DiyK5Iawo9Tz+BYGrDM7ap
 4bSH1/+YQCWc0pk7a65Ot7lVL+4gOVz1cKiQN7QgvfZKO15Y/WUHvp8XhwmfxeetYG
 UgtikkPNiVBSfXym02dMXOAsbmg6XZWmjNu9eeyawU9nHJiBJHSjfQ+qUoI7K6YQNN
 0VUmK0Tvj89XUpapUGbSyZbh9x6Svwoc6Y2DY+tw9SiS41TtEmd6TfzPxZICMTy2Ri
 Zot6K4+eScLiw==
Received: by mail-lj1-f175.google.com with SMTP id c22so3643322lja.6
 for <grub-devel@gnu.org>; Fri, 21 Oct 2022 06:15:23 -0700 (PDT)
X-Gm-Message-State: ACrzQf2hm21BZFFC7F4w9vqKsEzfXzpy6R5sjiAx0hOvTxk2imp806IY
 vcNsbRZ8ASSie806fMTm1wkUJWNpn47+rXLFOGU=
X-Google-Smtp-Source: AMsMyM4963rD/uwmR4SdrebiU3ujwZcxkQY3s572KCHSGGF5d8ViJAVbbDqfyR3X5N34kY6BellRlo7kcz6lGqqi9R4=
X-Received: by 2002:a2e:350f:0:b0:275:b975:a8a2 with SMTP id
 z15-20020a2e350f000000b00275b975a8a2mr1461629ljz.189.1666358122079; Fri, 21
 Oct 2022 06:15:22 -0700 (PDT)
MIME-Version: 1.0
References: <20221018190508.177568-1-ardb@kernel.org>
 <20221021125028.d3nlr3nvmywuxzfv@tomti.i.net-space.pl>
In-Reply-To: <20221021125028.d3nlr3nvmywuxzfv@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 21 Oct 2022 15:15:10 +0200
X-Gmail-Original-Message-ID: <CAMj1kXE_2BkXP9rbP0JxkK+9PyxnJ8yUVPeEZeAO+7GMzHga2g@mail.gmail.com>
Message-ID: <CAMj1kXE_2BkXP9rbP0JxkK+9PyxnJ8yUVPeEZeAO+7GMzHga2g@mail.gmail.com>
Subject: Re: [PATCH v5 0/6] linux: implement LoadFile2 initrd loading
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>, 
 Atish Patra <atishp@atishpatra.org>, Huacai Chen <chenhuacai@loongson.cn>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 dann frazier <dann.frazier@canonical.com>, 
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=145.40.68.75; envelope-from=ardb@kernel.org;
 helo=ams.source.kernel.org
X-Spam_score_int: -72
X-Spam_score: -7.3
X-Spam_bar: -------
X-Spam_report: (-7.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.25,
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
X-List-Received-Date: Fri, 21 Oct 2022 13:15:38 -0000

On Fri, 21 Oct 2022 at 14:51, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Tue, Oct 18, 2022 at 09:05:01PM +0200, Ard Biesheuvel wrote:
> > This implements the LoadFile2 initrd loading protocol, which is
> > essentially a callback interface into the bootloader to load the initrd
> > data into a caller provided buffer. This means the bootloader no longer
> > has to contain any policy regarding where to load the initrd (which
> > differs between architectures and kernel versions) and no longer has to
> > manipulate arch specific data structures such as DT or struct bootparams
> > to inform the OS where the initrd resides in memory. This is especially
> > relevant for the upcoming LoongArch support, which does not use either
> > DT or struct bootparams, and would have to rely on the initrd= command
> > line interface, which is deprecated and of limited utility [0].
> >
> > Sample output from booting a recent Linux/arm64 kernel:
> >
> >   grub> insmod part_msdos
> >   grub> linux (hd0,msdos1)/Image
> >   grub> initrd (hd0,msdos1)/initrd.img
> >   grub> boot
> >   EFI stub: Booting Linux Kernel...
> >   EFI stub: EFI_RNG_PROTOCOL unavailable
> >   EFI stub: Generating empty DTB
> >   EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
> >   EFI stub: Exiting boot services...
> >   [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x411fd070]
> >
> > Changes since v4:
> > - incorporate review feedback from Daniel regarding whitespace and other
> >   minor style deviations
> >
> > Changes since v3:
> > - drop a couple of patches that have been merged independently in the
> >   meantime
> > - update patch #1 to read the PE image header offset from the file
> >   instead of using the harcoded offset
> > - add acks from Heinrich and Ilias
> >
> > Changes since v2:
> > - incorporate some ancient feedback from Daniel that I never saw until
> >   today. (this is why I am sending two versions of the same series on
> >   the same day - apologies for the spam)
> >
> > [0] The initrd= command line loader can only access files that reside on
> > the same volume as the loaded image, which means GRUB would have to
> > present this volume abstraction in order to serve the initrd file.
> >
> > Cc: Daniel Kiper <daniel.kiper@oracle.com>
> > Cc: Leif Lindholm <quic_llindhol@quicinc.com>
> > Cc: Nikita Ermakov <arei@altlinux.org>
> > Cc: Atish Patra <atishp@atishpatra.org>
> > Cc: Huacai Chen <chenhuacai@loongson.cn>
> > Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > Cc: dann frazier <dann.frazier@canonical.com>
> > Cc: Julian Andres Klode <julian.klode@canonical.com>
> > Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> >
> > Ard Biesheuvel (6):
> >   efi: move MS-DOS stub out of generic PE header definition
> >   linux/arm: unify ARM/arm64 vs Xen PE/COFF header handling
> >   linux/arm: account for COFF headers appearing at unexpected offsets
> >   efi/efinet: Don't close connections at fini_hw() time
> >   efi: implement LoadFile2 initrd loading protocol for Linux
> >   linux: ignore FDT unless we need to modify it
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for all patches...
>

Thanks

> Though one comment. Probably I would pull stdbool.h into include/grub/types.h
> in the patch #5. If I do not hear any objections I will do that for you before
> merging the patches.
>

Sure

> Thank you for doing this work guys! And sorry it took so long to review
> all these patches...
>

No worries

