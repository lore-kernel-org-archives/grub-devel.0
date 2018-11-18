Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOLaZ-0003vB-38
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53530)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLaV-0003rr-QD
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLSJ-0003CK-FI
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:37 -0500
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:46936)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gOLSJ-0003Bl-9G
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:35 -0500
Received: by mail-ed1-x542.google.com with SMTP id o10so448534edt.13
	for <grub-devel@gnu.org>; Sun, 18 Nov 2018 03:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=SSmZqof+sIqpDfEsOMynhFE2yVogwc1ChJXdr/XuQ2U=;
	b=YqwxhgnKAMlOaitOD1BlI6BQDsbEs4JhYjSjU5ijyOK2+ZJbgfEKhX8G+zvGyou+JD
	6okj2N6fQcsr480SNhNST0PmoX8R95AoEsbNtyXVJR4Onz71DBwgZe0kzwUtmORf2AsJ
	egslgtL2QVe9PP/smGwR9oUB2QK6vOQdyxgGppJhXBrmrfTHbmw2YlpiQ6byydIT6cXL
	mVcj6Kl3hB3Xj45DTPmAhD8o2GCu9+r7+OcSfMoyMIJCSJyJlFovoHbT2qg5VkMTzO1t
	IyUl1C+CSGIoie4+o9ZzNJ8IuK2u8ZxIpLeKgPLVDX558t/F/rHe982mABv9QR/WJup6
	8vuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=SSmZqof+sIqpDfEsOMynhFE2yVogwc1ChJXdr/XuQ2U=;
	b=WhzPKEg8fBfB8P/xeeunvw2t1Uc7NXAdihuO0EPQUTDc8U6aVP/OMSZoR2o1jJb1kX
	xJ04WSvOvkhXYxoGyrJIVCIJScA1t7gQStfttE+ClRwaEicBCsq9WaFETulfXuYLjLRg
	jVp6KVQupyVKqUsU01GtKCB5da5dmU+ifx5urkHL/hswbbIIVS70NifEF2hKwdaJqIHm
	SLxGExIvbwGCHH6os7miWI0ERaZvZW+1G4obCUGVO/m+fnS/OOHmJhXmy/tQ4VwMG1eq
	eoCqZr+Nqv4U4VghO/tWJdNiiOvIasO4fHGDFPe7/pzOdf7hs+jChEHsTqjP2LHGkpYD
	UfKg==
X-Gm-Message-State: AGRZ1gIqv+8liJuM8//7f2G9SlwVV5JAhbArgOkaqvQKp0tCEkhROefO
	fdc8nE6t8gNv7d2vxZRneTXoF7TZLxCDjvsJSNc=
X-Google-Smtp-Source: AJdET5fAVx+QSj5yIkWU8uzHGlZTyr9LZvrS17kLcRXIxvmZdTzrmUHVU2vwoHprHEpwgc3hhlsux7bV2D8G1PiUOwA=
X-Received: by 2002:a17:906:518b:: with SMTP id
	y11-v6mr13691579ejk.184.1542541294177; 
	Sun, 18 Nov 2018 03:41:34 -0800 (PST)
MIME-Version: 1.0
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-10-agraf@suse.de>
In-Reply-To: <20181114172739.51640-10-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Sun, 18 Nov 2018 19:41:22 +0800
Message-ID: <CAEUhbmUkkG7poJ5jJO=M-sA3Ga2dRikKiLjtEmgWxFmikVZM1Q@mail.gmail.com>
Subject: Re: [PATCH v3 09/10] RISC-V: Add to build system
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	pjones@redhat.com, paul.walmsley@sifive.com,
	David Abdurachmanov <david.abdurachmanov@gmail.com>, 
	atish.patra@wdc.com, schwab@suse.de, mchang@suse.com, 
	Alistair.Francis@wdc.com, Lukas Auer <lukas.auer@aisec.fraunhofer.de>, 
	greentime@andestech.com, rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Sun, 18 Nov 2018 11:50:04 -0000

Hi Alex,

