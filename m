Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJecm-0008Tx-Lt
	for mharc-grub-devel@gnu.org; Fri, 27 Aug 2021 12:22:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41492)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1mJeck-0008TZ-JM
 for grub-devel@gnu.org; Fri, 27 Aug 2021 12:22:34 -0400
Received: from mail-yb1-xb34.google.com ([2607:f8b0:4864:20::b34]:38424)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1mJecf-0004cc-MS
 for grub-devel@gnu.org; Fri, 27 Aug 2021 12:22:33 -0400
Received: by mail-yb1-xb34.google.com with SMTP id e129so13542583yba.5
 for <grub-devel@gnu.org>; Fri, 27 Aug 2021 09:22:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atishpatra.org; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=+enhCjxbhlcxSNCFVFSIJMris4gocpMongrN78RGUq4=;
 b=P8QV1iETJHebLDIvRnT2k4X9H/JgTXyHEzbZVboCLg7lmWp21QoIoRr8xHJewBeckI
 rXm8PBVRBQJC+U0A5qD6AHTYAUG5lUka1uuBEw81FEKNB83WEf1qHn6snLgar5JGsdbR
 fABrZ3FTq/uixElzTYUqO2mUSegZqcIcDJY9k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=+enhCjxbhlcxSNCFVFSIJMris4gocpMongrN78RGUq4=;
 b=lqLFvuQXiedM3iwILEb78/5dhuDb9Vf8l7NBxlmQK3kHNkunYkyX/yZsweNAYIGZeN
 fdEBLnwEx8QEC7fBy1V8QTBGt4xafpyM25RxAYNvSj4Rqo02R+7TVzAM9ZTtyQIALKiT
 kBfk22jZ1zjV4X7ur1bmMlNuOySZWy2buZrdwG6ooDqRhNYBdh07eNW5412fc3B1wrTw
 7P/+JfqicudBZj9psiZUNupLskbaZAZ+MhpQTDxOh+93K90ADvihqksEooI5usKQulLy
 OTE/M5C93SddO9iDkOBtn7MQAIA3IDKE6EXEyJH3motrgHLQiOR0CKVkoX91wLKzLJpY
 9Llg==
X-Gm-Message-State: AOAM533kiDFARH420c856rNJgOhtUIkresfo64g1Zs4L8G5SXwwDToKK
 J1unQ50XjYcRvknqsRSUJAlr82cpw9t9wZApgmWn7LH3GyGt
X-Google-Smtp-Source: ABdhPJyH0YNLIVwHliMP2Jjmn3yExhDxytioeGcHUblBhiA3wYJIs8OpAL7YxKCVkbjZv38rgSRytispzjYnW5JkaZg=
X-Received: by 2002:a25:7005:: with SMTP id l5mr6532102ybc.288.1630081345717; 
 Fri, 27 Aug 2021 09:22:25 -0700 (PDT)
MIME-Version: 1.0
References: <20210602211235.377366-1-arei@altlinux.org>
In-Reply-To: <20210602211235.377366-1-arei@altlinux.org>
From: Atish Patra <atishp@atishpatra.org>
Date: Fri, 27 Aug 2021 09:22:15 -0700
Message-ID: <CAOnJCU+SPskjrvrypSMe6A9wRCuZEtDTy86D1WwY=+2xXvrQmg@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Wei Fu <tekkamanninja@gmail.com>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Daniel Kiper <dkiper@net-space.pl>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Leif Lindholm <leif.lindholm@linaro.org>, Nikita Ermakov <arei@altlinux.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b34;
 envelope-from=atishp@atishpatra.org; helo=mail-yb1-xb34.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 27 Aug 2021 16:22:34 -0000

On Wed, Jun 2, 2021 at 2:13 PM Nikita Ermakov <arei@altlinux.org> wrote:
>
> Hello,
>
> This is the second version of the patch series. The patch series is almost the
> same as the previous one except that the Heinrich's suggestions were
> implemented.
>
> This series contains patches to add support for LoadFile2 protocol to load
> initrd on EFI systems. Also it contains patches to load Linux kernel with EFI
> stub on riscv platforms and unites arm and riscv codes together into common
> loader code for EFI systems.

+ Wei Fu who tested this series on Beagleboard.

According to Wei we do another patch to add a boot-hartid entry in the
chosen node if DTB is
loaded from grub instead of U-Boot [1].

[1] https://github.com/tekkamanninja/grub/commit/99c5dc1ba897e506f185eb19d4dadc6d41937214
>
> Ard Biesheuvel (3):
>   efi: add definition of LoadFile2 protocol
>   efi: implemented LoadFile2 initrd loading protocol for Linux
>   linux: ignore FDT unless we need to modify it
>
> Atish Patra (3):
>   loader: Move arm64 linux loader to common code
>   RISC-V: Update image header
>   RISC-V: Use common linux loader
>
> Nikita Ermakov (1):
>   loader: drop argv[] argument in grub_initrd_load()
>
>  grub-core/Makefile.core.def               |   8 +-
>  grub-core/commands/efi/lsefi.c            |   1 +
>  grub-core/loader/arm/linux.c              |   2 +-
>  grub-core/loader/efi/fdt.c                |   7 +-
>  grub-core/loader/{arm64 => efi}/linux.c   | 143 +++++++++++++++++++---
>  grub-core/loader/i386/linux.c             |   2 +-
>  grub-core/loader/i386/pc/linux.c          |   2 +-
>  grub-core/loader/i386/xen.c               |   3 +-
>  grub-core/loader/ia64/efi/linux.c         |   2 +-
>  grub-core/loader/linux.c                  |   4 +-
>  grub-core/loader/mips/linux.c             |   2 +-
>  grub-core/loader/powerpc/ieee1275/linux.c |   2 +-
>  grub-core/loader/riscv/linux.c            |  59 ---------
>  grub-core/loader/sparc64/ieee1275/linux.c |   2 +-
>  include/grub/arm/linux.h                  |   2 +-
>  include/grub/arm64/linux.h                |   2 +-
>  include/grub/efi/api.h                    |  15 +++
>  include/grub/linux.h                      |   2 +-
>  include/grub/riscv32/linux.h              |  16 +--
>  include/grub/riscv64/linux.h              |  16 +--
>  20 files changed, 185 insertions(+), 107 deletions(-)
>  rename grub-core/loader/{arm64 => efi}/linux.c (72%)
>  delete mode 100644 grub-core/loader/riscv/linux.c
>
> --
> 2.29.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards,
Atish

