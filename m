Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jSxTG-0004ad-4N
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 02:42:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58648)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <ardb@kernel.org>) id 1jSx3d-0002al-GF
 for grub-devel@gnu.org; Mon, 27 Apr 2020 02:15:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <ardb@kernel.org>) id 1jSx3c-0002sQ-K6
 for grub-devel@gnu.org; Mon, 27 Apr 2020 02:15:57 -0400
Received: from mail.kernel.org ([198.145.29.99]:54876)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1jSx3c-0002lZ-1o
 for grub-devel@gnu.org; Mon, 27 Apr 2020 02:15:56 -0400
Received: from mail-il1-f174.google.com (mail-il1-f174.google.com
 [209.85.166.174])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mail.kernel.org (Postfix) with ESMTPSA id 8B8A221775
 for <grub-devel@gnu.org>; Mon, 27 Apr 2020 06:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=default; t=1587968153;
 bh=H+NpUQY3fAYwkE/1qDjztch1zPJUgrWNRS1wJ+y/Plg=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=FfifVRrgaJDuCkXdx8HdO9EhRHY7YkF1YbUe31i8t/ZnZbpsTPx/EZi6W6/J0HoF0
 2qZTUNnOTWPqa7UHfwe6LY9eJgTVKC0v8A43XQT5XJxj3VVU7rXHcQWYnVrVgjB/9i
 OgcbPKcmk8JG8Ts5b9I8OyYJldt5TlfgQ704yc84=
Received: by mail-il1-f174.google.com with SMTP id q10so15613685ile.0
 for <grub-devel@gnu.org>; Sun, 26 Apr 2020 23:15:53 -0700 (PDT)
X-Gm-Message-State: AGi0PuYY4Uau5Q8GnZtDywi53C2UHfI5Nbcc9+X7TJIpvW+ImDIfZu9b
 iRknyHC/kgrf6+SkoLZApI8G5/GF+ohhgMXuJas=
X-Google-Smtp-Source: APiQypJpJlUBjEmKp58rjCn7ZaAPsHgXdOTzKEPb7uM6b62VAG2Tz1gxVO8FGGvuZwqSlHN8DVESrC/sfe6Oc8K+kmc=
X-Received: by 2002:a92:405:: with SMTP id 5mr18912848ile.279.1587968152900;
 Sun, 26 Apr 2020 23:15:52 -0700 (PDT)
MIME-Version: 1.0
References: <20200426194007.382925-1-atish.patra@wdc.com>
In-Reply-To: <20200426194007.382925-1-atish.patra@wdc.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 27 Apr 2020 08:15:41 +0200
X-Gmail-Original-Message-ID: <CAMj1kXHbK0FDgGM_krd9evY8AgyuOTuToyiiSj_EfrP3t4Nqtg@mail.gmail.com>
Message-ID: <CAMj1kXHbK0FDgGM_krd9evY8AgyuOTuToyiiSj_EfrP3t4Nqtg@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
To: Atish Patra <atish.patra@wdc.com>
Cc: grub-devel@gnu.org, David Abdurachmanov <david.abdurachmanov@sifive.com>, 
 Leif Lindholm <leif@nuviainc.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexander Graf <agraf@csgraf.de>, 
 Daniel Kiper <dkiper@net-space.pl>, Chester Lin <clin@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=198.145.29.99; envelope-from=ardb@kernel.org;
 helo=mail.kernel.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/27 02:15:53
X-ACL-Warn: Detected OS   = Linux 3.11 and newer
X-Received-From: 198.145.29.99
X-Mailman-Approved-At: Mon, 27 Apr 2020 02:42:25 -0400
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
X-List-Received-Date: Mon, 27 Apr 2020 06:15:58 -0000

On Sun, 26 Apr 2020 at 21:40, Atish Patra <atish.patra@wdc.com> wrote:
>
> This series adds grub loader support for RISC-V Linux. Thanks to the awesome
> initial RISC-V support added by Alex, we just needed a loader for RISC-V to
> load and execute Linux using UEFI protocol.
>
> Fortunately, ARM64 Linux loader is written in an architecture agnostic manner
> so thatgeneric RISC-V can easily reuse the loader code. Thus, the first patch
> just moves the ARM64 code to common code. I have compile tested for
> ARM64/ARM32. Even though it doesn't introduce any functional change
> for ARM/ARM64, any real testing will be helpful.
>

May I suggest that we not blindly adopt the ARM code here, but
instead, use the new initrd loading protocol that removes the need for
GRUB to modify or even know about the device tree at all?

The resulting code could serve as a legacy-free 'generic' EFI target,
that could work on all architectures, including x86, provided that the
kernel you are booting is recent enough (and that issue will solve
itself over time)


> I have tested this series for RISC-V on both Qemu and HiFive Unleashed.
> Here are the dependencies of other opensource projects.
>
> 1. OpenSBI v0.7
> 2. U-boot master (Head: a5f9b8a8b592 Merge https://gitlab.denx.de/u-boot/custodians/u-boot-riscv)
> 3. Linux kernel (efi-next + top 4 RISC-V patches from riscv-efi-for-v5.8)
>    Linux kernel tree can be found here as well.
>    https://github.com/atishp04/linux/pull/new/uefi_riscv_pr
>
>
> Atish Patra (3):
> loader: Move arm64 linux loader to common code
> RISC-V: Update image header
> RISC-V: Use common linux loader
>
> grub-core/Makefile.core.def             |  8 ++--
> grub-core/loader/{arm64 => efi}/linux.c |  2 +-
> grub-core/loader/riscv/linux.c          | 59 -------------------------
> include/grub/arm/linux.h                |  2 +-
> include/grub/arm64/linux.h              |  2 +-
> include/grub/riscv32/linux.h            | 16 ++++---
> include/grub/riscv64/linux.h            | 16 ++++---
> 7 files changed, 25 insertions(+), 80 deletions(-)
> rename grub-core/loader/{arm64 => efi}/linux.c (99%)
> delete mode 100644 grub-core/loader/riscv/linux.c
>
> --
> 2.25.1
>