On Thu, Nov 15, 2018 at 1:27 AM Alexander Graf <agraf@suse.de> wrote:
>
> This patch adds support for RISC-V to the grub build system. With this
> patch, I can successfully build grub on RISC-V as a UEFI application.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
>
> ---
>
> v2 -> v3:
>
>   - Fix riscv32 target
> ---
>  configure.ac                 | 28 ++++++++++++++++++++++++++--
>  gentpl.py                    | 11 +++++++----
>  grub-core/Makefile.am        | 12 ++++++++++++
>  grub-core/Makefile.core.def  | 29 +++++++++++++++++++++++++++++
>  grub-core/commands/file.c    | 14 +++++++++++++-
>  grub-core/kern/compiler-rt.c |  6 ++++--
>  grub-core/kern/efi/mm.c      |  2 +-
>  grub-core/kern/emu/cache.c   |  6 ++++++
>  grub-core/kern/emu/cache_s.S |  1 +
>  grub-core/kern/emu/lite.c    |  2 ++
>  grub-core/lib/efi/halt.c     |  3 ++-
>  grub-core/lib/setjmp.S       |  2 ++
>  include/grub/compiler-rt.h   | 12 ++++++++----
>  include/grub/efi/api.h       |  3 ++-
>  include/grub/efi/efi.h       |  2 +-
>  include/grub/misc.h          |  3 ++-
>  include/grub/util/install.h  |  2 ++
>  util/grub-install-common.c   |  2 ++
>  util/grub-install.c          | 28 ++++++++++++++++++++++++++++
>  util/grub-mknetdir.c         |  4 +++-
>  util/grub-mkrescue.c         | 16 +++++++++++++++-
>  util/mkimage.c               | 32 ++++++++++++++++++++++++++++++++
>  22 files changed, 200 insertions(+), 20 deletions(-)
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested-by: Bin Meng <bmeng.cn@gmail.com>

But please see one comment below:

> diff --git a/configure.ac b/configure.ac
> index 5e63c4af3..2cc2ffb2c 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -104,6 +104,12 @@ case "$target_cpu" in
>    aarch64*)
>                 target_cpu=arm64
>                 ;;
> +  riscv32*)
> +               target_cpu=riscv32
> +               ;;
> +  riscv64*)
> +               target_cpu=riscv64
> +               ;;
>  esac
>
>  # Specify the platform (such as firmware).
> @@ -127,6 +133,8 @@ if test "x$with_platform" = x; then
>      ia64-*) platform=efi ;;
>      arm-*) platform=uboot ;;
>      arm64-*) platform=efi ;;
> +    riscv32-*) platform=efi ;;
> +    riscv64-*) platform=efi ;;
>      *)
>        AC_MSG_WARN([unsupported CPU: "$target_cpu" - only building utilities])
>        platform=none
> @@ -174,6 +182,8 @@ case "$target_cpu"-"$platform" in
>    arm-coreboot) ;;
>    arm-efi) ;;
>    arm64-efi) ;;
> +  riscv32-efi) ;;
> +  riscv64-efi) ;;
>    *-emu) ;;
>    *-none) ;;
>    *) AC_MSG_ERROR([platform "$platform" is not supported for target CPU "$target_cpu"]) ;;
> @@ -826,6 +836,16 @@ if test x"$platform" != xemu ; then
>         AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>                          [grub_cv_target_cc_soft_float="-mgeneral-regs-only"], [])
>      fi
> +    if test "x$target_cpu" = xriscv32; then
> +       CFLAGS="$TARGET_CFLAGS -march=rv32imac -mabi=ilp32 -Werror"
> +       AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> +                        [grub_cv_target_cc_soft_float="-march=rv32imac -mabi=ilp32"], [])
> +    fi
> +    if test "x$target_cpu" = xriscv64; then
> +       CFLAGS="$TARGET_CFLAGS -march=rv64imac -mabi=lp64 -Werror"
> +       AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> +                        [grub_cv_target_cc_soft_float="-march=rv64imac -mabi=lp64"], [])
> +    fi
>      if test "x$target_cpu" = xia64; then
>         CFLAGS="$TARGET_CFLAGS -mno-inline-float-divide -mno-inline-sqrt -Werror"
>         AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> @@ -1141,7 +1161,7 @@ AC_SUBST(TARGET_LDFLAGS_OLDMAGIC)
>
>  LDFLAGS="$TARGET_LDFLAGS"
>
> -if test "$target_cpu" = x86_64 || test "$target_cpu" = sparc64 ; then
> +if test "$target_cpu" = x86_64 || test "$target_cpu" = sparc64 || test "$target_cpu" = riscv64 ; then
>    # Use large model to support 4G memory
>    AC_CACHE_CHECK([whether option -mcmodel=large works], grub_cv_cc_mcmodel, [
>      CFLAGS="$TARGET_CFLAGS -mcmodel=large"
> @@ -1151,7 +1171,7 @@ if test "$target_cpu" = x86_64 || test "$target_cpu" = sparc64 ; then
>    ])
>    if test "x$grub_cv_cc_mcmodel" = xyes; then
>      TARGET_CFLAGS="$TARGET_CFLAGS -mcmodel=large"
> -  elif test "$target_cpu" = sparc64; then
> +  elif test "$target_cpu" = sparc64 || test "$target_cpu" = riscv64; then
>      TARGET_CFLAGS="$TARGET_CFLAGS -mcmodel=medany"

The patch does not indicate the code model explicitly for riscv32.
It's better we pass the -mcmodel=medlow (suitable for riscv32) to the
compiler in case the compiler is configured with a different code
model by default.

>    fi
>  fi

[snip]

Regards,
Bin

