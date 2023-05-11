Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxEpw-0000uv-UW
	for mharc-grub-devel@gnu.org; Thu, 11 May 2023 18:32:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pxEpt-0000uk-Tl
 for grub-devel@gnu.org; Thu, 11 May 2023 18:32:33 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pxEpl-00053e-CS
 for grub-devel@gnu.org; Thu, 11 May 2023 18:32:33 -0400
Received: by mail-vk1-xa36.google.com with SMTP id
 71dfb90a1353d-44fc1a7d5d0so3286236e0c.2
 for <grub-devel@gnu.org>; Thu, 11 May 2023 15:32:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1683844339; x=1686436339;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=OWwWmsXGzmWRxgoGytcugClP+Nu8VFo0aEGVhyjzICI=;
 b=p7o0pj7eqvijGqF9u6+54HHvWugSKgSChRUSwClwUCTBgie3yKN+PYY/IqNDp+5U9r
 JI3DKpjR3SGNuGgc0/buknvG3kmn7Othsvd42E9EfReFIvLK+B/zVEa47csBCVaEb+/r
 za7UpaWG0wLGdSxyp+N6jab9JiyTcY6c3nemfU9VKFRHtb2Uy91lzXR2kDcKPvsicCSS
 SvSkEYCArg8Q6kZOwLx2AcuSvvQc5p1kPA0tGj6yqVfcJLdQoNry8CFcNORZVZDXLv0m
 WknWLtbzXYxKlJNjcONuodlH8HLkcs9tp/dvkGoIj6lVd67OMHdDwIcoU1vYhfP3BKjs
 Zu2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1683844339; x=1686436339;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=OWwWmsXGzmWRxgoGytcugClP+Nu8VFo0aEGVhyjzICI=;
 b=JuRjvVAdW65ewo7tpUz7n0jq6im+04B7AKwnK7r189Iu3IOYHU86B9v+7jiViaEj3j
 r8f9HqNPJMZ73hLdUqP4y7gUCvk/1A8p7HSYGGWtYmuUCWRatGJ/LmuKpqnGgkkVDf00
 aALmdAIE6aWRk6EgTZxcab7y7XF7RWuOhfExh0KDNoNF7Hn09Bl/mOE5PC7mF4RxZWy9
 9kGr5m+NgItwtZR1oc6JbhWwL6jFJ6ttVxmRG+gCorwzdZ4OQ1LyaD6Fbq0vFUgtbvLG
 uGbVbL75ljcEZIC407jGnfDkUF4pijP/Mo/IwNub7cB5igw3LwM4w86a59VwUFKdYVrL
 xFuw==
X-Gm-Message-State: AC+VfDyJcvrf/GS6OumoAMF6QFeA+boCNYjV2fjEuAbf4QRAaFn9pH17
 cuQA+y0QnPCtQjm5mTVHEOcar3LwsD+DhrtiMjU8f3Q1grmI1w==
X-Google-Smtp-Source: ACHHUZ4Ni1YCUl3LiUdKbZXssMLvk0TAf8qP3qZXObJMKBdIvFxt1gc8/uhWjAu17ykKqz7zfG8F+Ryj9KiCT7fnUA0=
X-Received: by 2002:a1f:c8c3:0:b0:44f:b9a8:be0a with SMTP id
 y186-20020a1fc8c3000000b0044fb9a8be0amr7827532vkf.7.1683844338223; Thu, 11
 May 2023 15:32:18 -0700 (PDT)
MIME-Version: 1.0
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
In-Reply-To: <20230511120640.3518732-2-ardb@kernel.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 May 2023 00:31:55 +0200
Message-ID: <CAEaD8JMZo_zsmzU91hRX-DhqUBWFg2mTS2x3qh=TY9-R5aYTfg@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] ia64: Remove support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000a30f0005fb728fef"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 11 May 2023 22:32:34 -0000

--000000000000a30f0005fb728fef
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I still have my itanium in the closet and check newer versions of GRUB with
it

Le jeu. 11 mai 2023, 14:07, Ard Biesheuvel <ardb@kernel.org> a =C3=A9crit :

> Itanium IA-64 support is obsolete, and implements its own flavor of EFI
> boot that deviates from other architectures. Given that IA64 is unused
> and unmaintained, it makes no sense to pretend that the EFI changes we
> are making are tested or supported on IA64, so let's just get rid of it.
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>  .travis.yml                       |   7 +-
>  Makefile.util.def                 |   1 -
>  configure.ac                      |   8 -
>  docs/grub-dev.texi                |   2 +-
>  docs/grub.texi                    |   2 +-
>  gentpl.py                         |   6 +-
>  grub-core/Makefile.am             |   6 -
>  grub-core/Makefile.core.def       |  15 -
>  grub-core/commands/file.c         |  33 --
>  grub-core/kern/dl.c               |  12 -
>  grub-core/kern/emu/cache.c        |   4 +-
>  grub-core/kern/emu/cache_s.S      |   2 +-
>  grub-core/kern/emu/lite.c         |   3 -
>  grub-core/kern/ia64/cache.c       |  35 --
>  grub-core/kern/ia64/dl.c          | 150 -----
>  grub-core/kern/ia64/dl_helper.c   | 241 --------
>  grub-core/kern/ia64/efi/init.c    |  80 ---
>  grub-core/kern/ia64/efi/startup.S |  44 --
>  grub-core/kern/misc.c             |   2 +-
>  grub-core/lib/efi/halt.c          |   2 +-
>  grub-core/lib/ia64/longjmp.S      | 162 ------
>  grub-core/lib/ia64/setjmp.S       | 177 ------
>  grub-core/lib/setjmp.S            |   3 -
>  grub-core/loader/ia64/efi/linux.c | 607 --------------------
>  include/grub/cache.h              |   2 +-
>  include/grub/dl.h                 |  12 +-
>  include/grub/efi/pe32.h           |   2 -
>  include/grub/elf.h                | 109 ----
>  include/grub/ia64/efi/memory.h    |   6 -
>  include/grub/ia64/efi/time.h      |  23 -
>  include/grub/ia64/kernel.h        |  25 -
>  include/grub/ia64/reloc.h         |  44 --
>  include/grub/ia64/setjmp.h        |  28 -
>  include/grub/ia64/time.h          |  28 -
>  include/grub/ia64/types.h         |  32 --
>  include/grub/misc.h               |   2 +-
>  include/grub/util/install.h       |   1 -
>  include/grub/util/mkimage.h       |   2 -
>  tests/core_compress_test.in       |   2 +-
>  util/grub-install-common.c        |   1 -
>  util/grub-install.c               |  16 -
>  util/grub-mkimage.c               |   1 -
>  util/grub-mkimagexx.c             | 175 +-----
>  util/grub-mknetdir.c              |   1 -
>  util/grub-mkrescue.c              |   7 -
>  util/grub-module-verifier.c       |  22 -
>  util/mkimage.c                    |  17 -
>  47 files changed, 16 insertions(+), 2146 deletions(-)
>
> diff --git a/.travis.yml b/.travis.yml
> index 4bd05a30a27ad15c..7bea51b2f0c4da89 100644
> --- a/.travis.yml
> +++ b/.travis.yml
> @@ -23,7 +23,7 @@ addons:
>  env:
>    global:
>      # Include all cross toolchain paths, so we can just call them later
> down.
> -    -
> PATH=3D/tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin:/tmp/cross/gcc-8=
.1.0-nolibc/aarch64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/arm-linux-gnueabi=
/bin:/tmp/cross/gcc-8.1.0-nolibc/ia64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc=
/mips64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/powerpc64-linux/bin:/tmp/cros=
s/gcc-8.1.0-nolibc/riscv32-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv64-li=
nux/bin:/tmp/cross/gcc-8.1.0-nolibc/sparc64-linux/bin
> +    -
> PATH=3D/tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin:/tmp/cross/gcc-8=
.1.0-nolibc/aarch64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/arm-linux-gnueabi=
/bin:/tmp/cross/gcc-8.1.0-nolibc/mips64-linux/bin:/tmp/cross/gcc-8.1.0-noli=
bc/powerpc64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv32-linux/bin:/tmp/c=
ross/gcc-8.1.0-nolibc/riscv64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/sparc64=
-linux/bin
>
>  before_script:
>    # Install necessary toolchains based on $CROSS_TARGETS variable.
> @@ -44,7 +44,6 @@ script:
>        arch=3D${target%-*};
>        [ "$arch" =3D "arm64" ] && arch=3Daarch64-linux;
>        [ "$arch" =3D "arm" ] && arch=3Darm-linux-gnueabi;
> -      [ "$arch" =3D "ia64" ] && arch=3Dia64-linux;
>        [ "$arch" =3D "mipsel" ] && arch=3Dmips64-linux;
>        [ "$arch" =3D "powerpc" ] && arch=3Dpowerpc64-linux;
>        [ "$arch" =3D "riscv32" ] && arch=3Driscv32-linux;
> @@ -83,10 +82,6 @@ matrix:
>        env:
>          - GRUB_TARGETS=3D"sparc64-ieee1275"
>          - CROSS_TARGETS=3D"sparc64-linux"
> -    - name: "ia64"
> -      env:
> -        - GRUB_TARGETS=3D"ia64-efi"
> -        - CROSS_TARGETS=3D"ia64-linux"
>      - name: "mips"
>        env:
>          - GRUB_TARGETS=3D"mips-arc mipsel-arc mipsel-qemu_mips
> mips-qemu_mips"
> diff --git a/Makefile.util.def b/Makefile.util.def
> index beaef1168f0d09b0..ae9e628e5c85b751 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -160,7 +160,6 @@ library =3D {
>    common =3D grub-core/io/gzio.c;
>    common =3D grub-core/io/xzio.c;
>    common =3D grub-core/io/lzopio.c;
> -  common =3D grub-core/kern/ia64/dl_helper.c;
>    common =3D grub-core/kern/arm/dl_helper.c;
>    common =3D grub-core/kern/arm64/dl_helper.c;
>    common =3D grub-core/lib/minilzo/minilzo.c;
> diff --git a/configure.ac b/configure.ac
> index ca42ff8f73182511..789e5658e4d9ab9e 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -141,7 +141,6 @@ if test "x$with_platform" =3D x; then
>      sparc64-*) platform=3Dieee1275 ;;
>      mipsel-*) platform=3Dloongson ;;
>      mips-*) platform=3Darc ;;
> -    ia64-*) platform=3Defi ;;
>      arm-*) platform=3Duboot ;;
>      arm64-*) platform=3Defi ;;
>      riscv32-*) platform=3Defi ;;
> @@ -180,7 +179,6 @@ case "$target_cpu"-"$platform" in
>    i386-qemu) ;;
>    powerpc-ieee1275) ;;
>    sparc64-ieee1275) ;;
> -  ia64-efi) ;;
>    mips-qemu_mips) ;;
>    mips-qemu-mips) platform=3Dqemu_mips;;
>    mips-arc) ;;
> @@ -890,11 +888,6 @@ if test x"$platform" !=3D xemu ; then
>         AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>
>  [grub_cv_target_cc_soft_float=3D"-march=3Drv64imac_zicsr_zifencei
> -mabi=3Dlp64"], [])
>      fi
> -    if test "x$target_cpu" =3D xia64; then
> -       CFLAGS=3D"$TARGET_CFLAGS -mno-inline-float-divide -mno-inline-sqr=
t
> -Werror"
> -       AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> -
> [grub_cv_target_cc_soft_float=3D"-mno-inline-float-divide -mno-inline-sqr=
t"],
> [])
> -    fi
>      if test "x$target_cpu" =3D xsh4; then
>         CFLAGS=3D"$TARGET_CFLAGS -m4-nofpu -Werror"
>         AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> @@ -1997,7 +1990,6 @@ AM_CONDITIONAL([COND_arm_coreboot], [test
> x$target_cpu =3D xarm -a x$platform =3D xc
>  AM_CONDITIONAL([COND_arm_efi], [test x$target_cpu =3D xarm -a x$platform=
 =3D
> xefi])
>  AM_CONDITIONAL([COND_arm64], [test x$target_cpu =3D xarm64 ])
>  AM_CONDITIONAL([COND_arm64_efi], [test x$target_cpu =3D xarm64 -a
> x$platform =3D xefi])
> -AM_CONDITIONAL([COND_ia64_efi], [test x$target_cpu =3D xia64 -a x$platfo=
rm
> =3D xefi])
>  AM_CONDITIONAL([COND_i386_pc], [test x$target_cpu =3D xi386 -a x$platfor=
m =3D
> xpc])
>  AM_CONDITIONAL([COND_i386_efi], [test x$target_cpu =3D xi386 -a x$platfo=
rm
> =3D xefi])
>  AM_CONDITIONAL([COND_i386_qemu], [test x$target_cpu =3D xi386 -a x$platf=
orm
> =3D xqemu])
> diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> index 31eb99ea29943c39..ab68676b03814cfc 100644
> --- a/docs/grub-dev.texi
> +++ b/docs/grub-dev.texi
> @@ -753,7 +753,7 @@ ones (sorry that this list is duplicated):
>  GRUB_PLATFORMS =3D [ "emu", "i386_pc", "i386_efi", "i386_qemu",
> "i386_coreboot",
>                     "i386_multiboot", "i386_ieee1275", "x86_64_efi",
>                     "mips_loongson", "sparc64_ieee1275",
> -                   "powerpc_ieee1275", "mips_arc", "ia64_efi",
> +                   "powerpc_ieee1275", "mips_arc",
>                     "mips_qemu_mips", "s390_mainframe" ]
>  @end example
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index a3e9ce2d1ac7e780..c0b7f832f79f7c16 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -6848,7 +6848,7 @@ X86 support is summarised in the following table.
> ``Yes'' means that the kernel
>  @item Requires ACPI
>  @end enumerate
>
> -PowerPC, IA64 and Sparc64 ports support only Linux. MIPS port supports
> Linux
> +PowerPC and Sparc64 ports support only Linux. MIPS port supports Linux
>  and multiboot2.
>
>  @section Boot tests
> diff --git a/gentpl.py b/gentpl.py
> index 88abe5b0a119321c..2b5ead8afad95cd7 100644
> --- a/gentpl.py
> +++ b/gentpl.py
> @@ -30,7 +30,7 @@ GRUB_PLATFORMS =3D [ "emu", "i386_pc", "i386_efi",
> "i386_qemu", "i386_coreboot",
>                     "i386_multiboot", "i386_ieee1275", "x86_64_efi",
>                     "i386_xen", "x86_64_xen", "i386_xen_pvh",
>                     "mips_loongson", "sparc64_ieee1275",
> -                   "powerpc_ieee1275", "mips_arc", "ia64_efi",
> +                   "powerpc_ieee1275", "mips_arc",
>                     "mips_qemu_mips", "arm_uboot", "arm_efi", "arm64_efi"=
,
>                     "arm_coreboot", "riscv32_efi", "riscv64_efi" ]
>
> @@ -51,7 +51,7 @@ GROUPS["riscv32"]  =3D [ "riscv32_efi" ]
>  GROUPS["riscv64"]  =3D [ "riscv64_efi" ]
>
>  # Groups based on firmware
> -GROUPS["efi"]  =3D [ "i386_efi", "x86_64_efi", "ia64_efi", "arm_efi",
> "arm64_efi",
> +GROUPS["efi"]  =3D [ "i386_efi", "x86_64_efi", "arm_efi", "arm64_efi",
>                    "riscv32_efi", "riscv64_efi" ]
>  GROUPS["ieee1275"]   =3D [ "i386_ieee1275", "sparc64_ieee1275",
> "powerpc_ieee1275" ]
>  GROUPS["uboot"] =3D [ "arm_uboot" ]
> @@ -83,7 +83,7 @@ GROUPS["fdt"] =3D [ "arm64_efi", "arm_uboot", "arm_efi"=
,
> "riscv32_efi", "riscv64_e
>
>  # Needs software helpers for division
>  # Must match GRUB_DIVISION_IN_SOFTWARE in misc.h
> -GROUPS["softdiv"] =3D GROUPS["arm"] + ["ia64_efi"] + GROUPS["riscv32"]
> +GROUPS["softdiv"] =3D GROUPS["arm"] + GROUPS["riscv32"]
>  GROUPS["no_softdiv"]   =3D GRUB_PLATFORMS[:]
>  for i in GROUPS["softdiv"]: GROUPS["no_softdiv"].remove(i)
>
> diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
> index 80e7a83edf9ba3aa..6feecfdef0db6385 100644
> --- a/grub-core/Makefile.am
> +++ b/grub-core/Makefile.am
> @@ -188,12 +188,6 @@ KERNEL_HEADER_FILES +=3D
> $(top_srcdir)/include/grub/acpi.h
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/i386/pmtimer.h
>  endif
>
> -if COND_ia64_efi
> -KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/efi.h
> -KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/disk.h
> -KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/acpi.h
> -endif
> -
>  if COND_mips
>  KERNEL_HEADER_FILES +=3D $(top_builddir)/include/grub/cpu/kernel.h
>  endif
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 801df7c21de663ec..9194be1d4f796bd7 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -57,10 +57,6 @@ kernel =3D {
>    x86_64_efi_ldflags       =3D '-Wl,-r';
>    x86_64_efi_stripflags    =3D '--strip-unneeded -K start -R .note -R
> .comment -R .note.gnu.gold-version';
>
> -  ia64_efi_cflags =3D '-fshort-wchar -fno-builtin -fpic
> -minline-int-divide-max-throughput';
> -  ia64_efi_ldflags =3D '-Wl,-r';
> -  ia64_efi_stripflags =3D '--strip-unneeded -K start -R .note -R .commen=
t
> -R .note.gnu.gold-version';
> -
>    arm_efi_cflags           =3D '-fshort-wchar';
>    arm_efi_ldflags          =3D '-Wl,-r';
>    arm_efi_stripflags       =3D '--strip-unneeded -K start -R .note -R
> .comment -R .note.gnu.gold-version';
> @@ -252,12 +248,6 @@ kernel =3D {
>    i386_xen_pvh =3D kern/xen/init.c;
>    i386_xen_pvh =3D term/xen/console.c;
>
> -  ia64_efi =3D kern/ia64/efi/startup.S;
> -  ia64_efi =3D kern/ia64/efi/init.c;
> -  ia64_efi =3D kern/ia64/dl.c;
> -  ia64_efi =3D kern/ia64/dl_helper.c;
> -  ia64_efi =3D kern/ia64/cache.c;
> -
>    arm_efi =3D kern/arm/efi/init.c;
>    arm_efi =3D kern/efi/fdt.c;
>
> @@ -837,7 +827,6 @@ module =3D {
>    enable =3D sparc64_ieee1275;
>    enable =3D powerpc_ieee1275;
>    enable =3D mips_arc;
> -  enable =3D ia64_efi;
>    enable =3D arm_efi;
>    enable =3D arm64_efi;
>    enable =3D arm_uboot;
> @@ -1730,8 +1719,6 @@ module =3D {
>    extra_dist =3D lib/x86_64/setjmp.S;
>    extra_dist =3D lib/sparc64/setjmp.S;
>    extra_dist =3D lib/powerpc/setjmp.S;
> -  extra_dist =3D lib/ia64/setjmp.S;
> -  extra_dist =3D lib/ia64/longjmp.S;
>    extra_dist =3D lib/arm/setjmp.S;
>    extra_dist =3D lib/arm64/setjmp.S;
>    extra_dist =3D lib/riscv/setjmp.S;
> @@ -1831,7 +1818,6 @@ module =3D {
>    mips =3D loader/mips/linux.c;
>    powerpc_ieee1275 =3D loader/powerpc/ieee1275/linux.c;
>    sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;
> -  ia64_efi =3D loader/ia64/efi/linux.c;
>    arm_coreboot =3D loader/arm/linux.c;
>    arm_efi =3D loader/efi/linux.c;
>    arm_uboot =3D loader/arm/linux.c;
> @@ -1929,7 +1915,6 @@ module =3D {
>
>    enable =3D x86;
>    enable =3D i386_xen_pvh;
> -  enable =3D ia64_efi;
>    enable =3D arm_efi;
>    enable =3D arm64_efi;
>    enable =3D riscv32_efi;
> diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
> index 7c13e976b505b3bf..574353491296e48a 100644
> --- a/grub-core/commands/file.c
> +++ b/grub-core/commands/file.c
> @@ -52,8 +52,6 @@ static const struct grub_arg_option options[] =3D {
>     N_("Check if FILE is ARM Linux"), 0, 0},
>    {"is-arm64-linux", 0, 0,
>     N_("Check if FILE is ARM64 Linux"), 0, 0},
> -  {"is-ia64-linux", 0, 0,
> -   N_("Check if FILE is IA64 Linux"), 0, 0},
>    {"is-mips-linux", 0, 0,
>     N_("Check if FILE is MIPS Linux"), 0, 0},
>    {"is-mipsel-linux", 0, 0,
> @@ -84,8 +82,6 @@ static const struct grub_arg_option options[] =3D {
>     N_("Check if FILE is i386 EFI file"), 0, 0},
>    {"is-x86_64-efi", 0, 0,
>     N_("Check if FILE is x86_64 EFI file"), 0, 0},
> -  {"is-ia64-efi", 0, 0,
> -   N_("Check if FILE is IA64 EFI file"), 0, 0},
>    {"is-arm64-efi", 0, 0,
>     N_("Check if FILE is ARM64 EFI file"), 0, 0},
>    {"is-arm-efi", 0, 0,
> @@ -116,7 +112,6 @@ enum
>    IS_MULTIBOOT2,
>    IS_ARM_LINUX,
>    IS_ARM64_LINUX,
> -  IS_IA64_LINUX,
>    IS_MIPS_LINUX,
>    IS_MIPSEL_LINUX,
>    IS_SPARC64_LINUX,
> @@ -190,30 +185,6 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc,
> char **args)
>         ret =3D 1;
>         break;
>        }
> -    case IS_IA64_LINUX:
> -      {
> -       Elf64_Ehdr ehdr;
> -
> -       if (grub_file_read (file, &ehdr, sizeof (ehdr)) !=3D sizeof (ehdr=
))
> -         break;
> -
> -       if (ehdr.e_ident[EI_MAG0] !=3D ELFMAG0
> -           || ehdr.e_ident[EI_MAG1] !=3D ELFMAG1
> -           || ehdr.e_ident[EI_MAG2] !=3D ELFMAG2
> -           || ehdr.e_ident[EI_MAG3] !=3D ELFMAG3
> -           || ehdr.e_ident[EI_VERSION] !=3D EV_CURRENT
> -           || ehdr.e_version !=3D EV_CURRENT)
> -         break;
> -
> -       if (ehdr.e_ident[EI_CLASS] !=3D ELFCLASS64
> -           || ehdr.e_ident[EI_DATA] !=3D ELFDATA2LSB
> -           || ehdr.e_machine !=3D grub_cpu_to_le16_compile_time (EM_IA_6=
4))
> -         break;
> -
> -       ret =3D 1;
> -
> -       break;
> -      }
>
>      case IS_SPARC64_LINUX:
>        {
> @@ -623,10 +594,6 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc,
> char **args)
>             && coff_head.machine !=3D
>             grub_cpu_to_le16_compile_time (GRUB_PE32_MACHINE_X86_64))
>           break;
> -       if (type =3D=3D IS_IA_EFI
> -           && coff_head.machine !=3D
> -           grub_cpu_to_le16_compile_time (GRUB_PE32_MACHINE_IA64))
> -         break;
>         if (type =3D=3D IS_ARM64_EFI
>             && coff_head.machine !=3D
>             grub_cpu_to_le16_compile_time (GRUB_PE32_MACHINE_ARM64))
> diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
> index e447fd0fab4e303b..b3009fce4a3cae93 100644
> --- a/grub-core/kern/dl.c
> +++ b/grub-core/kern/dl.c
> @@ -391,18 +391,6 @@ grub_dl_resolve_symbols (grub_dl_t mod, Elf_Ehdr *e)
>         case STT_FUNC:
>           sym->st_value +=3D (Elf_Addr) grub_dl_get_section_addr (mod,
>
> sym->st_shndx);
> -#ifdef __ia64__
> -         {
> -             /* FIXME: free descriptor once it's not used anymore. */
> -             char **desc;
> -             desc =3D grub_malloc (2 * sizeof (char *));
> -             if (!desc)
> -               return grub_errno;
> -             desc[0] =3D (void *) sym->st_value;
> -             desc[1] =3D mod->base;
> -             sym->st_value =3D (grub_addr_t) desc;
> -         }
> -#endif
>           if (bind !=3D STB_LOCAL)
>             if (grub_dl_register_symbol (name, (void *) sym->st_value, 1,
> mod))
>               return grub_errno;
> diff --git a/grub-core/kern/emu/cache.c b/grub-core/kern/emu/cache.c
> index 113682cc42c1d6e8..0fdb763a57bd006a 100644
> --- a/grub-core/kern/emu/cache.c
> +++ b/grub-core/kern/emu/cache.c
> @@ -4,9 +4,7 @@
>
>  #include <grub/cache.h>
>
> -#if defined(__ia64__)
> -#include "../ia64/cache.c"
> -#elif defined (__arm__) || defined (__aarch64__)
> +#if defined (__arm__) || defined (__aarch64__)
>
>  void __clear_cache (void *beg, void *end);
>
> diff --git a/grub-core/kern/emu/cache_s.S b/grub-core/kern/emu/cache_s.S
> index 6885ffd69bde2b59..2ad520474ea28609 100644
> --- a/grub-core/kern/emu/cache_s.S
> +++ b/grub-core/kern/emu/cache_s.S
> @@ -13,7 +13,7 @@
>  #include "../sparc64/cache.S"
>  #elif defined(__powerpc__)
>  #include "../powerpc/cache.S"
> -#elif defined(__ia64__) || defined(__arm__) || defined(__aarch64__) || \
> +#elif defined(__arm__) || defined(__aarch64__) || \
>        defined(__mips__) || defined(__riscv)
>  #else
>  #error "No target cpu type is defined"
> diff --git a/grub-core/kern/emu/lite.c b/grub-core/kern/emu/lite.c
> index b327d4e418841bc1..81baec907669dcd3 100644
> --- a/grub-core/kern/emu/lite.c
> +++ b/grub-core/kern/emu/lite.c
> @@ -15,9 +15,6 @@
>  #include "../mips/dl.c"
>  #elif defined(__powerpc__)
>  #include "../powerpc/dl.c"
> -#elif defined(__ia64__)
> -#include "../ia64/dl_helper.c"
> -#include "../ia64/dl.c"
>  #elif defined(__arm__)
>  #include "../arm/dl_helper.c"
>  #include "../arm/dl.c"
> diff --git a/grub-core/kern/ia64/cache.c b/grub-core/kern/ia64/cache.c
> deleted file mode 100644
> index 13efd308f7158943..0000000000000000
> --- a/grub-core/kern/ia64/cache.c
> +++ /dev/null
> @@ -1,35 +0,0 @@
> -/* init.c - initialize an ia64-based EFI system */
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2008  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#include <grub/types.h>
> -#include <grub/cache.h>
> -
> -void
> -grub_arch_sync_caches (void *address, grub_size_t len)
> -{
> -  /* Cache line length is at least 32.  */
> -  len +=3D (grub_uint64_t)address & 0x1f;
> -  grub_uint64_t a =3D (grub_uint64_t)address & ~0x1f;
> -
> -  /* Flush data.  */
> -  for (len =3D (len + 31) & ~0x1f; len > 0; len -=3D 0x20, a +=3D 0x20)
> -    asm volatile ("fc.i %0" : : "r" (a));
> -  /* Sync and serialize.  Maybe extra.  */
> -  asm volatile (";; sync.i;; srlz.i;;");
> -}
> diff --git a/grub-core/kern/ia64/dl.c b/grub-core/kern/ia64/dl.c
> deleted file mode 100644
> index db59300fea3ceec9..0000000000000000
> --- a/grub-core/kern/ia64/dl.c
> +++ /dev/null
> @@ -1,150 +0,0 @@
> -/* dl.c - arch-dependent part of loadable module support */
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2002,2004,2005,2007,2009  Free Software Foundation, In=
c.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#include <grub/dl.h>
> -#include <grub/elf.h>
> -#include <grub/misc.h>
> -#include <grub/err.h>
> -#include <grub/mm.h>
> -#include <grub/i18n.h>
> -#include <grub/ia64/reloc.h>
> -
> -#define MASK19 ((1 << 19) - 1)
> -#define MASK20 ((1 << 20) - 1)
> -
> -/* Check if EHDR is a valid ELF header.  */
> -grub_err_t
> -grub_arch_dl_check_header (void *ehdr)
> -{
> -  Elf_Ehdr *e =3D ehdr;
> -
> -  /* Check the magic numbers.  */
> -  if (e->e_ident[EI_CLASS] !=3D ELFCLASS64
> -      || e->e_ident[EI_DATA] !=3D ELFDATA2LSB
> -      || e->e_machine !=3D EM_IA_64)
> -    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-dependent ELF
> magic"));
> -
> -  return GRUB_ERR_NONE;
> -}
> -
> -#pragma GCC diagnostic ignored "-Wcast-align"
> -
> -/* Relocate symbols.  */
> -grub_err_t
> -grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
> -                              Elf_Shdr *s, grub_dl_segment_t seg)
> -{
> -  Elf_Rela *rel, *max;
> -
> -  for (rel =3D (Elf_Rela *) ((char *) ehdr + s->sh_offset),
> -        max =3D (Elf_Rela *) ((char *) rel + s->sh_size);
> -       rel < max;
> -       rel =3D (Elf_Rela *) ((char *) rel + s->sh_entsize))
> -    {
> -      grub_addr_t addr;
> -      Elf_Sym *sym;
> -      grub_uint64_t value;
> -
> -      if (seg->size < (rel->r_offset & ~3))
> -       return grub_error (GRUB_ERR_BAD_MODULE,
> -                          "reloc offset is out of the segment");
> -
> -      addr =3D (grub_addr_t) seg->addr + rel->r_offset;
> -      sym =3D (Elf_Sym *) ((char *) mod->symtab
> -                        + mod->symsize * ELF_R_SYM (rel->r_info));
> -
> -      /* On the PPC the value does not have an explicit
> -        addend, add it.  */
> -      value =3D sym->st_value + rel->r_addend;
> -
> -      switch (ELF_R_TYPE (rel->r_info))
> -       {
> -       case R_IA64_PCREL21B:
> -         {
> -           grub_int64_t noff;
> -           if (ELF_ST_TYPE (sym->st_info) =3D=3D STT_FUNC)
> -             {
> -               struct grub_ia64_trampoline *tr =3D mod->trampptr;
> -               grub_ia64_make_trampoline (tr, value);
> -               noff =3D ((char *) tr - (char *) (addr & ~3)) >> 4;
> -               mod->trampptr =3D tr + 1;
> -             }
> -           else
> -             noff =3D ((char *) value - (char *) (addr & ~3)) >> 4;
> -
> -           if ((noff & ~MASK19) && ((-noff) & ~MASK19))
> -             return grub_error (GRUB_ERR_BAD_MODULE,
> -                                "jump offset too big (%lx)", noff);
> -           grub_ia64_add_value_to_slot_20b (addr, noff);
> -         }
> -         break;
> -       case R_IA64_SEGREL64LSB:
> -         *(grub_uint64_t *) addr +=3D value - (grub_addr_t) seg->addr;
> -         break;
> -       case R_IA64_FPTR64LSB:
> -       case R_IA64_DIR64LSB:
> -         *(grub_uint64_t *) addr +=3D value;
> -         break;
> -       case R_IA64_PCREL64LSB:
> -         *(grub_uint64_t *) addr +=3D value - addr;
> -         break;
> -       case R_IA64_GPREL64I:
> -         grub_ia64_set_immu64 (addr, value - (grub_addr_t) mod->base);
> -         break;
> -       case R_IA64_GPREL22:
> -         if ((value - (grub_addr_t) mod->base) & ~MASK20)
> -           return grub_error (GRUB_ERR_BAD_MODULE,
> -                              "gprel offset too big (%lx)",
> -                              value - (grub_addr_t) mod->base);
> -         grub_ia64_add_value_to_slot_21 (addr, value - (grub_addr_t)
> mod->base);
> -         break;
> -
> -       case R_IA64_LTOFF22X:
> -       case R_IA64_LTOFF22:
> -         if (ELF_ST_TYPE (sym->st_info) =3D=3D STT_FUNC)
> -           value =3D *(grub_uint64_t *) sym->st_value + rel->r_addend;
> -         /* Fallthrough.  */
> -       case R_IA64_LTOFF_FPTR22:
> -         {
> -           grub_uint64_t *gpptr =3D mod->gotptr;
> -           *gpptr =3D value;
> -           if (((grub_addr_t) gpptr - (grub_addr_t) mod->base) & ~MASK20=
)
> -             return grub_error (GRUB_ERR_BAD_MODULE,
> -                                "gprel offset too big (%lx)",
> -                                (grub_addr_t) gpptr - (grub_addr_t)
> mod->base);
> -           grub_ia64_add_value_to_slot_21 (addr, (grub_addr_t) gpptr -
> (grub_addr_t) mod->base);
> -           mod->gotptr =3D gpptr + 1;
> -           break;
> -         }
> -         /* We treat LTOFF22X as LTOFF22, so we can ignore LDXMOV.  */
> -       case R_IA64_LDXMOV:
> -         break;
> -       default:
> -         {
> -           char rel_info[17]; /* log16(2^64) =3D 16, plus NUL. */
> -
> -           grub_snprintf (rel_info, sizeof (rel_info) - 1, "%"
> PRIxGRUB_UINT64_T,
> -                          ELF_R_TYPE (rel->r_info));
> -           return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -                              N_("relocation 0x%s is not implemented
> yet"), rel_info);
> -         }
> -       }
> -    }
> -  return GRUB_ERR_NONE;
> -}
> diff --git a/grub-core/kern/ia64/dl_helper.c
> b/grub-core/kern/ia64/dl_helper.c
> deleted file mode 100644
> index 05a0a68db7a1263c..0000000000000000
> --- a/grub-core/kern/ia64/dl_helper.c
> +++ /dev/null
> @@ -1,241 +0,0 @@
> -/* dl.c - arch-dependent part of loadable module support */
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2002,2004,2005,2007,2009  Free Software Foundation, In=
c.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#include <grub/dl.h>
> -#include <grub/elf.h>
> -#include <grub/misc.h>
> -#include <grub/err.h>
> -#include <grub/mm.h>
> -#include <grub/i18n.h>
> -#include <grub/ia64/reloc.h>
> -
> -#pragma GCC diagnostic ignored "-Wcast-align"
> -
> -#define MASK20 ((1 << 20) - 1)
> -#define MASK3 (~(grub_addr_t) 3)
> -
> -void
> -grub_ia64_set_immu64 (grub_addr_t addr, grub_uint64_t val)
> -{
> -  /* Copied from binutils.  */
> -  grub_uint64_t *ptr =3D ((grub_uint64_t *) (addr & MASK3));
> -  grub_uint64_t t0, t1;
> -
> -  t0 =3D grub_le_to_cpu64 (ptr[0]);
> -  t1 =3D grub_le_to_cpu64 (ptr[1]);
> -
> -  /* tmpl/s: bits  0.. 5 in t0
> -     slot 0: bits  5..45 in t0
> -     slot 1: bits 46..63 in t0, bits 0..22 in t1
> -     slot 2: bits 23..63 in t1 */
> -
> -  /* First, clear the bits that form the 64 bit constant.  */
> -  t0 &=3D ~(0x3ffffLL << 46);
> -  t1 &=3D ~(0x7fffffLL
> -         | ((  (0x07fLL << 13) | (0x1ffLL << 27)
> -               | (0x01fLL << 22) | (0x001LL << 21)
> -               | (0x001LL << 36)) << 23));
> -
> -  t0 |=3D ((val >> 22) & 0x03ffffLL) << 46;              /* 18 lsbs of
> imm41 */
> -  t1 |=3D ((val >> 40) & 0x7fffffLL) <<  0;              /* 23 msbs of
> imm41 */
> -  t1 |=3D (  (((val >>  0) & 0x07f) << 13)               /* imm7b */
> -          | (((val >>  7) & 0x1ff) << 27)              /* imm9d */
> -          | (((val >> 16) & 0x01f) << 22)              /* imm5c */
> -          | (((val >> 21) & 0x001) << 21)              /* ic */
> -          | (((val >> 63) & 0x001) << 36)) << 23;      /* i */
> -
> -  ptr[0] =3D t0;
> -  ptr[1] =3D t1;
> -}
> -
> -void
> -grub_ia64_add_value_to_slot_20b (grub_addr_t addr, grub_uint32_t value)
> -{
> -  grub_uint32_t val;
> -  switch (addr & 3)
> -    {
> -    case 0:
> -      val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((grub_uint8_t *)
> -                                                    (addr & MASK3) + 2))=
);
> -      val =3D (((((val & MASK20) + value) & MASK20) << 2)
> -           | (val & ~(MASK20 << 2)));
> -      grub_set_unaligned32 (((grub_uint8_t *) (addr & MASK3) + 2),
> -                           grub_cpu_to_le32 (val));
> -      break;
> -    case 1:
> -      val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((grub_uint8_t *)
> -                                                    (addr & MASK3) + 7))=
);
> -      val =3D ((((((val >> 3) & MASK20) + value) & MASK20) << 3)
> -           | (val & ~(MASK20 << 3)));
> -      grub_set_unaligned32 (((grub_uint8_t *) (addr & MASK3) + 7),
> -                           grub_cpu_to_le32 (val));
> -      break;
> -    case 2:
> -      val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((grub_uint8_t *)
> -                                                    (addr & MASK3) +
> 12)));
> -      val =3D ((((((val >> 4) & MASK20) + value) & MASK20) << 4)
> -           | (val & ~(MASK20 << 4)));
> -      grub_set_unaligned32 (((grub_uint8_t *) (addr & MASK3) + 12),
> -                           grub_cpu_to_le32 (val));
> -      break;
> -    }
> -}
> -
> -#define MASKF21 ( ((1 << 23) - 1) & ~((1 << 7) | (1 << 8)) )
> -
> -static grub_uint32_t
> -add_value_to_slot_21_real (grub_uint32_t a, grub_uint32_t value)
> -{
> -  grub_uint32_t high, mid, low, c;
> -  low  =3D (a & 0x00007f);
> -  mid  =3D (a & 0x7fc000) >> 7;
> -  high =3D (a & 0x003e00) << 7;
> -  c =3D (low | mid | high) + value;
> -  return (c & 0x7f) | ((c << 7) & 0x7fc000) | ((c >> 7) & 0x0003e00);
> //0x003e00
> -}
> -
> -void
> -grub_ia64_add_value_to_slot_21 (grub_addr_t addr, grub_uint32_t value)
> -{
> -  grub_uint32_t val;
> -  switch (addr & 3)
> -    {
> -    case 0:
> -      val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((grub_uint8_t *)
> -                                                    (addr & MASK3) + 2))=
);
> -      val =3D ((add_value_to_slot_21_real (((val >> 2) & MASKF21), value=
)
> -             & MASKF21) << 2) | (val & ~(MASKF21 << 2));
> -      grub_set_unaligned32 (((grub_uint8_t *) (addr & MASK3) + 2),
> -                           grub_cpu_to_le32 (val));
> -      break;
> -    case 1:
> -      val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((grub_uint8_t *)
> -                                                    (addr & MASK3) + 7))=
);
> -      val =3D ((add_value_to_slot_21_real (((val >> 3) & MASKF21), value=
)
> -             & MASKF21) << 3) | (val & ~(MASKF21 << 3));
> -      grub_set_unaligned32 (((grub_uint8_t *) (addr & MASK3) + 7),
> -                           grub_cpu_to_le32 (val));
> -      break;
> -    case 2:
> -      val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((grub_uint8_t *)
> -                                                    (addr & MASK3) +
> 12)));
> -      val =3D ((add_value_to_slot_21_real (((val >> 4) & MASKF21), value=
)
> -             & MASKF21) << 4) | (val & ~(MASKF21 << 4));
> -      grub_set_unaligned32 (((grub_uint8_t *) (addr & MASK3) + 12),
> -                           grub_cpu_to_le32 (val));
> -      break;
> -    }
> -}
> -
> -static const grub_uint8_t nopm[5] =3D
> -  {
> -    /* [MLX]       nop.m 0x0 */
> -    0x05, 0x00, 0x00, 0x00, 0x01
> -  };
> -
> -#ifdef GRUB_UTIL
> -static grub_uint8_t jump[0x20] =3D
> -  {
> -    /* [MMI]       add r15=3Dr15,r1;; */
> -    0x0b, 0x78, 0x3c, 0x02, 0x00, 0x20,
> -    /* ld8 r16=3D[r15],8 */
> -    0x00, 0x41, 0x3c, 0x30, 0x28, 0xc0,
> -    /* mov r14=3Dr1;; */
> -    0x01, 0x08, 0x00, 0x84,
> -    /*         [MIB]       ld8 r1=3D[r15] */
> -    0x11, 0x08, 0x00, 0x1e, 0x18, 0x10,
> -    /* mov b6=3Dr16 */
> -    0x60, 0x80, 0x04, 0x80, 0x03, 0x00,
> -    /* br.few b6;; */
> -    0x60, 0x00, 0x80, 0x00
> -  };
> -#else
> -static const grub_uint8_t jump[0x20] =3D
> -  {
> -    /* ld8 r16=3D[r15],8 */
> -    0x02, 0x80, 0x20, 0x1e, 0x18, 0x14,
> -    /* mov r14=3Dr1;; */
> -    0xe0, 0x00, 0x04, 0x00, 0x42, 0x00,
> -    /* nop.i 0x0 */
> -    0x00, 0x00, 0x04, 0x00,
> -    /* ld8 r1=3D[r15] */
> -    0x11, 0x08, 0x00, 0x1e, 0x18, 0x10,
> -    /* mov b6=3Dr16 */
> -    0x60, 0x80, 0x04, 0x80, 0x03, 0x00,
> -    /* br.few b6;; */
> -    0x60, 0x00, 0x80, 0x00
> -  };
> -#endif
> -
> -void
> -grub_ia64_make_trampoline (struct grub_ia64_trampoline *tr, grub_uint64_=
t
> addr)
> -{
> -  grub_memcpy (tr->nop, nopm, sizeof (tr->nop));
> -  tr->addr_hi[0] =3D ((addr & 0xc00000) >> 16);
> -  tr->addr_hi[1] =3D (addr >> 24) & 0xff;
> -  tr->addr_hi[2] =3D (addr >> 32) & 0xff;
> -  tr->addr_hi[3] =3D (addr >> 40) & 0xff;
> -  tr->addr_hi[4] =3D (addr >> 48) & 0xff;
> -  tr->addr_hi[5] =3D (addr >> 56) & 0xff;
> -  tr->e0 =3D 0xe0;
> -  tr->addr_lo[0] =3D ((addr & 0x000f) << 4) | 0x01;
> -  tr->addr_lo[1] =3D (((addr & 0x0070) >> 4) | ((addr & 0x070000) >> 11)
> -                   | ((addr & 0x200000) >> 17));
> -  tr->addr_lo[2] =3D ((addr & 0x1f80) >> 5) | ((addr & 0x180000) >> 19);
> -  tr->addr_lo[3] =3D ((addr & 0xe000) >> 13) | 0x60;
> -  grub_memcpy (tr->jump, jump, sizeof (tr->jump));
> -}
> -
> -grub_err_t
> -grub_ia64_dl_get_tramp_got_size (const void *ehdr, grub_size_t *tramp,
> -                                grub_size_t *got)
> -{
> -  const Elf64_Ehdr *e =3D ehdr;
> -  grub_size_t cntt =3D 0, cntg =3D 0;
> -  const Elf64_Shdr *s;
> -  unsigned i;
> -
> -  for (i =3D 0, s =3D (Elf64_Shdr *) ((char *) e + grub_le_to_cpu64
> (e->e_shoff));
> -       i < grub_le_to_cpu16 (e->e_shnum);
> -       i++, s =3D (Elf64_Shdr *) ((char *) s + grub_le_to_cpu16
> (e->e_shentsize)))
> -    if (s->sh_type =3D=3D grub_cpu_to_le32_compile_time (SHT_RELA))
> -      {
> -       const Elf64_Rela *rel, *max;
> -
> -       for (rel =3D (Elf64_Rela *) ((char *) e + grub_le_to_cpu64
> (s->sh_offset)),
> -              max =3D (const Elf64_Rela *) ((char *) rel + grub_le_to_cp=
u64
> (s->sh_size));
> -            rel < max; rel =3D (const Elf64_Rela *) ((char *) rel +
> grub_le_to_cpu64 (s->sh_entsize)))
> -         switch (ELF64_R_TYPE (grub_le_to_cpu64 (rel->r_info)))
> -           {
> -           case R_IA64_PCREL21B:
> -             cntt++;
> -             break;
> -           case R_IA64_LTOFF_FPTR22:
> -           case R_IA64_LTOFF22X:
> -           case R_IA64_LTOFF22:
> -             cntg++;
> -             break;
> -           }
> -      }
> -  *tramp =3D cntt * sizeof (struct grub_ia64_trampoline);
> -  *got =3D cntg * sizeof (grub_uint64_t);
> -
> -  return GRUB_ERR_NONE;
> -}
> -
> diff --git a/grub-core/kern/ia64/efi/init.c
> b/grub-core/kern/ia64/efi/init.c
> deleted file mode 100644
> index f1965571b1dc0dce..0000000000000000
> --- a/grub-core/kern/ia64/efi/init.c
> +++ /dev/null
> @@ -1,80 +0,0 @@
> -/* init.c - initialize an ia64-based EFI system */
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2008  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#include <grub/types.h>
> -#include <grub/misc.h>
> -#include <grub/mm.h>
> -#include <grub/time.h>
> -#include <grub/err.h>
> -#include <grub/dl.h>
> -#include <grub/kernel.h>
> -#include <grub/efi/efi.h>
> -#include <grub/loader.h>
> -
> -static grub_uint64_t divisor =3D 1;
> -
> -static grub_uint64_t
> -get_itc (void)
> -{
> -  grub_uint64_t ret;
> -  asm volatile ("mov %0=3Dar.itc" : "=3Dr" (ret));
> -  return ret;
> -}
> -
> -grub_uint64_t
> -grub_rtc_get_time_ms (void)
> -{
> -  return get_itc () / divisor;
> -}
> -
> -void
> -grub_machine_init (void)
> -{
> -  grub_efi_event_t event;
> -  grub_uint64_t before, after;
> -  grub_efi_uintn_t idx;
> -  grub_efi_init ();
> -
> -  efi_call_5 (grub_efi_system_table->boot_services->create_event,
> -             GRUB_EFI_EVT_TIMER, GRUB_EFI_TPL_CALLBACK, 0, 0, &event);
> -
> -  before =3D get_itc ();
> -  efi_call_3 (grub_efi_system_table->boot_services->set_timer, event,
> -             GRUB_EFI_TIMER_RELATIVE, 200000);
> -  efi_call_3 (grub_efi_system_table->boot_services->wait_for_event, 1,
> -             &event, &idx);
> -  after =3D get_itc ();
> -  efi_call_1 (grub_efi_system_table->boot_services->close_event, event);
> -  divisor =3D (after - before + 5) / 20;
> -  if (divisor =3D=3D 0)
> -    divisor =3D 800000;
> -  grub_install_get_time_ms (grub_rtc_get_time_ms);
> -}
> -
> -void
> -grub_machine_fini (int flags)
> -{
> -  if (!(flags & GRUB_LOADER_FLAG_NORETURN))
> -    return;
> -
> -  grub_efi_fini ();
> -
> -  if (!(flags & GRUB_LOADER_FLAG_EFI_KEEP_ALLOCATED_MEMORY))
> -    grub_efi_memory_fini ();
> -}
> diff --git a/grub-core/kern/ia64/efi/startup.S
> b/grub-core/kern/ia64/efi/startup.S
> deleted file mode 100644
> index d75c6d7cc741d5eb..0000000000000000
> --- a/grub-core/kern/ia64/efi/startup.S
> +++ /dev/null
> @@ -1,44 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2008  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -#include <config.h>
> -#include <grub/symbol.h>
> -#include <grub/offsets.h>
> -
> -       .text
> -       .psr abi64
> -       .psr lsb
> -       .lsb
> -
> -       .global _start
> -       .proc _start
> -_start:
> -       alloc loc0=3Dar.pfs,2,4,0,0
> -       mov loc1=3Drp
> -       addl loc2=3D@gprel(grub_efi_image_handle),gp
> -       addl loc3=3D@gprel(grub_efi_system_table),gp
> -       ;;
> -       st8 [loc2]=3Din0
> -       st8 [loc3]=3Din1
> -       br.call.sptk.few rp=3Dgrub_main
> -       ;;
> -       mov ar.pfs=3Dloc0
> -       mov rp=3Dloc1
> -       ;;
> -       br.ret.sptk.few rp
> -
> -       .endp _start
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index dfae4f9d7897a71d..dad79abf0c6fdebb 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -620,7 +620,7 @@ grub_divmod64 (grub_uint64_t n, grub_uint64_t d,
> grub_uint64_t *r)
>    grub_uint64_t q =3D 0;
>    grub_uint64_t m =3D 0;
>
> -  /* ARM and IA64 don't have a fast 32-bit division.
> +  /* ARM doesn't have a fast 32-bit division.
>       Using that code would just make us use software division routines,
> calling
>       ourselves indirectly and hence getting infinite recursion.
>    */
> diff --git a/grub-core/lib/efi/halt.c b/grub-core/lib/efi/halt.c
> index 29d41364168eaeba..0b42be6740f246b7 100644
> --- a/grub-core/lib/efi/halt.c
> +++ b/grub-core/lib/efi/halt.c
> @@ -30,7 +30,7 @@ grub_halt (void)
>  {
>    grub_machine_fini (GRUB_LOADER_FLAG_NORETURN |
>                      GRUB_LOADER_FLAG_EFI_KEEP_ALLOCATED_MEMORY);
> -#if !defined(__ia64__) && !defined(__arm__) && !defined(__aarch64__) && =
\
> +#if !defined(__arm__) && !defined(__aarch64__) && \
>      !defined(__riscv)
>    grub_acpi_halt ();
>  #endif
> diff --git a/grub-core/lib/ia64/longjmp.S b/grub-core/lib/ia64/longjmp.S
> deleted file mode 100644
> index 38afb2243c6b9f87..0000000000000000
> --- a/grub-core/lib/ia64/longjmp.S
> +++ /dev/null
> @@ -1,162 +0,0 @@
> -/* Copyright (C) 1999, 2000, 2001, 2002, 2008  Free Software Foundation,
> Inc.
> -   Contributed by David Mosberger-Tang <davidm@hpl.hp.com>.
> -
> -   The GNU C Library is free software; you can redistribute it and/or
> -   modify it under the terms of the GNU Lesser General Public
> -   License as published by the Free Software Foundation; either
> -   version 2.1 of the License, or (at your option) any later version.
> -
> -   The GNU C Library is distributed in the hope that it will be useful,
> -   but WITHOUT ANY WARRANTY; without even the implied warranty of
> -   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
> -   Lesser General Public License for more details.
> -
> -   You should have received a copy of the GNU Lesser General Public
> -   License along with the GNU C Library; if not, write to the Free
> -   Software Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA
> -   02111-1307 USA.
> -
> -   Note that __sigsetjmp() did NOT flush the register stack.  Instead,
> -   we do it here since __longjmp() is usually much less frequently
> -   invoked than __sigsetjmp(). The only difficulty is that __sigsetjmp()
> -   didn't (and wouldn't be able to) save ar.rnat either.  This is a
> problem
> -   because if we're not careful, we could end up loading random NaT bits=
.
> -   There are two cases:
> -
> -       (i)  ar.bsp < ia64_rse_rnat_addr(jmpbuf.ar_bsp)
> -               ar.rnat contains the desired bits---preserve ar.rnat
> -               across loadrs and write to ar.bspstore
> -
> -       (ii) ar.bsp >=3D ia64_rse_rnat_addr(jmpbuf.ar_bsp)
> -               The desired ar.rnat is stored in
> -               ia64_rse_rnat_addr(jmpbuf.ar_bsp).  Load those
> -               bits into ar.rnat after setting ar.bspstore. */
> -
> -
> -
> -#      define  pPos    p6      /* is rotate count positive? */
> -#      define  pNeg    p7      /* is rotate count negative? */
> -
> -
> -       /* __longjmp(__jmp_buf buf, int val) */
> -
> -       .text
> -
> -       .proc EXT_C(grub_longjmp)
> -FUNCTION(grub_longjmp)
> -       alloc r8=3Dar.pfs,2,1,0,0
> -       mov r27=3Dar.rsc
> -       add r2=3D0x98,in0         // r2 <- &jmpbuf.orig_jmp_buf_addr
> -       ;;
> -       ld8 r8=3D[r2],-16         // r8 <- orig_jmp_buf_addr
> -       mov r10=3Dar.bsp
> -       and r11=3D~0x3,r27        // clear ar.rsc.mode
> -       ;;
> -       flushrs                 // flush dirty regs to backing store (mus=
t
> be first in insn grp)
> -       ld8 r23=3D[r2],8          // r23 <- jmpbuf.ar_bsp
> -       sub r8=3Dr8,in0           // r8 <- &orig_jmpbuf - &jmpbuf
> -       ;;
> -       ld8 r25=3D[r2]            // r25 <- jmpbuf.ar_unat
> -       extr.u r8=3Dr8,3,6        // r8 <- (&orig_jmpbuf - &jmpbuf)/8 & 0=
x3f
> -       ;;
> -       cmp.lt pNeg,pPos=3Dr8,r0
> -       mov r2=3Din0
> -       ;;
> -(pPos) mov r16=3Dr8
> -(pNeg) add r16=3D64,r8
> -(pPos) sub r17=3D64,r8
> -(pNeg) sub r17=3Dr0,r8
> -       ;;
> -       mov ar.rsc=3Dr11          // put RSE in enforced lazy mode
> -       shr.u r8=3Dr25,r16
> -       add r3=3D8,in0            // r3 <- &jmpbuf.r1
> -       shl r9=3Dr25,r17
> -       ;;
> -       or r25=3Dr8,r9
> -       ;;
> -       mov r26=3Dar.rnat
> -       mov ar.unat=3Dr25         // setup ar.unat (NaT bits for r1, r4-r=
7,
> and r12)
> -       ;;
> -       ld8.fill.nta sp=3D[r2],16 // r12 (sp)
> -       ld8.fill.nta gp=3D[r3],16         // r1 (gp)
> -       dep r11=3D-1,r23,3,6      // r11 <- ia64_rse_rnat_addr(jmpbuf.ar_=
bsp)
> -       ;;
> -       ld8.nta r16=3D[r2],16             // caller's unat
> -       ld8.nta r17=3D[r3],16             // fpsr
> -       ;;
> -       ld8.fill.nta r4=3D[r2],16 // r4
> -       ld8.fill.nta r5=3D[r3],16         // r5 (gp)
> -       cmp.geu p8,p0=3Dr10,r11   // p8 <- (ar.bsp >=3D jmpbuf.ar_bsp)
> -       ;;
> -       ld8.fill.nta r6=3D[r2],16 // r6
> -       ld8.fill.nta r7=3D[r3],16         // r7
> -       ;;
> -       mov ar.unat=3Dr16                 // restore caller's unat
> -       mov ar.fpsr=3Dr17                 // restore fpsr
> -       ;;
> -       ld8.nta r16=3D[r2],16             // b0
> -       ld8.nta r17=3D[r3],16             // b1
> -       ;;
> -(p8)   ld8 r26=3D[r11]           // r26 <-
> *ia64_rse_rnat_addr(jmpbuf.ar_bsp)
> -       mov ar.bspstore=3Dr23     // restore ar.bspstore
> -       ;;
> -       ld8.nta r18=3D[r2],16             // b2
> -       ld8.nta r19=3D[r3],16             // b3
> -       ;;
> -       ld8.nta r20=3D[r2],16             // b4
> -       ld8.nta r21=3D[r3],16             // b5
> -       ;;
> -       ld8.nta r11=3D[r2],16             // ar.pfs
> -       ld8.nta r22=3D[r3],56             // ar.lc
> -       ;;
> -       ld8.nta r24=3D[r2],32             // pr
> -       mov b0=3Dr16
> -       ;;
> -       ldf.fill.nta f2=3D[r2],32
> -       ldf.fill.nta f3=3D[r3],32
> -       mov b1=3Dr17
> -       ;;
> -       ldf.fill.nta f4=3D[r2],32
> -       ldf.fill.nta f5=3D[r3],32
> -       mov b2=3Dr18
> -       ;;
> -       ldf.fill.nta f16=3D[r2],32
> -       ldf.fill.nta f17=3D[r3],32
> -       mov b3=3Dr19
> -       ;;
> -       ldf.fill.nta f18=3D[r2],32
> -       ldf.fill.nta f19=3D[r3],32
> -       mov b4=3Dr20
> -       ;;
> -       ldf.fill.nta f20=3D[r2],32
> -       ldf.fill.nta f21=3D[r3],32
> -       mov b5=3Dr21
> -       ;;
> -       ldf.fill.nta f22=3D[r2],32
> -       ldf.fill.nta f23=3D[r3],32
> -       mov ar.lc=3Dr22
> -       ;;
> -       ldf.fill.nta f24=3D[r2],32
> -       ldf.fill.nta f25=3D[r3],32
> -       cmp.eq p8,p9=3D0,in1
> -       ;;
> -       ldf.fill.nta f26=3D[r2],32
> -       ldf.fill.nta f27=3D[r3],32
> -       mov ar.pfs=3Dr11
> -       ;;
> -       ldf.fill.nta f28=3D[r2],32
> -       ldf.fill.nta f29=3D[r3],32
> -       ;;
> -       ldf.fill.nta f30=3D[r2]
> -       ldf.fill.nta f31=3D[r3]
> -(p8)   mov r8=3D1
> -
> -       mov ar.rnat=3Dr26         // restore ar.rnat
> -       ;;
> -       mov ar.rsc=3Dr27          // restore ar.rsc
> -(p9)   mov r8=3Din1
> -
> -       invala                  // virt. -> phys. regnum mapping may chan=
ge
> -       mov pr=3Dr24,-1
> -       br.ret.dptk.few rp
> -       .endp EXT_C(grub_longjmp)
> diff --git a/grub-core/lib/ia64/setjmp.S b/grub-core/lib/ia64/setjmp.S
> deleted file mode 100644
> index a0382d83d602d9b4..0000000000000000
> --- a/grub-core/lib/ia64/setjmp.S
> +++ /dev/null
> @@ -1,177 +0,0 @@
> -/* Copyright (C) 1999, 2000, 2001, 2002, 2008 Free Software Foundation,
> Inc.
> -   Contributed by David Mosberger-Tang <davidm@hpl.hp.com>.
> -
> -   The GNU C Library is free software; you can redistribute it and/or
> -   modify it under the terms of the GNU Lesser General Public
> -   License as published by the Free Software Foundation; either
> -   version 2.1 of the License, or (at your option) any later version.
> -
> -   The GNU C Library is distributed in the hope that it will be useful,
> -   but WITHOUT ANY WARRANTY; without even the implied warranty of
> -   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
> -   Lesser General Public License for more details.
> -
> -   You should have received a copy of the GNU Lesser General Public
> -   License along with the GNU C Library; if not, write to the Free
> -   Software Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA
> -   02111-1307 USA.
> -
> -   The layout of the jmp_buf is as follows.  This is subject to change
> -   and user-code should never depend on the particular layout of
> -   jmp_buf!
> -
> -
> -       offset: description:
> -       ------- ------------
> -       0x000   stack pointer (r12)     ; unchangeable (see
> _JMPBUF_UNWINDS)
> -       0x008   r1 (gp)
> -       0x010   caller's unat
> -       0x018   fpsr
> -       0x020   r4
> -       0x028   r5
> -       0x030   r6
> -       0x038   r7
> -       0x040   rp (b0)
> -       0x048   b1
> -       0x050   b2
> -       0x058   b3
> -       0x060   b4
> -       0x068   b5
> -       0x070   ar.pfs
> -       0x078   ar.lc
> -       0x080   pr
> -       0x088   ar.bsp                  ; unchangeable (see __longjmp.S)
> -       0x090   ar.unat
> -       0x098   &__jmp_buf      ; address of the jmpbuf (needed to locate
> NaT bits in unat)
> -       0x0a0    f2
> -       0x0b0    f3
> -       0x0c0    f4
> -       0x0d0    f5
> -       0x0e0   f16
> -       0x0f0   f17
> -       0x100   f18
> -       0x110   f19
> -       0x120   f20
> -       0x130   f21
> -       0x130   f22
> -       0x140   f23
> -       0x150   f24
> -       0x160   f25
> -       0x170   f26
> -       0x180   f27
> -       0x190   f28
> -       0x1a0   f29
> -       0x1b0   f30
> -       0x1c0   f31 */
> -
> -#include <grub/symbol.h>
> -#include <grub/dl.h>
> -
> -       .file   "setjmp.S"
> -
> -GRUB_MOD_LICENSE "GPLv2+"
> -
> -       /* The following two entry points are the traditional entry
> points: */
> -
> -       .text
> -
> -       .proc EXT_C(grub_setjmp)
> -FUNCTION(grub_setjmp)
> -       alloc r8=3Dar.pfs,2,0,0,0
> -       mov in1=3D1
> -       br.cond.sptk.many __sigsetjmp
> -       .endp EXT_C(grub_setjmp)
> -
> -       /* __sigsetjmp(__jmp_buf buf, int savemask) */
> -
> -       .proc __sigsetjmp
> -__sigsetjmp:
> -       //.prologue ASM_UNW_PRLG_RP|ASM_UNW_PRLG_PFS,
> ASM_UNW_PRLG_GRSAVE(2)
> -       alloc loc1=3Dar.pfs,2,2,2,0
> -       mov r16=3Dar.unat
> -       ;;
> -       mov r17=3Dar.fpsr
> -       mov r2=3Din0
> -       add r3=3D8,in0
> -       ;;
> -       st8.spill.nta [r2]=3Dsp,16        // r12 (sp)
> -       st8.spill.nta [r3]=3Dgp,16        // r1 (gp)
> -       ;;
> -       st8.nta [r2]=3Dr16,16             // save caller's unat
> -       st8.nta [r3]=3Dr17,16             // save fpsr
> -       add r8=3D0xa0,in0
> -       ;;
> -       st8.spill.nta [r2]=3Dr4,16        // r4
> -       st8.spill.nta [r3]=3Dr5,16        // r5
> -       add r9=3D0xb0,in0
> -       ;;
> -       stf.spill.nta [r8]=3Df2,32
> -       stf.spill.nta [r9]=3Df3,32
> -       mov loc0=3Drp
> -       .body
> -       ;;
> -       stf.spill.nta [r8]=3Df4,32
> -       stf.spill.nta [r9]=3Df5,32
> -       mov r17=3Db1
> -       ;;
> -       stf.spill.nta [r8]=3Df16,32
> -       stf.spill.nta [r9]=3Df17,32
> -       mov r18=3Db2
> -       ;;
> -       stf.spill.nta [r8]=3Df18,32
> -       stf.spill.nta [r9]=3Df19,32
> -       mov r19=3Db3
> -       ;;
> -       stf.spill.nta [r8]=3Df20,32
> -       stf.spill.nta [r9]=3Df21,32
> -       mov r20=3Db4
> -       ;;
> -       stf.spill.nta [r8]=3Df22,32
> -       stf.spill.nta [r9]=3Df23,32
> -       mov r21=3Db5
> -       ;;
> -       stf.spill.nta [r8]=3Df24,32
> -       stf.spill.nta [r9]=3Df25,32
> -       mov r22=3Dar.lc
> -       ;;
> -       stf.spill.nta [r8]=3Df26,32
> -       stf.spill.nta [r9]=3Df27,32
> -       mov r24=3Dpr
> -       ;;
> -       stf.spill.nta [r8]=3Df28,32
> -       stf.spill.nta [r9]=3Df29,32
> -       ;;
> -       stf.spill.nta [r8]=3Df30
> -       stf.spill.nta [r9]=3Df31
> -
> -       st8.spill.nta [r2]=3Dr6,16        // r6
> -       st8.spill.nta [r3]=3Dr7,16        // r7
> -       ;;
> -       mov r23=3Dar.bsp
> -       mov r25=3Dar.unat
> -       mov out0=3Din0
> -
> -       st8.nta [r2]=3Dloc0,16            // b0
> -       st8.nta [r3]=3Dr17,16             // b1
> -       mov out1=3Din1
> -       ;;
> -       st8.nta [r2]=3Dr18,16             // b2
> -       st8.nta [r3]=3Dr19,16             // b3
> -       ;;
> -       st8.nta [r2]=3Dr20,16             // b4
> -       st8.nta [r3]=3Dr21,16             // b5
> -       ;;
> -       st8.nta [r2]=3Dloc1,16            // ar.pfs
> -       st8.nta [r3]=3Dr22,16             // ar.lc
> -       ;;
> -       st8.nta [r2]=3Dr24,16             // pr
> -       st8.nta [r3]=3Dr23,16             // ar.bsp
> -       ;;
> -       st8.nta [r2]=3Dr25                // ar.unat
> -       st8.nta [r3]=3Din0                // &__jmp_buf
> -       mov r8=3D0
> -       mov rp=3Dloc0
> -       mov ar.pfs=3Dloc1
> -       br.ret.sptk.many rp
> -
> -       .endp __sigsetjmp
> diff --git a/grub-core/lib/setjmp.S b/grub-core/lib/setjmp.S
> index 9c8721088a3ff8f1..1bf29c3cce773658 100644
> --- a/grub-core/lib/setjmp.S
> +++ b/grub-core/lib/setjmp.S
> @@ -12,9 +12,6 @@
>  #include "./mips/setjmp.S"
>  #elif defined(__powerpc__) || defined(__PPC__)
>  #include "./powerpc/setjmp.S"
> -#elif defined(__ia64__)
> -#include "./ia64/setjmp.S"
> -#include "./ia64/longjmp.S"
>  #elif defined(__arm__)
>  #include "./arm/setjmp.S"
>  #elif defined(__aarch64__)
> diff --git a/grub-core/loader/ia64/efi/linux.c
> b/grub-core/loader/ia64/efi/linux.c
> deleted file mode 100644
> index fb9b961f71a20208..0000000000000000
> --- a/grub-core/loader/ia64/efi/linux.c
> +++ /dev/null
> @@ -1,607 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2008,2010  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#include <grub/loader.h>
> -#include <grub/file.h>
> -#include <grub/disk.h>
> -#include <grub/err.h>
> -#include <grub/misc.h>
> -#include <grub/types.h>
> -#include <grub/command.h>
> -#include <grub/dl.h>
> -#include <grub/mm.h>
> -#include <grub/cache.h>
> -#include <grub/kernel.h>
> -#include <grub/efi/api.h>
> -#include <grub/efi/efi.h>
> -#include <grub/elf.h>
> -#include <grub/i18n.h>
> -#include <grub/env.h>
> -#include <grub/linux.h>
> -#include <grub/verify.h>
> -
> -GRUB_MOD_LICENSE ("GPLv3+");
> -
> -#pragma GCC diagnostic ignored "-Wcast-align"
> -
> -#define ALIGN_MIN (256*1024*1024)
> -
> -#define GRUB_ELF_SEARCH 1024
> -
> -#define BOOT_PARAM_SIZE        16384
> -
> -struct ia64_boot_param
> -{
> -  grub_uint64_t command_line;  /* physical address of command line. */
> -  grub_uint64_t efi_systab;    /* physical address of EFI system table *=
/
> -  grub_uint64_t efi_memmap;    /* physical address of EFI memory map */
> -  grub_uint64_t efi_memmap_size;       /* size of EFI memory map */
> -  grub_uint64_t efi_memdesc_size; /* size of an EFI memory map descripto=
r
> */
> -  grub_uint32_t efi_memdesc_version;   /* memory descriptor version */
> -  struct
> -  {
> -    grub_uint16_t num_cols;    /* number of columns on console output de=
v
> */
> -    grub_uint16_t num_rows;    /* number of rows on console output devic=
e
> */
> -    grub_uint16_t orig_x;      /* cursor's x position */
> -    grub_uint16_t orig_y;      /* cursor's y position */
> -  } console_info;
> -  grub_uint64_t fpswa;         /* physical address of the fpswa interfac=
e
> */
> -  grub_uint64_t initrd_start;
> -  grub_uint64_t initrd_size;
> -};
> -
> -typedef struct
> -{
> -  grub_uint32_t        revision;
> -  grub_uint32_t        reserved;
> -  void *fpswa;
> -} fpswa_interface_t;
> -static fpswa_interface_t *fpswa;
> -
> -#define NEXT_MEMORY_DESCRIPTOR(desc, size)      \
> -  ((grub_efi_memory_descriptor_t *) ((char *) (desc) + (size)))
> -
> -static grub_dl_t my_mod;
> -
> -static int loaded;
> -
> -/* Kernel base and size.  */
> -static void *kernel_mem;
> -static grub_efi_uintn_t kernel_pages;
> -static grub_uint64_t entry;
> -
> -/* Initrd base and size.  */
> -static void *initrd_mem;
> -static grub_efi_uintn_t initrd_pages;
> -static grub_efi_uintn_t initrd_size;
> -
> -static struct ia64_boot_param *boot_param;
> -static grub_efi_uintn_t boot_param_pages;
> -
> -static inline grub_size_t
> -page_align (grub_size_t size)
> -{
> -  return (size + (1 << 12) - 1) & (~((1 << 12) - 1));
> -}
> -
> -static void
> -query_fpswa (void)
> -{
> -  grub_efi_handle_t fpswa_image;
> -  grub_efi_boot_services_t *bs;
> -  grub_efi_status_t status;
> -  grub_efi_uintn_t size;
> -  static const grub_efi_guid_t fpswa_protocol =3D
> -    { 0xc41b6531, 0x97b9, 0x11d3,
> -      {0x9a, 0x29, 0x0, 0x90, 0x27, 0x3f, 0xc1, 0x4d} };
> -
> -  if (fpswa !=3D NULL)
> -    return;
> -
> -  size =3D sizeof(grub_efi_handle_t);
> -
> -  bs =3D grub_efi_system_table->boot_services;
> -  status =3D bs->locate_handle (GRUB_EFI_BY_PROTOCOL,
> -                             (void *) &fpswa_protocol,
> -                             NULL, &size, &fpswa_image);
> -  if (status !=3D GRUB_EFI_SUCCESS)
> -    {
> -      grub_printf ("%s\n", _("Could not locate FPSWA driver"));
> -      return;
> -    }
> -  status =3D bs->handle_protocol (fpswa_image,
> -                               (void *) &fpswa_protocol, (void *) &fpswa=
);
> -  if (status !=3D GRUB_EFI_SUCCESS)
> -    {
> -      grub_printf ("%s\n",
> -                  _("FPSWA protocol wasn't able to find the interface"))=
;
> -      return;
> -    }
> -}
> -
> -static void
> -free_pages (void)
> -{
> -  if (kernel_mem)
> -    {
> -      grub_efi_free_pages ((grub_addr_t) kernel_mem, kernel_pages);
> -      kernel_mem =3D 0;
> -    }
> -
> -  if (initrd_mem)
> -    {
> -      grub_efi_free_pages ((grub_addr_t) initrd_mem, initrd_pages);
> -      initrd_mem =3D 0;
> -    }
> -
> -  if (boot_param)
> -    {
> -      /* Free bootparam.  */
> -      grub_efi_free_pages ((grub_efi_physical_address_t) boot_param,
> -                          boot_param_pages);
> -      boot_param =3D 0;
> -    }
> -}
> -
> -static void *
> -allocate_pages (grub_uint64_t align, grub_uint64_t size_pages,
> -               grub_uint64_t nobase)
> -{
> -  grub_uint64_t size;
> -  grub_efi_uintn_t desc_size;
> -  grub_efi_memory_descriptor_t *mmap, *mmap_end;
> -  grub_efi_uintn_t mmap_size, tmp_mmap_size;
> -  grub_efi_memory_descriptor_t *desc;
> -  void *mem =3D NULL;
> -
> -  size =3D size_pages << 12;
> -
> -  mmap_size =3D grub_efi_find_mmap_size ();
> -  if (!mmap_size)
> -    return 0;
> -
> -    /* Read the memory map temporarily, to find free space.  */
> -  mmap =3D grub_malloc (mmap_size);
> -  if (! mmap)
> -    return 0;
> -
> -  tmp_mmap_size =3D mmap_size;
> -  if (grub_efi_get_memory_map (&tmp_mmap_size, mmap, 0, &desc_size, 0) <=
=3D
> 0)
> -    {
> -      grub_error (GRUB_ERR_IO, "cannot get memory map");
> -      goto fail;
> -    }
> -
> -  mmap_end =3D NEXT_MEMORY_DESCRIPTOR (mmap, tmp_mmap_size);
> -
> -  /* First, find free pages for the real mode code
> -     and the memory map buffer.  */
> -  for (desc =3D mmap;
> -       desc < mmap_end;
> -       desc =3D NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> -    {
> -      grub_uint64_t start, end;
> -      grub_uint64_t aligned_start;
> -
> -      if (desc->type !=3D GRUB_EFI_CONVENTIONAL_MEMORY)
> -       continue;
> -
> -      start =3D desc->physical_start;
> -      end =3D start + (desc->num_pages << 12);
> -      /* Align is a power of 2.  */
> -      aligned_start =3D (start + align - 1) & ~(align - 1);
> -      if (aligned_start + size > end)
> -       continue;
> -      if (aligned_start =3D=3D nobase)
> -       aligned_start +=3D align;
> -      if (aligned_start + size > end)
> -       continue;
> -      mem =3D grub_efi_allocate_fixed (aligned_start, size_pages);
> -      if (! mem)
> -       {
> -         grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");
> -         goto fail;
> -       }
> -      break;
> -    }
> -
> -  if (! mem)
> -    {
> -      grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");
> -      goto fail;
> -    }
> -
> -  grub_free (mmap);
> -  return mem;
> -
> - fail:
> -  grub_free (mmap);
> -  free_pages ();
> -  return 0;
> -}
> -
> -static void
> -set_boot_param_console (void)
> -{
> -  grub_efi_simple_text_output_interface_t *conout;
> -  grub_efi_uintn_t cols, rows;
> -
> -  conout =3D grub_efi_system_table->con_out;
> -  if (conout->query_mode (conout, conout->mode->mode, &cols, &rows)
> -      !=3D GRUB_EFI_SUCCESS)
> -    return;
> -
> -  grub_dprintf ("linux",
> -               "Console info: cols=3D%lu rows=3D%lu x=3D%u y=3D%u\n",
> -               cols, rows,
> -               conout->mode->cursor_column, conout->mode->cursor_row);
> -
> -  boot_param->console_info.num_cols =3D cols;
> -  boot_param->console_info.num_rows =3D rows;
> -  boot_param->console_info.orig_x =3D conout->mode->cursor_column;
> -  boot_param->console_info.orig_y =3D conout->mode->cursor_row;
> -}
> -
> -static grub_err_t
> -grub_linux_boot (void)
> -{
> -  grub_efi_uintn_t mmap_size;
> -  grub_efi_uintn_t map_key;
> -  grub_efi_uintn_t desc_size;
> -  grub_efi_uint32_t desc_version;
> -  grub_efi_memory_descriptor_t *mmap_buf;
> -  grub_err_t err;
> -
> -  /* FPSWA.  */
> -  query_fpswa ();
> -  boot_param->fpswa =3D (grub_uint64_t)fpswa;
> -
> -  /* Initrd.  */
> -  boot_param->initrd_start =3D (grub_uint64_t)initrd_mem;
> -  boot_param->initrd_size =3D (grub_uint64_t)initrd_size;
> -
> -  set_boot_param_console ();
> -
> -  grub_dprintf ("linux", "Jump to %016lx\n", entry);
> -
> -  /* MDT.
> -     Must be done after grub_machine_fini because map_key is used by
> -     exit_boot_services.  */
> -  mmap_size =3D grub_efi_find_mmap_size ();
> -  if (! mmap_size)
> -    return grub_errno;
> -  mmap_buf =3D grub_efi_allocate_any_pages (page_align (mmap_size) >> 12=
);
> -  if (! mmap_buf)
> -    return grub_error (GRUB_ERR_IO, "cannot allocate memory map");
> -  err =3D grub_efi_finish_boot_services (&mmap_size, mmap_buf, &map_key,
> -                                      &desc_size, &desc_version);
> -  if (err)
> -    return err;
> -
> -  boot_param->efi_memmap =3D (grub_uint64_t)mmap_buf;
> -  boot_param->efi_memmap_size =3D mmap_size;
> -  boot_param->efi_memdesc_size =3D desc_size;
> -  boot_param->efi_memdesc_version =3D desc_version;
> -
> -  /* See you next boot.  */
> -  asm volatile ("mov r28=3D%1; br.sptk.few %0" ::
> "b"(entry),"r"(boot_param));
> -
> -  /* Never reach here.  */
> -  return GRUB_ERR_NONE;
> -}
> -
> -static grub_err_t
> -grub_linux_unload (void)
> -{
> -  free_pages ();
> -  grub_dl_unref (my_mod);
> -  loaded =3D 0;
> -  return GRUB_ERR_NONE;
> -}
> -
> -static grub_err_t
> -grub_load_elf64 (grub_file_t file, void *buffer, const char *filename)
> -{
> -  Elf64_Ehdr *ehdr =3D (Elf64_Ehdr *) buffer;
> -  Elf64_Phdr *phdr;
> -  int i;
> -  grub_uint64_t low_addr;
> -  grub_uint64_t high_addr;
> -  grub_uint64_t align;
> -  grub_uint64_t reloc_offset;
> -  const char *relocate;
> -
> -  if (ehdr->e_ident[EI_MAG0] !=3D ELFMAG0
> -      || ehdr->e_ident[EI_MAG1] !=3D ELFMAG1
> -      || ehdr->e_ident[EI_MAG2] !=3D ELFMAG2
> -      || ehdr->e_ident[EI_MAG3] !=3D ELFMAG3
> -      || ehdr->e_ident[EI_DATA] !=3D ELFDATA2LSB)
> -    return grub_error(GRUB_ERR_UNKNOWN_OS,
> -                     N_("invalid arch-independent ELF magic"));
> -
> -  if (ehdr->e_ident[EI_CLASS] !=3D ELFCLASS64
> -      || ehdr->e_version !=3D EV_CURRENT
> -      || ehdr->e_machine !=3D EM_IA_64)
> -    return grub_error (GRUB_ERR_UNKNOWN_OS,
> -                      N_("invalid arch-dependent ELF magic"));
> -
> -  if (ehdr->e_type !=3D ET_EXEC)
> -    return grub_error (GRUB_ERR_UNKNOWN_OS,
> -                      N_("this ELF file is not of the right type"));
> -
> -  /* FIXME: Should we support program headers at strange locations?  */
> -  if (ehdr->e_phoff + ehdr->e_phnum * ehdr->e_phentsize > GRUB_ELF_SEARC=
H)
> -    return grub_error (GRUB_ERR_BAD_OS, "program header at a too high
> offset");
> -
> -  entry =3D ehdr->e_entry;
> -
> -  /* Compute low, high and align addresses.  */
> -  low_addr =3D ~0UL;
> -  high_addr =3D 0;
> -  align =3D 0;
> -  for (i =3D 0; i < ehdr->e_phnum; i++)
> -    {
> -      phdr =3D (Elf64_Phdr *) ((char *) buffer + ehdr->e_phoff
> -                            + i * ehdr->e_phentsize);
> -      if (phdr->p_type =3D=3D PT_LOAD)
> -       {
> -         if (phdr->p_paddr < low_addr)
> -           low_addr =3D phdr->p_paddr;
> -         if (phdr->p_paddr + phdr->p_memsz > high_addr)
> -           high_addr =3D phdr->p_paddr + phdr->p_memsz;
> -         if (phdr->p_align > align)
> -           align =3D phdr->p_align;
> -       }
> -    }
> -
> -  if (align < ALIGN_MIN)
> -    align =3D ALIGN_MIN;
> -
> -  if (high_addr =3D=3D 0)
> -    return grub_error (GRUB_ERR_BAD_OS, "no program entries");
> -
> -  kernel_pages =3D page_align (high_addr - low_addr) >> 12;
> -
> -  /* Undocumented on purpose.  */
> -  relocate =3D grub_env_get ("linux_relocate");
> -  if (!relocate || grub_strcmp (relocate, "force") !=3D 0)
> -    {
> -      kernel_mem =3D grub_efi_allocate_fixed (low_addr, kernel_pages);
> -      reloc_offset =3D 0;
> -    }
> -  /* Try to relocate.  */
> -  if (! kernel_mem && (!relocate || grub_strcmp (relocate, "off") !=3D 0=
))
> -    {
> -      kernel_mem =3D allocate_pages (align, kernel_pages, low_addr);
> -      if (kernel_mem)
> -       {
> -         reloc_offset =3D (grub_uint64_t)kernel_mem - low_addr;
> -         grub_dprintf ("linux", "  Relocated at %p (offset=3D%016lx)\n",
> -                       kernel_mem, reloc_offset);
> -         entry +=3D reloc_offset;
> -       }
> -    }
> -  if (! kernel_mem)
> -    return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> -                      "cannot allocate memory for OS");
> -
> -  /* Load every loadable segment in memory.  */
> -  for (i =3D 0; i < ehdr->e_phnum; i++)
> -    {
> -      phdr =3D (Elf64_Phdr *) ((char *) buffer + ehdr->e_phoff
> -                            + i * ehdr->e_phentsize);
> -      if (phdr->p_type =3D=3D PT_LOAD)
> -        {
> -         grub_dprintf ("linux", "  [paddr=3D%lx load=3D%lx memsz=3D%08lx=
 "
> -                       "off=3D%lx flags=3D%x]\n",
> -                       phdr->p_paddr, phdr->p_paddr + reloc_offset,
> -                       phdr->p_memsz, phdr->p_offset, phdr->p_flags);
> -
> -         if (grub_file_seek (file, phdr->p_offset) =3D=3D (grub_off_t)-1=
)
> -           return grub_errno;
> -
> -         if (grub_file_read (file, (void *) (phdr->p_paddr +
> reloc_offset),
> -                             phdr->p_filesz)
> -              !=3D (grub_ssize_t) phdr->p_filesz)
> -           {
> -             if (!grub_errno)
> -               grub_error (GRUB_ERR_BAD_OS, N_("premature end of file
> %s"),
> -                           filename);
> -             return grub_errno;
> -           }
> -
> -          if (phdr->p_filesz < phdr->p_memsz)
> -           grub_memset
> -             ((char *)(phdr->p_paddr + reloc_offset + phdr->p_filesz),
> -              0, phdr->p_memsz - phdr->p_filesz);
> -
> -         /* Sync caches if necessary.  */
> -         if (phdr->p_flags & PF_X)
> -           grub_arch_sync_caches
> -             ((void *)(phdr->p_paddr + reloc_offset), phdr->p_memsz);
> -        }
> -    }
> -  loaded =3D 1;
> -  return 0;
> -}
> -
> -static grub_err_t
> -grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
> -               int argc, char *argv[])
> -{
> -  grub_file_t file =3D 0;
> -  char buffer[GRUB_ELF_SEARCH];
> -  char *cmdline, *p;
> -  grub_ssize_t len;
> -  int i;
> -
> -  grub_dl_ref (my_mod);
> -
> -  grub_loader_unset ();
> -
> -  if (argc =3D=3D 0)
> -    {
> -      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> -      goto fail;
> -    }
> -
> -  file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
> -  if (! file)
> -    goto fail;
> -
> -  len =3D grub_file_read (file, buffer, sizeof (buffer));
> -  if (len < (grub_ssize_t) sizeof (Elf64_Ehdr))
> -    {
> -      if (!grub_errno)
> -       grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
> -                   argv[0]);
> -      goto fail;
> -    }
> -
> -  grub_dprintf ("linux", "Loading linux: %s\n", argv[0]);
> -
> -  if (grub_load_elf64 (file, buffer, argv[0]))
> -    goto fail;
> -
> -  len =3D sizeof("BOOT_IMAGE=3D") + 8;
> -  for (i =3D 0; i < argc; i++)
> -    len +=3D grub_strlen (argv[i]) + 1;
> -  len +=3D sizeof (struct ia64_boot_param) + 512; /* Room for extensions=
.
> */
> -  boot_param_pages =3D page_align (len) >> 12;
> -  boot_param =3D grub_efi_allocate_any_pages (boot_param_pages);
> -  if (boot_param =3D=3D 0)
> -    {
> -      grub_error (GRUB_ERR_OUT_OF_MEMORY,
> -                 "cannot allocate memory for bootparams");
> -      goto fail;
> -    }
> -
> -  grub_memset (boot_param, 0, len);
> -  cmdline =3D ((char *)(boot_param + 1)) + 256;
> -
> -  /* Build cmdline.  */
> -  p =3D grub_stpcpy (cmdline, "BOOT_IMAGE");
> -  for (i =3D 0; i < argc; i++)
> -    {
> -      *p++ =3D ' ';
> -      p =3D grub_stpcpy (p, argv[i]);
> -    }
> -  cmdline[10] =3D '=3D';
> -
> -  *p =3D '\0';
> -
> -  if (grub_verify_string (cmdline, GRUB_VERIFY_KERNEL_CMDLINE))
> -    goto fail;
> -
> -  boot_param->command_line =3D (grub_uint64_t) cmdline;
> -  boot_param->efi_systab =3D (grub_uint64_t) grub_efi_system_table;
> -
> -  grub_errno =3D GRUB_ERR_NONE;
> -
> -  grub_loader_set (grub_linux_boot, grub_linux_unload, 0);
> -
> - fail:
> -  if (file)
> -    grub_file_close (file);
> -
> -  if (grub_errno !=3D GRUB_ERR_NONE)
> -    {
> -      grub_efi_free_pages ((grub_efi_physical_address_t) boot_param,
> -                          boot_param_pages);
> -      grub_dl_unref (my_mod);
> -    }
> -  return grub_errno;
> -}
> -
> -static grub_err_t
> -grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
> -                int argc, char *argv[])
> -{
> -  struct grub_linux_initrd_context initrd_ctx =3D { 0, 0, 0 };
> -
> -  if (argc =3D=3D 0)
> -    {
> -      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> -      goto fail;
> -    }
> -
> -  if (! loaded)
> -    {
> -      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("you need to load the kernel
> first"));
> -      goto fail;
> -    }
> -
> -  if (grub_initrd_init (argc, argv, &initrd_ctx))
> -    goto fail;
> -
> -  initrd_size =3D grub_get_initrd_size (&initrd_ctx);
> -  grub_dprintf ("linux", "Loading initrd\n");
> -
> -  initrd_pages =3D (page_align (initrd_size) >> 12);
> -  initrd_mem =3D grub_efi_allocate_any_pages (initrd_pages);
> -  if (! initrd_mem)
> -    {
> -      grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate pages");
> -      goto fail;
> -    }
> -
> -  grub_dprintf ("linux", "[addr=3D0x%lx, size=3D0x%lx]\n",
> -               (grub_uint64_t) initrd_mem, initrd_size);
> -
> -  if (grub_initrd_load (&initrd_ctx, initrd_mem))
> -    goto fail;
> - fail:
> -  grub_initrd_close (&initrd_ctx);
> -  return grub_errno;
> -}
> -
> -static grub_err_t
> -grub_cmd_fpswa (grub_command_t cmd __attribute__ ((unused)),
> -               int argc __attribute__((unused)),
> -               char *argv[] __attribute__((unused)))
> -{
> -  query_fpswa ();
> -  if (fpswa =3D=3D NULL)
> -    grub_puts_ (N_("No FPSWA found"));
> -  else
> -    grub_printf (_("FPSWA revision: %x\n"), fpswa->revision);
> -  return GRUB_ERR_NONE;
> -}
> -
> -static grub_command_t cmd_linux, cmd_initrd, cmd_fpswa;
> -
> -GRUB_MOD_INIT(linux)
> -{
> -  cmd_linux =3D grub_register_command ("linux", grub_cmd_linux,
> -                                    N_("FILE [ARGS...]"), N_("Load
> Linux."));
> -
> -  cmd_initrd =3D grub_register_command ("initrd", grub_cmd_initrd,
> -                                     N_("FILE"), N_("Load initrd."));
> -
> -  cmd_fpswa =3D grub_register_command ("fpswa", grub_cmd_fpswa,
> -                                    "", N_("Display FPSWA version."));
> -
> -  my_mod =3D mod;
> -}
> -
> -GRUB_MOD_FINI(linux)
> -{
> -  grub_unregister_command (cmd_linux);
> -  grub_unregister_command (cmd_initrd);
> -  grub_unregister_command (cmd_fpswa);
> -}
> diff --git a/include/grub/cache.h b/include/grub/cache.h
> index 7aa8d793395ad2c9..0a424616f9c2c92d 100644
> --- a/include/grub/cache.h
> +++ b/include/grub/cache.h
> @@ -34,7 +34,7 @@ void EXPORT_FUNC(grub_arch_sync_caches) (void *address,
> grub_size_t len);
>  #endif
>
>  #ifndef GRUB_MACHINE_EMU
> -#if defined (__aarch64__) || defined (__ia64__) || defined (__powerpc__)
> || \
> +#if defined (__aarch64__) || defined (__powerpc__) || \
>      defined (__sparc__)
>
>  #elif defined (__i386__) || defined (__x86_64__)
> diff --git a/include/grub/dl.h b/include/grub/dl.h
> index acb4d42327d78ebd..7b4841b0be54bdc3 100644
> --- a/include/grub/dl.h
> +++ b/include/grub/dl.h
> @@ -271,21 +271,11 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void
> *ehdr,
>  void grub_arch_dl_init_linker (void);
>  #endif
>
> -#define GRUB_IA64_DL_TRAMP_ALIGN 16
> -#define GRUB_IA64_DL_GOT_ALIGN 16
> -
> -grub_err_t
> -grub_ia64_dl_get_tramp_got_size (const void *ehdr, grub_size_t *tramp,
> -                                grub_size_t *got);
>  grub_err_t
>  grub_arm64_dl_get_tramp_got_size (const void *ehdr, grub_size_t *tramp,
>                                   grub_size_t *got);
>
> -#if defined (__ia64__)
> -#define GRUB_ARCH_DL_TRAMP_ALIGN GRUB_IA64_DL_TRAMP_ALIGN
> -#define GRUB_ARCH_DL_GOT_ALIGN GRUB_IA64_DL_GOT_ALIGN
> -#define grub_arch_dl_get_tramp_got_size grub_ia64_dl_get_tramp_got_size
> -#elif defined (__aarch64__)
> +#if defined (__aarch64__)
>  #define grub_arch_dl_get_tramp_got_size grub_arm64_dl_get_tramp_got_size
>  #else
>  grub_err_t
> diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
> index 98c4ff177e19f0fa..57743cd8dcb5b0ad 100644
> --- a/include/grub/efi/pe32.h
> +++ b/include/grub/efi/pe32.h
> @@ -84,7 +84,6 @@ struct grub_pe32_coff_header
>  };
>
>  #define GRUB_PE32_MACHINE_I386                 0x14c
> -#define GRUB_PE32_MACHINE_IA64                 0x200
>  #define GRUB_PE32_MACHINE_X86_64               0x8664
>  #define GRUB_PE32_MACHINE_ARMTHUMB_MIXED       0x01c2
>  #define GRUB_PE32_MACHINE_ARM64                        0xAA64
> @@ -304,7 +303,6 @@ struct grub_pe32_fixup_block
>  #define GRUB_PE32_REL_BASED_ARM_MOV32T  7
>  #define GRUB_PE32_REL_BASED_RISCV_LOW12I 7
>  #define GRUB_PE32_REL_BASED_RISCV_LOW12S 8
> -#define GRUB_PE32_REL_BASED_IA64_IMM64 9
>  #define GRUB_PE32_REL_BASED_DIR64      10
>  #define GRUB_PE32_REL_BASED_HIGH3ADJ   11
>
> diff --git a/include/grub/elf.h b/include/grub/elf.h
> index e6f073bc90331cd4..10d9a119928c730c 100644
> --- a/include/grub/elf.h
> +++ b/include/grub/elf.h
> @@ -2233,115 +2233,6 @@ typedef Elf32_Addr Elf32_Conflict;
>  /* Keep this the last entry.  */
>  #define R_ARM_NUM              256
>
> -/* IA-64 specific declarations.  */
> -
> -/* Processor specific flags for the Ehdr e_flags field.  */
> -#define EF_IA_64_MASKOS                0x0000000f      /* os-specific
> flags */
> -#define EF_IA_64_ABI64         0x00000010      /* 64-bit ABI */
> -#define EF_IA_64_ARCH          0xff000000      /* arch. version mask */
> -
> -/* Processor specific values for the Phdr p_type field.  */
> -#define PT_IA_64_ARCHEXT       (PT_LOPROC + 0) /* arch extension bits */
> -#define PT_IA_64_UNWIND                (PT_LOPROC + 1) /* ia64 unwind
> bits */
> -
> -/* Processor specific flags for the Phdr p_flags field.  */
> -#define PF_IA_64_NORECOV       0x80000000      /* spec insns w/o recover=
y
> */
> -
> -/* Processor specific values for the Shdr sh_type field.  */
> -#define SHT_IA_64_EXT          (SHT_LOPROC + 0) /* extension bits */
> -#define SHT_IA_64_UNWIND       (SHT_LOPROC + 1) /* unwind bits */
> -
> -/* Processor specific flags for the Shdr sh_flags field.  */
> -#define SHF_IA_64_SHORT                0x10000000      /* section near g=
p
> */
> -#define SHF_IA_64_NORECOV      0x20000000      /* spec insns w/o recover=
y
> */
> -
> -/* Processor specific values for the Dyn d_tag field.  */
> -#define DT_IA_64_PLT_RESERVE   (DT_LOPROC + 0)
> -#define DT_IA_64_NUM           1
> -
> -/* IA-64 relocations.  */
> -#define R_IA64_NONE            0x00    /* none */
> -#define R_IA64_IMM14           0x21    /* symbol + addend, add imm14 */
> -#define R_IA64_IMM22           0x22    /* symbol + addend, add imm22 */
> -#define R_IA64_IMM64           0x23    /* symbol + addend, mov imm64 */
> -#define R_IA64_DIR32MSB                0x24    /* symbol + addend, data4
> MSB */
> -#define R_IA64_DIR32LSB                0x25    /* symbol + addend, data4
> LSB */
> -#define R_IA64_DIR64MSB                0x26    /* symbol + addend, data8
> MSB */
> -#define R_IA64_DIR64LSB                0x27    /* symbol + addend, data8
> LSB */
> -#define R_IA64_GPREL22         0x2a    /* @gprel(sym + add), add imm22 *=
/
> -#define R_IA64_GPREL64I                0x2b    /* @gprel(sym + add), mov
> imm64 */
> -#define R_IA64_GPREL32MSB      0x2c    /* @gprel(sym + add), data4 MSB *=
/
> -#define R_IA64_GPREL32LSB      0x2d    /* @gprel(sym + add), data4 LSB *=
/
> -#define R_IA64_GPREL64MSB      0x2e    /* @gprel(sym + add), data8 MSB *=
/
> -#define R_IA64_GPREL64LSB      0x2f    /* @gprel(sym + add), data8 LSB *=
/
> -#define R_IA64_LTOFF22         0x32    /* @ltoff(sym + add), add imm22 *=
/
> -#define R_IA64_LTOFF64I                0x33    /* @ltoff(sym + add), mov
> imm64 */
> -#define R_IA64_PLTOFF22                0x3a    /* @pltoff(sym + add), ad=
d
> imm22 */
> -#define R_IA64_PLTOFF64I       0x3b    /* @pltoff(sym + add), mov imm64 =
*/
> -#define R_IA64_PLTOFF64MSB     0x3e    /* @pltoff(sym + add), data8 MSB =
*/
> -#define R_IA64_PLTOFF64LSB     0x3f    /* @pltoff(sym + add), data8 LSB =
*/
> -#define R_IA64_FPTR64I         0x43    /* @fptr(sym + add), mov imm64 */
> -#define R_IA64_FPTR32MSB       0x44    /* @fptr(sym + add), data4 MSB */
> -#define R_IA64_FPTR32LSB       0x45    /* @fptr(sym + add), data4 LSB */
> -#define R_IA64_FPTR64MSB       0x46    /* @fptr(sym + add), data8 MSB */
> -#define R_IA64_FPTR64LSB       0x47    /* @fptr(sym + add), data8 LSB */
> -#define R_IA64_PCREL60B                0x48    /* @pcrel(sym + add), brl
> */
> -#define R_IA64_PCREL21B                0x49    /* @pcrel(sym + add), ptb=
,
> call */
> -#define R_IA64_PCREL21M                0x4a    /* @pcrel(sym + add),
> chk.s */
> -#define R_IA64_PCREL21F                0x4b    /* @pcrel(sym + add),
> fchkf */
> -#define R_IA64_PCREL32MSB      0x4c    /* @pcrel(sym + add), data4 MSB *=
/
> -#define R_IA64_PCREL32LSB      0x4d    /* @pcrel(sym + add), data4 LSB *=
/
> -#define R_IA64_PCREL64MSB      0x4e    /* @pcrel(sym + add), data8 MSB *=
/
> -#define R_IA64_PCREL64LSB      0x4f    /* @pcrel(sym + add), data8 LSB *=
/
> -#define R_IA64_LTOFF_FPTR22    0x52    /* @ltoff(@fptr(s+a)), imm22 */
> -#define R_IA64_LTOFF_FPTR64I   0x53    /* @ltoff(@fptr(s+a)), imm64 */
> -#define R_IA64_LTOFF_FPTR32MSB 0x54    /* @ltoff(@fptr(s+a)), data4 MSB =
*/
> -#define R_IA64_LTOFF_FPTR32LSB 0x55    /* @ltoff(@fptr(s+a)), data4 LSB =
*/
> -#define R_IA64_LTOFF_FPTR64MSB 0x56    /* @ltoff(@fptr(s+a)), data8 MSB =
*/
> -#define R_IA64_LTOFF_FPTR64LSB 0x57    /* @ltoff(@fptr(s+a)), data8 LSB =
*/
> -#define R_IA64_SEGREL32MSB     0x5c    /* @segrel(sym + add), data4 MSB =
*/
> -#define R_IA64_SEGREL32LSB     0x5d    /* @segrel(sym + add), data4 LSB =
*/
> -#define R_IA64_SEGREL64MSB     0x5e    /* @segrel(sym + add), data8 MSB =
*/
> -#define R_IA64_SEGREL64LSB     0x5f    /* @segrel(sym + add), data8 LSB =
*/
> -#define R_IA64_SECREL32MSB     0x64    /* @secrel(sym + add), data4 MSB =
*/
> -#define R_IA64_SECREL32LSB     0x65    /* @secrel(sym + add), data4 LSB =
*/
> -#define R_IA64_SECREL64MSB     0x66    /* @secrel(sym + add), data8 MSB =
*/
> -#define R_IA64_SECREL64LSB     0x67    /* @secrel(sym + add), data8 LSB =
*/
> -#define R_IA64_REL32MSB                0x6c    /* data 4 + REL */
> -#define R_IA64_REL32LSB                0x6d    /* data 4 + REL */
> -#define R_IA64_REL64MSB                0x6e    /* data 8 + REL */
> -#define R_IA64_REL64LSB                0x6f    /* data 8 + REL */
> -#define R_IA64_LTV32MSB                0x74    /* symbol + addend, data4
> MSB */
> -#define R_IA64_LTV32LSB                0x75    /* symbol + addend, data4
> LSB */
> -#define R_IA64_LTV64MSB                0x76    /* symbol + addend, data8
> MSB */
> -#define R_IA64_LTV64LSB                0x77    /* symbol + addend, data8
> LSB */
> -#define R_IA64_PCREL21BI       0x79    /* @pcrel(sym + add), 21bit inst =
*/
> -#define R_IA64_PCREL22         0x7a    /* @pcrel(sym + add), 22bit inst =
*/
> -#define R_IA64_PCREL64I                0x7b    /* @pcrel(sym + add),
> 64bit inst */
> -#define R_IA64_IPLTMSB         0x80    /* dynamic reloc, imported PLT,
> MSB */
> -#define R_IA64_IPLTLSB         0x81    /* dynamic reloc, imported PLT,
> LSB */
> -#define R_IA64_COPY            0x84    /* copy relocation */
> -#define R_IA64_SUB             0x85    /* Addend and symbol difference *=
/
> -#define R_IA64_LTOFF22X                0x86    /* LTOFF22, relaxable.  *=
/
> -#define R_IA64_LDXMOV          0x87    /* Use of LTOFF22X.  */
> -#define R_IA64_TPREL14         0x91    /* @tprel(sym + add), imm14 */
> -#define R_IA64_TPREL22         0x92    /* @tprel(sym + add), imm22 */
> -#define R_IA64_TPREL64I                0x93    /* @tprel(sym + add),
> imm64 */
> -#define R_IA64_TPREL64MSB      0x96    /* @tprel(sym + add), data8 MSB *=
/
> -#define R_IA64_TPREL64LSB      0x97    /* @tprel(sym + add), data8 LSB *=
/
> -#define R_IA64_LTOFF_TPREL22   0x9a    /* @ltoff(@tprel(s+a)), imm2 */
> -#define R_IA64_DTPMOD64MSB     0xa6    /* @dtpmod(sym + add), data8 MSB =
*/
> -#define R_IA64_DTPMOD64LSB     0xa7    /* @dtpmod(sym + add), data8 LSB =
*/
> -#define R_IA64_LTOFF_DTPMOD22  0xaa    /* @ltoff(@dtpmod(sym + add)),
> imm22 */
> -#define R_IA64_DTPREL14                0xb1    /* @dtprel(sym + add),
> imm14 */
> -#define R_IA64_DTPREL22                0xb2    /* @dtprel(sym + add),
> imm22 */
> -#define R_IA64_DTPREL64I       0xb3    /* @dtprel(sym + add), imm64 */
> -#define R_IA64_DTPREL32MSB     0xb4    /* @dtprel(sym + add), data4 MSB =
*/
> -#define R_IA64_DTPREL32LSB     0xb5    /* @dtprel(sym + add), data4 LSB =
*/
> -#define R_IA64_DTPREL64MSB     0xb6    /* @dtprel(sym + add), data8 MSB =
*/
> -#define R_IA64_DTPREL64LSB     0xb7    /* @dtprel(sym + add), data8 LSB =
*/
> -#define R_IA64_LTOFF_DTPREL22  0xba    /* @ltoff(@dtprel(s+a)), imm22 */
> -
>  /* SH specific declarations */
>
>  /* SH relocs.  */
> diff --git a/include/grub/ia64/efi/memory.h
> b/include/grub/ia64/efi/memory.h
> deleted file mode 100644
> index 2c64918e3f711610..0000000000000000
> --- a/include/grub/ia64/efi/memory.h
> +++ /dev/null
> @@ -1,6 +0,0 @@
> -#ifndef GRUB_MEMORY_CPU_HEADER
> -#include <grub/efi/memory.h>
> -
> -#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffff
> -
> -#endif /* ! GRUB_MEMORY_CPU_HEADER */
> diff --git a/include/grub/ia64/efi/time.h b/include/grub/ia64/efi/time.h
> deleted file mode 100644
> index 897ce9c00738b834..0000000000000000
> --- a/include/grub/ia64/efi/time.h
> +++ /dev/null
> @@ -1,23 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2008  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -#ifndef GRUB_MACHINE_TIME_HEADER
> -#define GRUB_MACHINE_TIME_HEADER       1
> -
> -#include <grub/efi/time.h>
> -
> -#endif /* ! GRUB_MACHINE_TIME_HEADER */
> diff --git a/include/grub/ia64/kernel.h b/include/grub/ia64/kernel.h
> deleted file mode 100644
> index c5496a00b65afbad..0000000000000000
> --- a/include/grub/ia64/kernel.h
> +++ /dev/null
> @@ -1,25 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2010  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#ifndef GRUB_CPU_KERNEL_HEADER
> -#define GRUB_CPU_KERNEL_HEADER   1
> -
> -#define GRUB_MOD_ALIGN 0x1
> -#define GRUB_MOD_GAP   0x0
> -
> -#endif /* ! GRUB_CPU_KERNEL_HEADER */
> diff --git a/include/grub/ia64/reloc.h b/include/grub/ia64/reloc.h
> deleted file mode 100644
> index 45c8fba2728ce5b3..0000000000000000
> --- a/include/grub/ia64/reloc.h
> +++ /dev/null
> @@ -1,44 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2013  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#ifndef GRUB_IA64_RELOC_H
> -#define GRUB_IA64_RELOC_H 1
> -
> -struct grub_ia64_trampoline;
> -
> -void
> -grub_ia64_add_value_to_slot_20b (grub_addr_t addr, grub_uint32_t value);
> -void
> -grub_ia64_add_value_to_slot_21 (grub_addr_t addr, grub_uint32_t value);
> -void
> -grub_ia64_set_immu64 (grub_addr_t addr, grub_uint64_t value);
> -void
> -grub_ia64_make_trampoline (struct grub_ia64_trampoline *tr, grub_uint64_=
t
> addr);
> -
> -struct grub_ia64_trampoline
> -{
> -  /* nop.m */
> -  grub_uint8_t nop[5];
> -  /* movl r15 =3D addr*/
> -  grub_uint8_t addr_hi[6];
> -  grub_uint8_t e0;
> -  grub_uint8_t addr_lo[4];
> -  grub_uint8_t jump[0x20];
> -};
> -
> -#endif
> diff --git a/include/grub/ia64/setjmp.h b/include/grub/ia64/setjmp.h
> deleted file mode 100644
> index 0a62113795ef49b3..0000000000000000
> --- a/include/grub/ia64/setjmp.h
> +++ /dev/null
> @@ -1,28 +0,0 @@
> -/* Define the machine-dependent type `jmp_buf'.  Linux/IA-64 version.
> -   Copyright (C) 1999, 2000, 2008 Free Software Foundation, Inc.
> -   Contributed by David Mosberger-Tang <davidm@hpl.hp.com>.
> -
> -   The GNU C Library is free software; you can redistribute it and/or
> -   modify it under the terms of the GNU Library General Public License a=
s
> -   published by the Free Software Foundation; either version 2 of the
> -   License, or (at your option) any later version.
> -
> -   The GNU C Library is distributed in the hope that it will be useful,
> -   but WITHOUT ANY WARRANTY; without even the implied warranty of
> -   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
> -   Library General Public License for more details.
> -
> -   You should have received a copy of the GNU Library General Public
> -   License along with the GNU C Library; see the file COPYING.LIB.  If
> not,
> -   write to the Free Software Foundation, Inc., 59 Temple Place - Suite
> 330,
> -   Boston, MA 02111-1307, USA.  */
> -
> -/* User code must not depend on the internal representation of jmp_buf. =
*/
> -
> -#define _JBLEN 70
> -
> -/* the __jmp_buf element type should be __float80 per ABI... */
> -typedef long grub_jmp_buf[_JBLEN] __attribute__ ((aligned (16))); /*
> guarantees 128-bit alignment! */
> -
> -int grub_setjmp (grub_

--000000000000a30f0005fb728fef
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I still have my itanium in the closet and check newer ver=
sions of GRUB with it</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le jeu. 11 mai 2023, 14:07, Ard Biesheuvel &lt;<a href=
=3D"mailto:ardb@kernel.org">ardb@kernel.org</a>&gt; a =C3=A9crit=C2=A0:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">Itanium IA-64 support is obsolete, and=
 implements its own flavor of EFI<br>
boot that deviates from other architectures. Given that IA64 is unused<br>
and unmaintained, it makes no sense to pretend that the EFI changes we<br>
are making are tested or supported on IA64, so let&#39;s just get rid of it=
.<br>
<br>
Signed-off-by: Ard Biesheuvel &lt;<a href=3D"mailto:ardb@kernel.org" target=
=3D"_blank" rel=3D"noreferrer">ardb@kernel.org</a>&gt;<br>
---<br>
=C2=A0.travis.yml=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A07 +-<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0|=C2=A0 =C2=A01 -<br>
=C2=A0<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A08 -<br>
=C2=A0docs/grub-dev.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0gentpl.py=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A06 +-<br>
=C2=A0grub-core/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 =C2=A06 -<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 15 -<br=
>
=C2=A0grub-core/commands/file.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 33=
 --<br>
=C2=A0grub-core/kern/dl.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0|=C2=A0 12 -<br>
=C2=A0grub-core/kern/emu/cache.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A04=
 +-<br>
=C2=A0grub-core/kern/emu/cache_s.S=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<b=
r>
=C2=A0grub-core/kern/emu/lite.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A03 -<br>
=C2=A0grub-core/kern/ia64/cache.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 35 --<b=
r>
=C2=A0grub-core/kern/ia64/dl.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 150 ----=
-<br>
=C2=A0grub-core/kern/ia64/dl_helper.c=C2=A0 =C2=A0| 241 --------<br>
=C2=A0grub-core/kern/ia64/efi/init.c=C2=A0 =C2=A0 |=C2=A0 80 ---<br>
=C2=A0grub-core/kern/ia64/efi/startup.S |=C2=A0 44 --<br>
=C2=A0grub-core/kern/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 =C2=A02 +-<br>
=C2=A0grub-core/lib/efi/halt.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A02 +-<br>
=C2=A0grub-core/lib/ia64/longjmp.S=C2=A0 =C2=A0 =C2=A0 | 162 ------<br>
=C2=A0grub-core/lib/ia64/setjmp.S=C2=A0 =C2=A0 =C2=A0 =C2=A0| 177 ------<br=
>
=C2=A0grub-core/lib/setjmp.S=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 =C2=A03 -<br>
=C2=A0grub-core/loader/ia64/efi/linux.c | 607 --------------------<br>
=C2=A0include/grub/cache.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
|=C2=A0 =C2=A02 +-<br>
=C2=A0include/grub/dl.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0|=C2=A0 12 +-<br>
=C2=A0include/grub/efi/pe32.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A02 -<br>
=C2=A0include/grub/elf.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | 109 ----<br>
=C2=A0include/grub/ia64/efi/memory.h=C2=A0 =C2=A0 |=C2=A0 =C2=A06 -<br>
=C2=A0include/grub/ia64/efi/time.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 23 -<br>
=C2=A0include/grub/ia64/kernel.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 25 -<br=
>
=C2=A0include/grub/ia64/reloc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 44=
 --<br>
=C2=A0include/grub/ia64/setjmp.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 28 -<br=
>
=C2=A0include/grub/ia64/time.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 28=
 -<br>
=C2=A0include/grub/ia64/types.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 32=
 --<br>
=C2=A0include/grub/misc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0|=C2=A0 =C2=A02 +-<br>
=C2=A0include/grub/util/install.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A01=
 -<br>
=C2=A0include/grub/util/mkimage.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02=
 -<br>
=C2=A0tests/<a href=3D"http://core_compress_test.in" rel=3D"noreferrer nore=
ferrer" target=3D"_blank">core_compress_test.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A02 +-<br>
=C2=A0util/grub-install-common.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A01=
 -<br>
=C2=A0util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0|=C2=A0 16 -<br>
=C2=A0util/grub-mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0|=C2=A0 =C2=A01 -<br>
=C2=A0util/grub-mkimagexx.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
| 175 +-----<br>
=C2=A0util/grub-mknetdir.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
|=C2=A0 =C2=A01 -<br>
=C2=A0util/grub-mkrescue.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
|=C2=A0 =C2=A07 -<br>
=C2=A0util/grub-module-verifier.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 22 -<br=
>
=C2=A0util/mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 |=C2=A0 17 -<br>
=C2=A047 files changed, 16 insertions(+), 2146 deletions(-)<br>
<br>
diff --git a/.travis.yml b/.travis.yml<br>
index 4bd05a30a27ad15c..7bea51b2f0c4da89 100644<br>
--- a/.travis.yml<br>
+++ b/.travis.yml<br>
@@ -23,7 +23,7 @@ addons:<br>
=C2=A0env:<br>
=C2=A0 =C2=A0global:<br>
=C2=A0 =C2=A0 =C2=A0# Include all cross toolchain paths, so we can just cal=
l them later down.<br>
-=C2=A0 =C2=A0 - PATH=3D/tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin:/=
tmp/cross/gcc-8.1.0-nolibc/aarch64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/ar=
m-linux-gnueabi/bin:/tmp/cross/gcc-8.1.0-nolibc/ia64-linux/bin:/tmp/cross/g=
cc-8.1.0-nolibc/mips64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/powerpc64-linu=
x/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv32-linux/bin:/tmp/cross/gcc-8.1.0-no=
libc/riscv64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/sparc64-linux/bin<br>
+=C2=A0 =C2=A0 - PATH=3D/tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin:/=
tmp/cross/gcc-8.1.0-nolibc/aarch64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/ar=
m-linux-gnueabi/bin:/tmp/cross/gcc-8.1.0-nolibc/mips64-linux/bin:/tmp/cross=
/gcc-8.1.0-nolibc/powerpc64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv32-l=
inux/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv64-linux/bin:/tmp/cross/gcc-8.1.0=
-nolibc/sparc64-linux/bin<br>
<br>
=C2=A0before_script:<br>
=C2=A0 =C2=A0# Install necessary toolchains based on $CROSS_TARGETS variabl=
e.<br>
@@ -44,7 +44,6 @@ script:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0arch=3D${target%-*};<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0[ &quot;$arch&quot; =3D &quot;arm64&quot; ] &amp=
;&amp; arch=3Daarch64-linux;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0[ &quot;$arch&quot; =3D &quot;arm&quot; ] &amp;&=
amp; arch=3Darm-linux-gnueabi;<br>
-=C2=A0 =C2=A0 =C2=A0 [ &quot;$arch&quot; =3D &quot;ia64&quot; ] &amp;&amp;=
 arch=3Dia64-linux;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0[ &quot;$arch&quot; =3D &quot;mipsel&quot; ] &am=
p;&amp; arch=3Dmips64-linux;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0[ &quot;$arch&quot; =3D &quot;powerpc&quot; ] &a=
mp;&amp; arch=3Dpowerpc64-linux;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0[ &quot;$arch&quot; =3D &quot;riscv32&quot; ] &a=
mp;&amp; arch=3Driscv32-linux;<br>
@@ -83,10 +82,6 @@ matrix:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0env:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0- GRUB_TARGETS=3D&quot;sparc64-ieee1275&q=
uot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0- CROSS_TARGETS=3D&quot;sparc64-linux&quo=
t;<br>
-=C2=A0 =C2=A0 - name: &quot;ia64&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 env:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 - GRUB_TARGETS=3D&quot;ia64-efi&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 - CROSS_TARGETS=3D&quot;ia64-linux&quot;<br>
=C2=A0 =C2=A0 =C2=A0- name: &quot;mips&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0env:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0- GRUB_TARGETS=3D&quot;mips-arc mipsel-ar=
c mipsel-qemu_mips mips-qemu_mips&quot;<br>
diff --git a/Makefile.util.def b/Makefile.util.def<br>
index beaef1168f0d09b0..ae9e628e5c85b751 100644<br>
--- a/Makefile.util.def<br>
+++ b/Makefile.util.def<br>
@@ -160,7 +160,6 @@ library =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/io/gzio.c;<br>
=C2=A0 =C2=A0common =3D grub-core/io/xzio.c;<br>
=C2=A0 =C2=A0common =3D grub-core/io/lzopio.c;<br>
-=C2=A0 common =3D grub-core/kern/ia64/dl_helper.c;<br>
=C2=A0 =C2=A0common =3D grub-core/kern/arm/dl_helper.c;<br>
=C2=A0 =C2=A0common =3D grub-core/kern/arm64/dl_helper.c;<br>
=C2=A0 =C2=A0common =3D grub-core/lib/minilzo/minilzo.c;<br>
diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" =
target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D=
"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
index ca42ff8f73182511..789e5658e4d9ab9e 100644<br>
--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
+++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
@@ -141,7 +141,6 @@ if test &quot;x$with_platform&quot; =3D x; then<br>
=C2=A0 =C2=A0 =C2=A0sparc64-*) platform=3Dieee1275 ;;<br>
=C2=A0 =C2=A0 =C2=A0mipsel-*) platform=3Dloongson ;;<br>
=C2=A0 =C2=A0 =C2=A0mips-*) platform=3Darc ;;<br>
-=C2=A0 =C2=A0 ia64-*) platform=3Defi ;;<br>
=C2=A0 =C2=A0 =C2=A0arm-*) platform=3Duboot ;;<br>
=C2=A0 =C2=A0 =C2=A0arm64-*) platform=3Defi ;;<br>
=C2=A0 =C2=A0 =C2=A0riscv32-*) platform=3Defi ;;<br>
@@ -180,7 +179,6 @@ case &quot;$target_cpu&quot;-&quot;$platform&quot; in<b=
r>
=C2=A0 =C2=A0i386-qemu) ;;<br>
=C2=A0 =C2=A0powerpc-ieee1275) ;;<br>
=C2=A0 =C2=A0sparc64-ieee1275) ;;<br>
-=C2=A0 ia64-efi) ;;<br>
=C2=A0 =C2=A0mips-qemu_mips) ;;<br>
=C2=A0 =C2=A0mips-qemu-mips) platform=3Dqemu_mips;;<br>
=C2=A0 =C2=A0mips-arc) ;;<br>
@@ -890,11 +888,6 @@ if test x&quot;$platform&quot; !=3D xemu ; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])]=
,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0[grub_cv_target_cc_soft_float=3D&quot;-march=3Drv64imac_zi=
csr_zifencei -mabi=3Dlp64&quot;], [])<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
-=C2=A0 =C2=A0 if test &quot;x$target_cpu&quot; =3D xia64; then<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0CFLAGS=3D&quot;$TARGET_CFLAGS -mno-inline-float=
-divide -mno-inline-sqrt -Werror&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])]=
,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 [grub_cv_target_cc_soft_float=3D&quot;-mno-inline-float-divide -=
mno-inline-sqrt&quot;], [])<br>
-=C2=A0 =C2=A0 fi<br>
=C2=A0 =C2=A0 =C2=A0if test &quot;x$target_cpu&quot; =3D xsh4; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 CFLAGS=3D&quot;$TARGET_CFLAGS -m4-nofpu -Werror=
&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])]=
,<br>
@@ -1997,7 +1990,6 @@ AM_CONDITIONAL([COND_arm_coreboot], [test x$target_cp=
u =3D xarm -a x$platform =3D xc<br>
=C2=A0AM_CONDITIONAL([COND_arm_efi], [test x$target_cpu =3D xarm -a x$platf=
orm =3D xefi])<br>
=C2=A0AM_CONDITIONAL([COND_arm64], [test x$target_cpu =3D xarm64 ])<br>
=C2=A0AM_CONDITIONAL([COND_arm64_efi], [test x$target_cpu =3D xarm64 -a x$p=
latform =3D xefi])<br>
-AM_CONDITIONAL([COND_ia64_efi], [test x$target_cpu =3D xia64 -a x$platform=
 =3D xefi])<br>
=C2=A0AM_CONDITIONAL([COND_i386_pc], [test x$target_cpu =3D xi386 -a x$plat=
form =3D xpc])<br>
=C2=A0AM_CONDITIONAL([COND_i386_efi], [test x$target_cpu =3D xi386 -a x$pla=
tform =3D xefi])<br>
=C2=A0AM_CONDITIONAL([COND_i386_qemu], [test x$target_cpu =3D xi386 -a x$pl=
atform =3D xqemu])<br>
diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi<br>
index 31eb99ea29943c39..ab68676b03814cfc 100644<br>
--- a/docs/grub-dev.texi<br>
+++ b/docs/grub-dev.texi<br>
@@ -753,7 +753,7 @@ ones (sorry that this list is duplicated):<br>
=C2=A0GRUB_PLATFORMS =3D [ &quot;emu&quot;, &quot;i386_pc&quot;, &quot;i386=
_efi&quot;, &quot;i386_qemu&quot;, &quot;i386_coreboot&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;i386_multiboot&quot;, &quot;i386_ieee1275&quot;, &quot;x86_64_efi&quot;,<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;mips_loongson&quot;, &quot;sparc64_ieee1275&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
;powerpc_ieee1275&quot;, &quot;mips_arc&quot;, &quot;ia64_efi&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
;powerpc_ieee1275&quot;, &quot;mips_arc&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;mips_qemu_mips&quot;, &quot;s390_mainframe&quot; ]<br>
=C2=A0@end example<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index a3e9ce2d1ac7e780..c0b7f832f79f7c16 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -6848,7 +6848,7 @@ X86 support is summarised in the following table. ``Y=
es&#39;&#39; means that the kernel<br>
=C2=A0@item Requires ACPI<br>
=C2=A0@end enumerate<br>
<br>
-PowerPC, IA64 and Sparc64 ports support only Linux. MIPS port supports Lin=
ux<br>
+PowerPC and Sparc64 ports support only Linux. MIPS port supports Linux<br>
=C2=A0and multiboot2.<br>
<br>
=C2=A0@section Boot tests<br>
diff --git a/gentpl.py b/gentpl.py<br>
index 88abe5b0a119321c..2b5ead8afad95cd7 100644<br>
--- a/gentpl.py<br>
+++ b/gentpl.py<br>
@@ -30,7 +30,7 @@ GRUB_PLATFORMS =3D [ &quot;emu&quot;, &quot;i386_pc&quot;=
, &quot;i386_efi&quot;, &quot;i386_qemu&quot;, &quot;i386_coreboot&quot;,<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;i386_multiboot&quot;, &quot;i386_ieee1275&quot;, &quot;x86_64_efi&quot;,<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;i386_xen&quot;, &quot;x86_64_xen&quot;, &quot;i386_xen_pvh&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;mips_loongson&quot;, &quot;sparc64_ieee1275&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
;powerpc_ieee1275&quot;, &quot;mips_arc&quot;, &quot;ia64_efi&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
;powerpc_ieee1275&quot;, &quot;mips_arc&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;mips_qemu_mips&quot;, &quot;arm_uboot&quot;, &quot;arm_efi&quot;, &quot;ar=
m64_efi&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot=
;arm_coreboot&quot;, &quot;riscv32_efi&quot;, &quot;riscv64_efi&quot; ]<br>
<br>
@@ -51,7 +51,7 @@ GROUPS[&quot;riscv32&quot;]=C2=A0 =3D [ &quot;riscv32_efi=
&quot; ]<br>
=C2=A0GROUPS[&quot;riscv64&quot;]=C2=A0 =3D [ &quot;riscv64_efi&quot; ]<br>
<br>
=C2=A0# Groups based on firmware<br>
-GROUPS[&quot;efi&quot;]=C2=A0 =3D [ &quot;i386_efi&quot;, &quot;x86_64_efi=
&quot;, &quot;ia64_efi&quot;, &quot;arm_efi&quot;, &quot;arm64_efi&quot;,<b=
r>
+GROUPS[&quot;efi&quot;]=C2=A0 =3D [ &quot;i386_efi&quot;, &quot;x86_64_efi=
&quot;, &quot;arm_efi&quot;, &quot;arm64_efi&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;=
riscv32_efi&quot;, &quot;riscv64_efi&quot; ]<br>
=C2=A0GROUPS[&quot;ieee1275&quot;]=C2=A0 =C2=A0=3D [ &quot;i386_ieee1275&qu=
ot;, &quot;sparc64_ieee1275&quot;, &quot;powerpc_ieee1275&quot; ]<br>
=C2=A0GROUPS[&quot;uboot&quot;] =3D [ &quot;arm_uboot&quot; ]<br>
@@ -83,7 +83,7 @@ GROUPS[&quot;fdt&quot;] =3D [ &quot;arm64_efi&quot;, &quo=
t;arm_uboot&quot;, &quot;arm_efi&quot;, &quot;riscv32_efi&quot;, &quot;risc=
v64_e<br>
<br>
=C2=A0# Needs software helpers for division<br>
=C2=A0# Must match GRUB_DIVISION_IN_SOFTWARE in misc.h<br>
-GROUPS[&quot;softdiv&quot;] =3D GROUPS[&quot;arm&quot;] + [&quot;ia64_efi&=
quot;] + GROUPS[&quot;riscv32&quot;]<br>
+GROUPS[&quot;softdiv&quot;] =3D GROUPS[&quot;arm&quot;] + GROUPS[&quot;ris=
cv32&quot;]<br>
=C2=A0GROUPS[&quot;no_softdiv&quot;]=C2=A0 =C2=A0=3D GRUB_PLATFORMS[:]<br>
=C2=A0for i in GROUPS[&quot;softdiv&quot;]: GROUPS[&quot;no_softdiv&quot;].=
remove(i)<br>
<br>
diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am<br>
index 80e7a83edf9ba3aa..6feecfdef0db6385 100644<br>
--- a/grub-core/Makefile.am<br>
+++ b/grub-core/Makefile.am<br>
@@ -188,12 +188,6 @@ KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/ac=
pi.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/i386/pmtimer.h<br=
>
=C2=A0endif<br>
<br>
-if COND_ia64_efi<br>
-KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/efi.h<br>
-KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/disk.h<br>
-KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/acpi.h<br>
-endif<br>
-<br>
=C2=A0if COND_mips<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_builddir)/include/grub/cpu/kernel.h<br=
>
=C2=A0endif<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 801df7c21de663ec..9194be1d4f796bd7 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -57,10 +57,6 @@ kernel =3D {<br>
=C2=A0 =C2=A0x86_64_efi_ldflags=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &#39;-Wl,-r&#=
39;;<br>
=C2=A0 =C2=A0x86_64_efi_stripflags=C2=A0 =C2=A0 =3D &#39;--strip-unneeded -=
K start -R .note -R .comment -R .note.gnu.gold-version&#39;;<br>
<br>
-=C2=A0 ia64_efi_cflags =3D &#39;-fshort-wchar -fno-builtin -fpic -minline-=
int-divide-max-throughput&#39;;<br>
-=C2=A0 ia64_efi_ldflags =3D &#39;-Wl,-r&#39;;<br>
-=C2=A0 ia64_efi_stripflags =3D &#39;--strip-unneeded -K start -R .note -R =
.comment -R .note.gnu.gold-version&#39;;<br>
-<br>
=C2=A0 =C2=A0arm_efi_cflags=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &#3=
9;-fshort-wchar&#39;;<br>
=C2=A0 =C2=A0arm_efi_ldflags=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D &#39;-Wl=
,-r&#39;;<br>
=C2=A0 =C2=A0arm_efi_stripflags=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &#39;--strip-=
unneeded -K start -R .note -R .comment -R .note.gnu.gold-version&#39;;<br>
@@ -252,12 +248,6 @@ kernel =3D {<br>
=C2=A0 =C2=A0i386_xen_pvh =3D kern/xen/init.c;<br>
=C2=A0 =C2=A0i386_xen_pvh =3D term/xen/console.c;<br>
<br>
-=C2=A0 ia64_efi =3D kern/ia64/efi/startup.S;<br>
-=C2=A0 ia64_efi =3D kern/ia64/efi/init.c;<br>
-=C2=A0 ia64_efi =3D kern/ia64/dl.c;<br>
-=C2=A0 ia64_efi =3D kern/ia64/dl_helper.c;<br>
-=C2=A0 ia64_efi =3D kern/ia64/cache.c;<br>
-<br>
=C2=A0 =C2=A0arm_efi =3D kern/arm/efi/init.c;<br>
=C2=A0 =C2=A0arm_efi =3D kern/efi/fdt.c;<br>
<br>
@@ -837,7 +827,6 @@ module =3D {<br>
=C2=A0 =C2=A0enable =3D sparc64_ieee1275;<br>
=C2=A0 =C2=A0enable =3D powerpc_ieee1275;<br>
=C2=A0 =C2=A0enable =3D mips_arc;<br>
-=C2=A0 enable =3D ia64_efi;<br>
=C2=A0 =C2=A0enable =3D arm_efi;<br>
=C2=A0 =C2=A0enable =3D arm64_efi;<br>
=C2=A0 =C2=A0enable =3D arm_uboot;<br>
@@ -1730,8 +1719,6 @@ module =3D {<br>
=C2=A0 =C2=A0extra_dist =3D lib/x86_64/setjmp.S;<br>
=C2=A0 =C2=A0extra_dist =3D lib/sparc64/setjmp.S;<br>
=C2=A0 =C2=A0extra_dist =3D lib/powerpc/setjmp.S;<br>
-=C2=A0 extra_dist =3D lib/ia64/setjmp.S;<br>
-=C2=A0 extra_dist =3D lib/ia64/longjmp.S;<br>
=C2=A0 =C2=A0extra_dist =3D lib/arm/setjmp.S;<br>
=C2=A0 =C2=A0extra_dist =3D lib/arm64/setjmp.S;<br>
=C2=A0 =C2=A0extra_dist =3D lib/riscv/setjmp.S;<br>
@@ -1831,7 +1818,6 @@ module =3D {<br>
=C2=A0 =C2=A0mips =3D loader/mips/linux.c;<br>
=C2=A0 =C2=A0powerpc_ieee1275 =3D loader/powerpc/ieee1275/linux.c;<br>
=C2=A0 =C2=A0sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;<br>
-=C2=A0 ia64_efi =3D loader/ia64/efi/linux.c;<br>
=C2=A0 =C2=A0arm_coreboot =3D loader/arm/linux.c;<br>
=C2=A0 =C2=A0arm_efi =3D loader/efi/linux.c;<br>
=C2=A0 =C2=A0arm_uboot =3D loader/arm/linux.c;<br>
@@ -1929,7 +1915,6 @@ module =3D {<br>
<br>
=C2=A0 =C2=A0enable =3D x86;<br>
=C2=A0 =C2=A0enable =3D i386_xen_pvh;<br>
-=C2=A0 enable =3D ia64_efi;<br>
=C2=A0 =C2=A0enable =3D arm_efi;<br>
=C2=A0 =C2=A0enable =3D arm64_efi;<br>
=C2=A0 =C2=A0enable =3D riscv32_efi;<br>
diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c<br>
index 7c13e976b505b3bf..574353491296e48a 100644<br>
--- a/grub-core/commands/file.c<br>
+++ b/grub-core/commands/file.c<br>
@@ -52,8 +52,6 @@ static const struct grub_arg_option options[] =3D {<br>
=C2=A0 =C2=A0 N_(&quot;Check if FILE is ARM Linux&quot;), 0, 0},<br>
=C2=A0 =C2=A0{&quot;is-arm64-linux&quot;, 0, 0,<br>
=C2=A0 =C2=A0 N_(&quot;Check if FILE is ARM64 Linux&quot;), 0, 0},<br>
-=C2=A0 {&quot;is-ia64-linux&quot;, 0, 0,<br>
-=C2=A0 =C2=A0N_(&quot;Check if FILE is IA64 Linux&quot;), 0, 0},<br>
=C2=A0 =C2=A0{&quot;is-mips-linux&quot;, 0, 0,<br>
=C2=A0 =C2=A0 N_(&quot;Check if FILE is MIPS Linux&quot;), 0, 0},<br>
=C2=A0 =C2=A0{&quot;is-mipsel-linux&quot;, 0, 0,<br>
@@ -84,8 +82,6 @@ static const struct grub_arg_option options[] =3D {<br>
=C2=A0 =C2=A0 N_(&quot;Check if FILE is i386 EFI file&quot;), 0, 0},<br>
=C2=A0 =C2=A0{&quot;is-x86_64-efi&quot;, 0, 0,<br>
=C2=A0 =C2=A0 N_(&quot;Check if FILE is x86_64 EFI file&quot;), 0, 0},<br>
-=C2=A0 {&quot;is-ia64-efi&quot;, 0, 0,<br>
-=C2=A0 =C2=A0N_(&quot;Check if FILE is IA64 EFI file&quot;), 0, 0},<br>
=C2=A0 =C2=A0{&quot;is-arm64-efi&quot;, 0, 0,<br>
=C2=A0 =C2=A0 N_(&quot;Check if FILE is ARM64 EFI file&quot;), 0, 0},<br>
=C2=A0 =C2=A0{&quot;is-arm-efi&quot;, 0, 0,<br>
@@ -116,7 +112,6 @@ enum<br>
=C2=A0 =C2=A0IS_MULTIBOOT2,<br>
=C2=A0 =C2=A0IS_ARM_LINUX,<br>
=C2=A0 =C2=A0IS_ARM64_LINUX,<br>
-=C2=A0 IS_IA64_LINUX,<br>
=C2=A0 =C2=A0IS_MIPS_LINUX,<br>
=C2=A0 =C2=A0IS_MIPSEL_LINUX,<br>
=C2=A0 =C2=A0IS_SPARC64_LINUX,<br>
@@ -190,30 +185,6 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, c=
har **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 case IS_IA64_LINUX:<br>
-=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0Elf64_Ehdr ehdr;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_file_read (file, &amp;ehdr, sizeof (eh=
dr)) !=3D sizeof (ehdr))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ehdr.e_ident[EI_MAG0] !=3D ELFMAG0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| ehdr.e_ident[EI_MAG1] !=3D ELF=
MAG1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| ehdr.e_ident[EI_MAG2] !=3D ELF=
MAG2<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| ehdr.e_ident[EI_MAG3] !=3D ELF=
MAG3<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| ehdr.e_ident[EI_VERSION] !=3D =
EV_CURRENT<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| ehdr.e_version !=3D EV_CURRENT=
)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ehdr.e_ident[EI_CLASS] !=3D ELFCLASS64<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| ehdr.e_ident[EI_DATA] !=3D ELF=
DATA2LSB<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| ehdr.e_machine !=3D grub_cpu_t=
o_le16_compile_time (EM_IA_64))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D 1;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0case IS_SPARC64_LINUX:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
@@ -623,10 +594,6 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, c=
har **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; coff_head.machine !=3D=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cpu_to_le16_compile_time (GR=
UB_PE32_MACHINE_X86_64))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (type =3D=3D IS_IA_EFI<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; coff_head.machine !=3D=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le16_compile_time (GR=
UB_PE32_MACHINE_IA64))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (type =3D=3D IS_ARM64_EFI<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; coff_head.machine !=3D=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cpu_to_le16_compile_time (GR=
UB_PE32_MACHINE_ARM64))<br>
diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c<br>
index e447fd0fab4e303b..b3009fce4a3cae93 100644<br>
--- a/grub-core/kern/dl.c<br>
+++ b/grub-core/kern/dl.c<br>
@@ -391,18 +391,6 @@ grub_dl_resolve_symbols (grub_dl_t mod, Elf_Ehdr *e)<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case STT_FUNC:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sym-&gt;st_value +=3D (Elf_Addr) grub_dl=
_get_section_addr (mod,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sym-&gt;st_shndx);<br>
-#ifdef __ia64__<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FIXME: free descriptor =
once it&#39;s not used anymore. */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char **desc;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0desc =3D grub_malloc (2 * =
sizeof (char *));<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!desc)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0desc[0] =3D (void *) sym-&=
gt;st_value;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0desc[1] =3D mod-&gt;base;<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sym-&gt;st_value =3D (grub=
_addr_t) desc;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (bind !=3D STB_LOCAL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_dl_register_symbol (name=
, (void *) sym-&gt;st_value, 1, mod))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
diff --git a/grub-core/kern/emu/cache.c b/grub-core/kern/emu/cache.c<br>
index 113682cc42c1d6e8..0fdb763a57bd006a 100644<br>
--- a/grub-core/kern/emu/cache.c<br>
+++ b/grub-core/kern/emu/cache.c<br>
@@ -4,9 +4,7 @@<br>
<br>
=C2=A0#include &lt;grub/cache.h&gt;<br>
<br>
-#if defined(__ia64__)<br>
-#include &quot;../ia64/cache.c&quot;<br>
-#elif defined (__arm__) || defined (__aarch64__)<br>
+#if defined (__arm__) || defined (__aarch64__)<br>
<br>
=C2=A0void __clear_cache (void *beg, void *end);<br>
<br>
diff --git a/grub-core/kern/emu/cache_s.S b/grub-core/kern/emu/cache_s.S<br=
>
index 6885ffd69bde2b59..2ad520474ea28609 100644<br>
--- a/grub-core/kern/emu/cache_s.S<br>
+++ b/grub-core/kern/emu/cache_s.S<br>
@@ -13,7 +13,7 @@<br>
=C2=A0#include &quot;../sparc64/cache.S&quot;<br>
=C2=A0#elif defined(__powerpc__)<br>
=C2=A0#include &quot;../powerpc/cache.S&quot;<br>
-#elif defined(__ia64__) || defined(__arm__) || defined(__aarch64__) || \<b=
r>
+#elif defined(__arm__) || defined(__aarch64__) || \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0defined(__mips__) || defined(__riscv)<br>
=C2=A0#else<br>
=C2=A0#error &quot;No target cpu type is defined&quot;<br>
diff --git a/grub-core/kern/emu/lite.c b/grub-core/kern/emu/lite.c<br>
index b327d4e418841bc1..81baec907669dcd3 100644<br>
--- a/grub-core/kern/emu/lite.c<br>
+++ b/grub-core/kern/emu/lite.c<br>
@@ -15,9 +15,6 @@<br>
=C2=A0#include &quot;../mips/dl.c&quot;<br>
=C2=A0#elif defined(__powerpc__)<br>
=C2=A0#include &quot;../powerpc/dl.c&quot;<br>
-#elif defined(__ia64__)<br>
-#include &quot;../ia64/dl_helper.c&quot;<br>
-#include &quot;../ia64/dl.c&quot;<br>
=C2=A0#elif defined(__arm__)<br>
=C2=A0#include &quot;../arm/dl_helper.c&quot;<br>
=C2=A0#include &quot;../arm/dl.c&quot;<br>
diff --git a/grub-core/kern/ia64/cache.c b/grub-core/kern/ia64/cache.c<br>
deleted file mode 100644<br>
index 13efd308f7158943..0000000000000000<br>
--- a/grub-core/kern/ia64/cache.c<br>
+++ /dev/null<br>
@@ -1,35 +0,0 @@<br>
-/* init.c - initialize an ia64-based EFI system */<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2008=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-#include &lt;grub/types.h&gt;<br>
-#include &lt;grub/cache.h&gt;<br>
-<br>
-void<br>
-grub_arch_sync_caches (void *address, grub_size_t len)<br>
-{<br>
-=C2=A0 /* Cache line length is at least 32.=C2=A0 */<br>
-=C2=A0 len +=3D (grub_uint64_t)address &amp; 0x1f;<br>
-=C2=A0 grub_uint64_t a =3D (grub_uint64_t)address &amp; ~0x1f;<br>
-<br>
-=C2=A0 /* Flush data.=C2=A0 */<br>
-=C2=A0 for (len =3D (len + 31) &amp; ~0x1f; len &gt; 0; len -=3D 0x20, a +=
=3D 0x20)<br>
-=C2=A0 =C2=A0 asm volatile (&quot;fc.i %0&quot; : : &quot;r&quot; (a));<br=
>
-=C2=A0 /* Sync and serialize.=C2=A0 Maybe extra.=C2=A0 */<br>
-=C2=A0 asm volatile (&quot;;; sync.i;; srlz.i;;&quot;);<br>
-}<br>
diff --git a/grub-core/kern/ia64/dl.c b/grub-core/kern/ia64/dl.c<br>
deleted file mode 100644<br>
index db59300fea3ceec9..0000000000000000<br>
--- a/grub-core/kern/ia64/dl.c<br>
+++ /dev/null<br>
@@ -1,150 +0,0 @@<br>
-/* dl.c - arch-dependent part of loadable module support */<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2002,2004,2005,2007,2009=C2=A0 Free Software Founda=
tion, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-#include &lt;grub/dl.h&gt;<br>
-#include &lt;grub/elf.h&gt;<br>
-#include &lt;grub/misc.h&gt;<br>
-#include &lt;grub/err.h&gt;<br>
-#include &lt;grub/mm.h&gt;<br>
-#include &lt;grub/i18n.h&gt;<br>
-#include &lt;grub/ia64/reloc.h&gt;<br>
-<br>
-#define MASK19 ((1 &lt;&lt; 19) - 1)<br>
-#define MASK20 ((1 &lt;&lt; 20) - 1)<br>
-<br>
-/* Check if EHDR is a valid ELF header.=C2=A0 */<br>
-grub_err_t<br>
-grub_arch_dl_check_header (void *ehdr)<br>
-{<br>
-=C2=A0 Elf_Ehdr *e =3D ehdr;<br>
-<br>
-=C2=A0 /* Check the magic numbers.=C2=A0 */<br>
-=C2=A0 if (e-&gt;e_ident[EI_CLASS] !=3D ELFCLASS64<br>
-=C2=A0 =C2=A0 =C2=A0 || e-&gt;e_ident[EI_DATA] !=3D ELFDATA2LSB<br>
-=C2=A0 =C2=A0 =C2=A0 || e-&gt;e_machine !=3D EM_IA_64)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_OS, N_(&quot;invalid arch-de=
pendent ELF magic&quot;));<br>
-<br>
-=C2=A0 return GRUB_ERR_NONE;<br>
-}<br>
-<br>
-#pragma GCC diagnostic ignored &quot;-Wcast-align&quot;<br>
-<br>
-/* Relocate symbols.=C2=A0 */<br>
-grub_err_t<br>
-grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Elf_Shdr *s, grub_dl_segment_t seg)<br>
-{<br>
-=C2=A0 Elf_Rela *rel, *max;<br>
-<br>
-=C2=A0 for (rel =3D (Elf_Rela *) ((char *) ehdr + s-&gt;sh_offset),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 max =3D (Elf_Rela *) ((char *) rel + s-&gt;sh_=
size);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rel &lt; max;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rel =3D (Elf_Rela *) ((char *) rel + s-&gt;sh_e=
ntsize))<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_addr_t addr;<br>
-=C2=A0 =C2=A0 =C2=A0 Elf_Sym *sym;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_uint64_t value;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (seg-&gt;size &lt; (rel-&gt;r_offset &amp; ~3))<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_MODULE,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &quot;reloc offset is out of the segment&quot;);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 addr =3D (grub_addr_t) seg-&gt;addr + rel-&gt;r_offse=
t;<br>
-=C2=A0 =C2=A0 =C2=A0 sym =3D (Elf_Sym *) ((char *) mod-&gt;symtab<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 + mod-&gt;symsize * ELF_R_SYM (rel-&gt;r_info));<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 /* On the PPC the value does not have an explicit<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 addend, add it.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 value =3D sym-&gt;st_value + rel-&gt;r_addend;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 switch (ELF_R_TYPE (rel-&gt;r_info))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_PCREL21B:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_int64_t noff;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ELF_ST_TYPE (sym-&gt;st_info)=
 =3D=3D STT_FUNC)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_ia64_tr=
ampoline *tr =3D mod-&gt;trampptr;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ia64_make_tram=
poline (tr, value);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0noff =3D ((char *) =
tr - (char *) (addr &amp; ~3)) &gt;&gt; 4;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mod-&gt;trampptr =
=3D tr + 1;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0noff =3D ((char *) value -=
 (char *) (addr &amp; ~3)) &gt;&gt; 4;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((noff &amp; ~MASK19) &amp;&am=
p; ((-noff) &amp; ~MASK19))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ER=
R_BAD_MODULE,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;jump offset too big (%lx)&quot=
;, noff);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ia64_add_value_to_slot_20b (=
addr, noff);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_SEGREL64LSB:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(grub_uint64_t *) addr +=3D value - (gr=
ub_addr_t) seg-&gt;addr;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_FPTR64LSB:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_DIR64LSB:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(grub_uint64_t *) addr +=3D value;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_PCREL64LSB:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(grub_uint64_t *) addr +=3D value - add=
r;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_GPREL64I:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ia64_set_immu64 (addr, value - (gru=
b_addr_t) mod-&gt;base);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_GPREL22:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((value - (grub_addr_t) mod-&gt;base)=
 &amp; ~MASK20)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_M=
ODULE,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;gprel offset too big (%lx)&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 value - (grub_addr_t) mod-&gt;base);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ia64_add_value_to_slot_21 (addr, va=
lue - (grub_addr_t) mod-&gt;base);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_LTOFF22X:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_LTOFF22:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ELF_ST_TYPE (sym-&gt;st_info) =3D=3D=
 STT_FUNC)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0value =3D *(grub_uint64_t *) sym-=
&gt;st_value + rel-&gt;r_addend;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Fallthrough.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_LTOFF_FPTR22:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t *gpptr =3D mod-&gt;=
gotptr;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*gpptr =3D value;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (((grub_addr_t) gpptr - (grub_=
addr_t) mod-&gt;base) &amp; ~MASK20)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ER=
R_BAD_MODULE,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;gprel offset too big (%lx)&quo=
t;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_addr_t) gpptr - (grub_addr_t) =
mod-&gt;base);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ia64_add_value_to_slot_21 (a=
ddr, (grub_addr_t) gpptr - (grub_addr_t) mod-&gt;base);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mod-&gt;gotptr =3D gpptr + 1;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* We treat LTOFF22X as LTOFF22, so we c=
an ignore LDXMOV.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_LDXMOV:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char rel_info[17]; /* log16(2^64)=
 =3D 16, plus NUL. */<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_snprintf (rel_info, sizeof (=
rel_info) - 1, &quot;%&quot; PRIxGRUB_UINT64_T,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 ELF_R_TYPE (rel-&gt;r_info));<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NOT_I=
MPLEMENTED_YET,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;relocation 0x%s is not implemented=
 yet&quot;), rel_info);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 return GRUB_ERR_NONE;<br>
-}<br>
diff --git a/grub-core/kern/ia64/dl_helper.c b/grub-core/kern/ia64/dl_helpe=
r.c<br>
deleted file mode 100644<br>
index 05a0a68db7a1263c..0000000000000000<br>
--- a/grub-core/kern/ia64/dl_helper.c<br>
+++ /dev/null<br>
@@ -1,241 +0,0 @@<br>
-/* dl.c - arch-dependent part of loadable module support */<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2002,2004,2005,2007,2009=C2=A0 Free Software Founda=
tion, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-#include &lt;grub/dl.h&gt;<br>
-#include &lt;grub/elf.h&gt;<br>
-#include &lt;grub/misc.h&gt;<br>
-#include &lt;grub/err.h&gt;<br>
-#include &lt;grub/mm.h&gt;<br>
-#include &lt;grub/i18n.h&gt;<br>
-#include &lt;grub/ia64/reloc.h&gt;<br>
-<br>
-#pragma GCC diagnostic ignored &quot;-Wcast-align&quot;<br>
-<br>
-#define MASK20 ((1 &lt;&lt; 20) - 1)<br>
-#define MASK3 (~(grub_addr_t) 3)<br>
-<br>
-void<br>
-grub_ia64_set_immu64 (grub_addr_t addr, grub_uint64_t val)<br>
-{<br>
-=C2=A0 /* Copied from binutils.=C2=A0 */<br>
-=C2=A0 grub_uint64_t *ptr =3D ((grub_uint64_t *) (addr &amp; MASK3));<br>
-=C2=A0 grub_uint64_t t0, t1;<br>
-<br>
-=C2=A0 t0 =3D grub_le_to_cpu64 (ptr[0]);<br>
-=C2=A0 t1 =3D grub_le_to_cpu64 (ptr[1]);<br>
-<br>
-=C2=A0 /* tmpl/s: bits=C2=A0 0.. 5 in t0<br>
-=C2=A0 =C2=A0 =C2=A0slot 0: bits=C2=A0 5..45 in t0<br>
-=C2=A0 =C2=A0 =C2=A0slot 1: bits 46..63 in t0, bits 0..22 in t1<br>
-=C2=A0 =C2=A0 =C2=A0slot 2: bits 23..63 in t1 */<br>
-<br>
-=C2=A0 /* First, clear the bits that form the 64 bit constant.=C2=A0 */<br=
>
-=C2=A0 t0 &amp;=3D ~(0x3ffffLL &lt;&lt; 46);<br>
-=C2=A0 t1 &amp;=3D ~(0x7fffffLL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| ((=C2=A0 (0x07fLL &lt;&lt; 13) | (0x1f=
fLL &lt;&lt; 27)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| (0x01fLL &lt;&lt;=
 22) | (0x001LL &lt;&lt; 21)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| (0x001LL &lt;&lt;=
 36)) &lt;&lt; 23));<br>
-<br>
-=C2=A0 t0 |=3D ((val &gt;&gt; 22) &amp; 0x03ffffLL) &lt;&lt; 46;=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* 18 lsbs of imm41 */<br>
-=C2=A0 t1 |=3D ((val &gt;&gt; 40) &amp; 0x7fffffLL) &lt;&lt;=C2=A0 0;=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* 23 msbs of imm41 */<br>
-=C2=A0 t1 |=3D (=C2=A0 (((val &gt;&gt;=C2=A0 0) &amp; 0x07f) &lt;&lt; 13)=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* imm7b */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | (((val &gt;&gt;=C2=A0 7) &amp; 0x1ff)=
 &lt;&lt; 27)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* imm9d */<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | (((val &gt;&gt; 16) &amp; 0x01f) &lt;=
&lt; 22)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* imm5c */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | (((val &gt;&gt; 21) &amp; 0x001) &lt;=
&lt; 21)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* ic */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | (((val &gt;&gt; 63) &amp; 0x001) &lt;=
&lt; 36)) &lt;&lt; 23;=C2=A0 =C2=A0 =C2=A0 /* i */<br>
-<br>
-=C2=A0 ptr[0] =3D t0;<br>
-=C2=A0 ptr[1] =3D t1;<br>
-}<br>
-<br>
-void<br>
-grub_ia64_add_value_to_slot_20b (grub_addr_t addr, grub_uint32_t value)<br=
>
-{<br>
-=C2=A0 grub_uint32_t val;<br>
-=C2=A0 switch (addr &amp; 3)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 case 0:<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((gru=
b_uint8_t *)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (addr &amp; MASK3) + 2)));<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D (((((val &amp; MASK20) + value) &amp; MASK20)=
 &lt;&lt; 2)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| (val &amp; ~(MASK20 &lt;&lt; 2)=
));<br>
-=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned32 (((grub_uint8_t *) (addr &amp; M=
ASK3) + 2),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le32 (val));<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 case 1:<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((gru=
b_uint8_t *)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (addr &amp; MASK3) + 7)));<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D ((((((val &gt;&gt; 3) &amp; MASK20) + value) =
&amp; MASK20) &lt;&lt; 3)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| (val &amp; ~(MASK20 &lt;&lt; 3)=
));<br>
-=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned32 (((grub_uint8_t *) (addr &amp; M=
ASK3) + 7),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le32 (val));<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 case 2:<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((gru=
b_uint8_t *)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (addr &amp; MASK3) + 12)));<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D ((((((val &gt;&gt; 4) &amp; MASK20) + value) =
&amp; MASK20) &lt;&lt; 4)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| (val &amp; ~(MASK20 &lt;&lt; 4)=
));<br>
-=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned32 (((grub_uint8_t *) (addr &amp; M=
ASK3) + 12),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le32 (val));<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 }<br>
-}<br>
-<br>
-#define MASKF21 ( ((1 &lt;&lt; 23) - 1) &amp; ~((1 &lt;&lt; 7) | (1 &lt;&l=
t; 8)) )<br>
-<br>
-static grub_uint32_t<br>
-add_value_to_slot_21_real (grub_uint32_t a, grub_uint32_t value)<br>
-{<br>
-=C2=A0 grub_uint32_t high, mid, low, c;<br>
-=C2=A0 low=C2=A0 =3D (a &amp; 0x00007f);<br>
-=C2=A0 mid=C2=A0 =3D (a &amp; 0x7fc000) &gt;&gt; 7;<br>
-=C2=A0 high =3D (a &amp; 0x003e00) &lt;&lt; 7;<br>
-=C2=A0 c =3D (low | mid | high) + value;<br>
-=C2=A0 return (c &amp; 0x7f) | ((c &lt;&lt; 7) &amp; 0x7fc000) | ((c &gt;&=
gt; 7) &amp; 0x0003e00); //0x003e00<br>
-}<br>
-<br>
-void<br>
-grub_ia64_add_value_to_slot_21 (grub_addr_t addr, grub_uint32_t value)<br>
-{<br>
-=C2=A0 grub_uint32_t val;<br>
-=C2=A0 switch (addr &amp; 3)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 case 0:<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((gru=
b_uint8_t *)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (addr &amp; MASK3) + 2)));<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D ((add_value_to_slot_21_real (((val &gt;&gt; 2=
) &amp; MASKF21), value)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp; MASKF21) &lt;&lt; 2)=
 | (val &amp; ~(MASKF21 &lt;&lt; 2));<br>
-=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned32 (((grub_uint8_t *) (addr &amp; M=
ASK3) + 2),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le32 (val));<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 case 1:<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((gru=
b_uint8_t *)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (addr &amp; MASK3) + 7)));<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D ((add_value_to_slot_21_real (((val &gt;&gt; 3=
) &amp; MASKF21), value)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp; MASKF21) &lt;&lt; 3)=
 | (val &amp; ~(MASKF21 &lt;&lt; 3));<br>
-=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned32 (((grub_uint8_t *) (addr &amp; M=
ASK3) + 7),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le32 (val));<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 case 2:<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D grub_le_to_cpu32 (grub_get_unaligned32 (((gru=
b_uint8_t *)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (addr &amp; MASK3) + 12)));<br>
-=C2=A0 =C2=A0 =C2=A0 val =3D ((add_value_to_slot_21_real (((val &gt;&gt; 4=
) &amp; MASKF21), value)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp; MASKF21) &lt;&lt; 4)=
 | (val &amp; ~(MASKF21 &lt;&lt; 4));<br>
-=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned32 (((grub_uint8_t *) (addr &amp; M=
ASK3) + 12),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le32 (val));<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 }<br>
-}<br>
-<br>
-static const grub_uint8_t nopm[5] =3D<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 /* [MLX]=C2=A0 =C2=A0 =C2=A0 =C2=A0nop.m 0x0 */<br>
-=C2=A0 =C2=A0 0x05, 0x00, 0x00, 0x00, 0x01<br>
-=C2=A0 };<br>
-<br>
-#ifdef GRUB_UTIL<br>
-static grub_uint8_t jump[0x20] =3D<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 /* [MMI]=C2=A0 =C2=A0 =C2=A0 =C2=A0add r15=3Dr15,r1;; */<br>
-=C2=A0 =C2=A0 0x0b, 0x78, 0x3c, 0x02, 0x00, 0x20,<br>
-=C2=A0 =C2=A0 /* ld8 r16=3D[r15],8 */<br>
-=C2=A0 =C2=A0 0x00, 0x41, 0x3c, 0x30, 0x28, 0xc0,<br>
-=C2=A0 =C2=A0 /* mov r14=3Dr1;; */<br>
-=C2=A0 =C2=A0 0x01, 0x08, 0x00, 0x84,<br>
-=C2=A0 =C2=A0 /*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[MIB]=C2=A0 =C2=A0 =C2=
=A0 =C2=A0ld8 r1=3D[r15] */<br>
-=C2=A0 =C2=A0 0x11, 0x08, 0x00, 0x1e, 0x18, 0x10,<br>
-=C2=A0 =C2=A0 /* mov b6=3Dr16 */<br>
-=C2=A0 =C2=A0 0x60, 0x80, 0x04, 0x80, 0x03, 0x00,<br>
-=C2=A0 =C2=A0 /* br.few b6;; */<br>
-=C2=A0 =C2=A0 0x60, 0x00, 0x80, 0x00<br>
-=C2=A0 };<br>
-#else<br>
-static const grub_uint8_t jump[0x20] =3D<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 /* ld8 r16=3D[r15],8 */<br>
-=C2=A0 =C2=A0 0x02, 0x80, 0x20, 0x1e, 0x18, 0x14,<br>
-=C2=A0 =C2=A0 /* mov r14=3Dr1;; */<br>
-=C2=A0 =C2=A0 0xe0, 0x00, 0x04, 0x00, 0x42, 0x00,<br>
-=C2=A0 =C2=A0 /* nop.i 0x0 */<br>
-=C2=A0 =C2=A0 0x00, 0x00, 0x04, 0x00,<br>
-=C2=A0 =C2=A0 /* ld8 r1=3D[r15] */<br>
-=C2=A0 =C2=A0 0x11, 0x08, 0x00, 0x1e, 0x18, 0x10,<br>
-=C2=A0 =C2=A0 /* mov b6=3Dr16 */<br>
-=C2=A0 =C2=A0 0x60, 0x80, 0x04, 0x80, 0x03, 0x00,<br>
-=C2=A0 =C2=A0 /* br.few b6;; */<br>
-=C2=A0 =C2=A0 0x60, 0x00, 0x80, 0x00<br>
-=C2=A0 };<br>
-#endif<br>
-<br>
-void<br>
-grub_ia64_make_trampoline (struct grub_ia64_trampoline *tr, grub_uint64_t =
addr)<br>
-{<br>
-=C2=A0 grub_memcpy (tr-&gt;nop, nopm, sizeof (tr-&gt;nop));<br>
-=C2=A0 tr-&gt;addr_hi[0] =3D ((addr &amp; 0xc00000) &gt;&gt; 16);<br>
-=C2=A0 tr-&gt;addr_hi[1] =3D (addr &gt;&gt; 24) &amp; 0xff;<br>
-=C2=A0 tr-&gt;addr_hi[2] =3D (addr &gt;&gt; 32) &amp; 0xff;<br>
-=C2=A0 tr-&gt;addr_hi[3] =3D (addr &gt;&gt; 40) &amp; 0xff;<br>
-=C2=A0 tr-&gt;addr_hi[4] =3D (addr &gt;&gt; 48) &amp; 0xff;<br>
-=C2=A0 tr-&gt;addr_hi[5] =3D (addr &gt;&gt; 56) &amp; 0xff;<br>
-=C2=A0 tr-&gt;e0 =3D 0xe0;<br>
-=C2=A0 tr-&gt;addr_lo[0] =3D ((addr &amp; 0x000f) &lt;&lt; 4) | 0x01;<br>
-=C2=A0 tr-&gt;addr_lo[1] =3D (((addr &amp; 0x0070) &gt;&gt; 4) | ((addr &a=
mp; 0x070000) &gt;&gt; 11)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| ((a=
ddr &amp; 0x200000) &gt;&gt; 17));<br>
-=C2=A0 tr-&gt;addr_lo[2] =3D ((addr &amp; 0x1f80) &gt;&gt; 5) | ((addr &am=
p; 0x180000) &gt;&gt; 19);<br>
-=C2=A0 tr-&gt;addr_lo[3] =3D ((addr &amp; 0xe000) &gt;&gt; 13) | 0x60;<br>
-=C2=A0 grub_memcpy (tr-&gt;jump, jump, sizeof (tr-&gt;jump));<br>
-}<br>
-<br>
-grub_err_t<br>
-grub_ia64_dl_get_tramp_got_size (const void *ehdr, grub_size_t *tramp,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t *got)<br>
-{<br>
-=C2=A0 const Elf64_Ehdr *e =3D ehdr;<br>
-=C2=A0 grub_size_t cntt =3D 0, cntg =3D 0;<br>
-=C2=A0 const Elf64_Shdr *s;<br>
-=C2=A0 unsigned i;<br>
-<br>
-=C2=A0 for (i =3D 0, s =3D (Elf64_Shdr *) ((char *) e + grub_le_to_cpu64 (=
e-&gt;e_shoff));<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0i &lt; grub_le_to_cpu16 (e-&gt;e_shnum);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0i++, s =3D (Elf64_Shdr *) ((char *) s + grub_le=
_to_cpu16 (e-&gt;e_shentsize)))<br>
-=C2=A0 =C2=A0 if (s-&gt;sh_type =3D=3D grub_cpu_to_le32_compile_time (SHT_=
RELA))<br>
-=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0const Elf64_Rela *rel, *max;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0for (rel =3D (Elf64_Rela *) ((char *) e + grub_=
le_to_cpu64 (s-&gt;sh_offset)),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 max =3D (const Elf64_Rela=
 *) ((char *) rel + grub_le_to_cpu64 (s-&gt;sh_size));<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rel &lt; max; rel =3D (const Elf=
64_Rela *) ((char *) rel + grub_le_to_cpu64 (s-&gt;sh_entsize)))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0switch (ELF64_R_TYPE (grub_le_to_cpu64 (=
rel-&gt;r_info)))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_PCREL21B:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cntt++;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_LTOFF_FPTR22:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_LTOFF22X:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case R_IA64_LTOFF22:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cntg++;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 *tramp =3D cntt * sizeof (struct grub_ia64_trampoline);<br>
-=C2=A0 *got =3D cntg * sizeof (grub_uint64_t);<br>
-<br>
-=C2=A0 return GRUB_ERR_NONE;<br>
-}<br>
-<br>
diff --git a/grub-core/kern/ia64/efi/init.c b/grub-core/kern/ia64/efi/init.=
c<br>
deleted file mode 100644<br>
index f1965571b1dc0dce..0000000000000000<br>
--- a/grub-core/kern/ia64/efi/init.c<br>
+++ /dev/null<br>
@@ -1,80 +0,0 @@<br>
-/* init.c - initialize an ia64-based EFI system */<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2008=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-#include &lt;grub/types.h&gt;<br>
-#include &lt;grub/misc.h&gt;<br>
-#include &lt;grub/mm.h&gt;<br>
-#include &lt;grub/time.h&gt;<br>
-#include &lt;grub/err.h&gt;<br>
-#include &lt;grub/dl.h&gt;<br>
-#include &lt;grub/kernel.h&gt;<br>
-#include &lt;grub/efi/efi.h&gt;<br>
-#include &lt;grub/loader.h&gt;<br>
-<br>
-static grub_uint64_t divisor =3D 1;<br>
-<br>
-static grub_uint64_t<br>
-get_itc (void)<br>
-{<br>
-=C2=A0 grub_uint64_t ret;<br>
-=C2=A0 asm volatile (&quot;mov %0=3Dar.itc&quot; : &quot;=3Dr&quot; (ret))=
;<br>
-=C2=A0 return ret;<br>
-}<br>
-<br>
-grub_uint64_t<br>
-grub_rtc_get_time_ms (void)<br>
-{<br>
-=C2=A0 return get_itc () / divisor;<br>
-}<br>
-<br>
-void<br>
-grub_machine_init (void)<br>
-{<br>
-=C2=A0 grub_efi_event_t event;<br>
-=C2=A0 grub_uint64_t before, after;<br>
-=C2=A0 grub_efi_uintn_t idx;<br>
-=C2=A0 grub_efi_init ();<br>
-<br>
-=C2=A0 efi_call_5 (grub_efi_system_table-&gt;boot_services-&gt;create_even=
t,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_EVT_TIMER, GRUB_E=
FI_TPL_CALLBACK, 0, 0, &amp;event);<br>
-<br>
-=C2=A0 before =3D get_itc ();<br>
-=C2=A0 efi_call_3 (grub_efi_system_table-&gt;boot_services-&gt;set_timer, =
event,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_TIMER_RELATIVE, 2=
00000);<br>
-=C2=A0 efi_call_3 (grub_efi_system_table-&gt;boot_services-&gt;wait_for_ev=
ent, 1,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;event, &amp;idx);<br>
-=C2=A0 after =3D get_itc ();<br>
-=C2=A0 efi_call_1 (grub_efi_system_table-&gt;boot_services-&gt;close_event=
, event);<br>
-=C2=A0 divisor =3D (after - before + 5) / 20;<br>
-=C2=A0 if (divisor =3D=3D 0)<br>
-=C2=A0 =C2=A0 divisor =3D 800000;<br>
-=C2=A0 grub_install_get_time_ms (grub_rtc_get_time_ms);<br>
-}<br>
-<br>
-void<br>
-grub_machine_fini (int flags)<br>
-{<br>
-=C2=A0 if (!(flags &amp; GRUB_LOADER_FLAG_NORETURN))<br>
-=C2=A0 =C2=A0 return;<br>
-<br>
-=C2=A0 grub_efi_fini ();<br>
-<br>
-=C2=A0 if (!(flags &amp; GRUB_LOADER_FLAG_EFI_KEEP_ALLOCATED_MEMORY))<br>
-=C2=A0 =C2=A0 grub_efi_memory_fini ();<br>
-}<br>
diff --git a/grub-core/kern/ia64/efi/startup.S b/grub-core/kern/ia64/efi/st=
artup.S<br>
deleted file mode 100644<br>
index d75c6d7cc741d5eb..0000000000000000<br>
--- a/grub-core/kern/ia64/efi/startup.S<br>
+++ /dev/null<br>
@@ -1,44 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2008=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-#include &lt;config.h&gt;<br>
-#include &lt;grub/symbol.h&gt;<br>
-#include &lt;grub/offsets.h&gt;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.text<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.psr abi64<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.psr lsb<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.lsb<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.global _start<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.proc _start<br>
-_start:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0alloc loc0=3Dar.pfs,2,4,0,0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov loc1=3Drp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0addl loc2=3D@gprel(grub_efi_image_handle),gp<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0addl loc3=3D@gprel(grub_efi_system_table),gp<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8 [loc2]=3Din0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8 [loc3]=3Din1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0br.call.sptk.few rp=3Dgrub_main<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.pfs=3Dloc0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov rp=3Dloc1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0br.ret.sptk.few rp<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.endp _start<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index dfae4f9d7897a71d..dad79abf0c6fdebb 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -620,7 +620,7 @@ grub_divmod64 (grub_uint64_t n, grub_uint64_t d, grub_u=
int64_t *r)<br>
=C2=A0 =C2=A0grub_uint64_t q =3D 0;<br>
=C2=A0 =C2=A0grub_uint64_t m =3D 0;<br>
<br>
-=C2=A0 /* ARM and IA64 don&#39;t have a fast 32-bit division.<br>
+=C2=A0 /* ARM doesn&#39;t have a fast 32-bit division.<br>
=C2=A0 =C2=A0 =C2=A0 Using that code would just make us use software divisi=
on routines, calling<br>
=C2=A0 =C2=A0 =C2=A0 ourselves indirectly and hence getting infinite recurs=
ion.<br>
=C2=A0 =C2=A0*/<br>
diff --git a/grub-core/lib/efi/halt.c b/grub-core/lib/efi/halt.c<br>
index 29d41364168eaeba..0b42be6740f246b7 100644<br>
--- a/grub-core/lib/efi/halt.c<br>
+++ b/grub-core/lib/efi/halt.c<br>
@@ -30,7 +30,7 @@ grub_halt (void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_machine_fini (GRUB_LOADER_FLAG_NORETURN |<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0GRUB_LOADER_FLAG_EFI_KEEP_ALLOCATED_MEMORY);<br>
-#if !defined(__ia64__) &amp;&amp; !defined(__arm__) &amp;&amp; !defined(__=
aarch64__) &amp;&amp; \<br>
+#if !defined(__arm__) &amp;&amp; !defined(__aarch64__) &amp;&amp; \<br>
=C2=A0 =C2=A0 =C2=A0!defined(__riscv)<br>
=C2=A0 =C2=A0grub_acpi_halt ();<br>
=C2=A0#endif<br>
diff --git a/grub-core/lib/ia64/longjmp.S b/grub-core/lib/ia64/longjmp.S<br=
>
deleted file mode 100644<br>
index 38afb2243c6b9f87..0000000000000000<br>
--- a/grub-core/lib/ia64/longjmp.S<br>
+++ /dev/null<br>
@@ -1,162 +0,0 @@<br>
-/* Copyright (C) 1999, 2000, 2001, 2002, 2008=C2=A0 Free Software Foundati=
on, Inc.<br>
-=C2=A0 =C2=A0Contributed by David Mosberger-Tang &lt;<a href=3D"mailto:dav=
idm@hpl.hp.com" target=3D"_blank" rel=3D"noreferrer">davidm@hpl.hp.com</a>&=
gt;.<br>
-<br>
-=C2=A0 =C2=A0The GNU C Library is free software; you can redistribute it a=
nd/or<br>
-=C2=A0 =C2=A0modify it under the terms of the GNU Lesser General Public<br=
>
-=C2=A0 =C2=A0License as published by the Free Software Foundation; either<=
br>
-=C2=A0 =C2=A0version 2.1 of the License, or (at your option) any later ver=
sion.<br>
-<br>
-=C2=A0 =C2=A0The GNU C Library is distributed in the hope that it will be =
useful,<br>
-=C2=A0 =C2=A0but WITHOUT ANY WARRANTY; without even the implied warranty o=
f<br>
-=C2=A0 =C2=A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 Se=
e the GNU<br>
-=C2=A0 =C2=A0Lesser General Public License for more details.<br>
-<br>
-=C2=A0 =C2=A0You should have received a copy of the GNU Lesser General Pub=
lic<br>
-=C2=A0 =C2=A0License along with the GNU C Library; if not, write to the Fr=
ee<br>
-=C2=A0 =C2=A0Software Foundation, Inc., 59 Temple Place, Suite 330, Boston=
, MA<br>
-=C2=A0 =C2=A002111-1307 USA.<br>
-<br>
-=C2=A0 =C2=A0Note that __sigsetjmp() did NOT flush the register stack.=C2=
=A0 Instead,<br>
-=C2=A0 =C2=A0we do it here since __longjmp() is usually much less frequent=
ly<br>
-=C2=A0 =C2=A0invoked than __sigsetjmp(). The only difficulty is that __sig=
setjmp()<br>
-=C2=A0 =C2=A0didn&#39;t (and wouldn&#39;t be able to) save ar.rnat either.=
=C2=A0 This is a problem<br>
-=C2=A0 =C2=A0because if we&#39;re not careful, we could end up loading ran=
dom NaT bits.<br>
-=C2=A0 =C2=A0There are two cases:<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0(i)=C2=A0 ar.bsp &lt; ia64_rse_rnat_addr(jmpbuf=
.ar_bsp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ar.rnat contains th=
e desired bits---preserve ar.rnat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0across loadrs and w=
rite to ar.bspstore<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0(ii) ar.bsp &gt;=3D ia64_rse_rnat_addr(jmpbuf.a=
r_bsp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0The desired ar.rnat=
 is stored in<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia64_rse_rnat_addr(=
jmpbuf.ar_bsp).=C2=A0 Load those<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bits into ar.rnat a=
fter setting ar.bspstore. */<br>
-<br>
-<br>
-<br>
-#=C2=A0 =C2=A0 =C2=A0 define=C2=A0 pPos=C2=A0 =C2=A0 p6=C2=A0 =C2=A0 =C2=
=A0 /* is rotate count positive? */<br>
-#=C2=A0 =C2=A0 =C2=A0 define=C2=A0 pNeg=C2=A0 =C2=A0 p7=C2=A0 =C2=A0 =C2=
=A0 /* is rotate count negative? */<br>
-<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/* __longjmp(__jmp_buf buf, int val) */<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.text<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.proc EXT_C(grub_longjmp)<br>
-FUNCTION(grub_longjmp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0alloc r8=3Dar.pfs,2,1,0,0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r27=3Dar.rsc<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0add r2=3D0x98,in0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0// r2 &lt;- &amp;jmpbuf.orig_jmp_buf_addr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8 r8=3D[r2],-16=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0// r8 &lt;- orig_jmp_buf_addr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r10=3Dar.bsp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0and r11=3D~0x3,r27=C2=A0 =C2=A0 =C2=A0 =C2=A0 /=
/ clear ar.rsc.mode<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0flushrs=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// flush dirty regs to backing store (must be first=
 in insn grp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8 r23=3D[r2],8=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 // r23 &lt;- jmpbuf.ar_bsp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0sub r8=3Dr8,in0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0// r8 &lt;- &amp;orig_jmpbuf - &amp;jmpbuf<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8 r25=3D[r2]=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 // r25 &lt;- jmpbuf.ar_unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0extr.u r8=3Dr8,3,6=C2=A0 =C2=A0 =C2=A0 =C2=A0 /=
/ r8 &lt;- (&amp;orig_jmpbuf - &amp;jmpbuf)/8 &amp; 0x3f<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0<a href=3D"http://cmp.lt" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">cmp.lt</a> pNeg,pPos=3Dr8,r0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r2=3Din0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-(pPos) mov r16=3Dr8<br>
-(pNeg) add r16=3D64,r8<br>
-(pPos) sub r17=3D64,r8<br>
-(pNeg) sub r17=3Dr0,r8<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.rsc=3Dr11=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 // put RSE in enforced lazy mode<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0shr.u r8=3Dr25,r16<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0add r3=3D8,in0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 // r3 &lt;- &amp;jmpbuf.r1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0shl r9=3Dr25,r17<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0or r25=3Dr8,r9<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r26=3Dar.rnat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.unat=3Dr25=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0// setup ar.unat (NaT bits for r1, r4-r7, and r12)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.fill.nta sp=3D[r2],16 // r12 (sp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.fill.nta gp=3D[r3],16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0// r1 (gp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0dep r11=3D-1,r23,3,6=C2=A0 =C2=A0 =C2=A0 // r11=
 &lt;- ia64_rse_rnat_addr(jmpbuf.ar_bsp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r16=3D[r2],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// caller&#39;s unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r17=3D[r3],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// fpsr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.fill.nta r4=3D[r2],16 // r4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.fill.nta r5=3D[r3],16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0// r5 (gp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0cmp.geu p8,p0=3Dr10,r11=C2=A0 =C2=A0// p8 &lt;-=
 (ar.bsp &gt;=3D jmpbuf.ar_bsp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.fill.nta r6=3D[r2],16 // r6<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.fill.nta r7=3D[r3],16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0// r7<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.unat=3Dr16=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0// restore caller&#39;s unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.fpsr=3Dr17=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0// restore fpsr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r16=3D[r2],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r17=3D[r3],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-(p8)=C2=A0 =C2=A0ld8 r26=3D[r11]=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/=
/ r26 &lt;- *ia64_rse_rnat_addr(jmpbuf.ar_bsp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.bspstore=3Dr23=C2=A0 =C2=A0 =C2=A0// res=
tore ar.bspstore<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r18=3D[r2],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b2<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r19=3D[r3],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b3<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r20=3D[r2],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r21=3D[r3],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b5<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r11=3D[r2],16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// ar.pfs<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r22=3D[r3],56=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// <a href=3D"http://ar.lc" rel=3D"noreferrer noref=
errer" target=3D"_blank">ar.lc</a><br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ld8.nta r24=3D[r2],32=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// pr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov b0=3Dr16<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f2=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f3=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov b1=3Dr17<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f4=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f5=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov b2=3Dr18<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f16=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f17=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov b3=3Dr19<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f18=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f19=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov b4=3Dr20<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f20=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f21=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov b5=3Dr21<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f22=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f23=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov <a href=3D"http://ar.lc" rel=3D"noreferrer =
noreferrer" target=3D"_blank">ar.lc</a>=3Dr22<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f24=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f25=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0cmp.eq p8,p9=3D0,in1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f26=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f27=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.pfs=3Dr11<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f28=3D[r2],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f29=3D[r3],32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f30=3D[r2]<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ldf.fill.nta f31=3D[r3]<br>
-(p8)=C2=A0 =C2=A0mov r8=3D1<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.rnat=3Dr26=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0// restore ar.rnat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.rsc=3Dr27=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 // restore ar.rsc<br>
-(p9)=C2=A0 =C2=A0mov r8=3Din1<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0invala=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 // virt. -&gt; phys. regnum mapping may change<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov pr=3Dr24,-1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0br.ret.dptk.few rp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.endp EXT_C(grub_longjmp)<br>
diff --git a/grub-core/lib/ia64/setjmp.S b/grub-core/lib/ia64/setjmp.S<br>
deleted file mode 100644<br>
index a0382d83d602d9b4..0000000000000000<br>
--- a/grub-core/lib/ia64/setjmp.S<br>
+++ /dev/null<br>
@@ -1,177 +0,0 @@<br>
-/* Copyright (C) 1999, 2000, 2001, 2002, 2008 Free Software Foundation, In=
c.<br>
-=C2=A0 =C2=A0Contributed by David Mosberger-Tang &lt;<a href=3D"mailto:dav=
idm@hpl.hp.com" target=3D"_blank" rel=3D"noreferrer">davidm@hpl.hp.com</a>&=
gt;.<br>
-<br>
-=C2=A0 =C2=A0The GNU C Library is free software; you can redistribute it a=
nd/or<br>
-=C2=A0 =C2=A0modify it under the terms of the GNU Lesser General Public<br=
>
-=C2=A0 =C2=A0License as published by the Free Software Foundation; either<=
br>
-=C2=A0 =C2=A0version 2.1 of the License, or (at your option) any later ver=
sion.<br>
-<br>
-=C2=A0 =C2=A0The GNU C Library is distributed in the hope that it will be =
useful,<br>
-=C2=A0 =C2=A0but WITHOUT ANY WARRANTY; without even the implied warranty o=
f<br>
-=C2=A0 =C2=A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 Se=
e the GNU<br>
-=C2=A0 =C2=A0Lesser General Public License for more details.<br>
-<br>
-=C2=A0 =C2=A0You should have received a copy of the GNU Lesser General Pub=
lic<br>
-=C2=A0 =C2=A0License along with the GNU C Library; if not, write to the Fr=
ee<br>
-=C2=A0 =C2=A0Software Foundation, Inc., 59 Temple Place, Suite 330, Boston=
, MA<br>
-=C2=A0 =C2=A002111-1307 USA.<br>
-<br>
-=C2=A0 =C2=A0The layout of the jmp_buf is as follows.=C2=A0 This is subjec=
t to change<br>
-=C2=A0 =C2=A0and user-code should never depend on the particular layout of=
<br>
-=C2=A0 =C2=A0jmp_buf!<br>
-<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0offset: description:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0------- ------------<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x000=C2=A0 =C2=A0stack pointer (r12)=C2=A0 =C2=
=A0 =C2=A0; unchangeable (see _JMPBUF_UNWINDS)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x008=C2=A0 =C2=A0r1 (gp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x010=C2=A0 =C2=A0caller&#39;s unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x018=C2=A0 =C2=A0fpsr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x020=C2=A0 =C2=A0r4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x028=C2=A0 =C2=A0r5<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x030=C2=A0 =C2=A0r6<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x038=C2=A0 =C2=A0r7<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x040=C2=A0 =C2=A0rp (b0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x048=C2=A0 =C2=A0b1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x050=C2=A0 =C2=A0b2<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x058=C2=A0 =C2=A0b3<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x060=C2=A0 =C2=A0b4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x068=C2=A0 =C2=A0b5<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x070=C2=A0 =C2=A0ar.pfs<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x078=C2=A0 =C2=A0<a href=3D"http://ar.lc" rel=
=3D"noreferrer noreferrer" target=3D"_blank">ar.lc</a><br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x080=C2=A0 =C2=A0pr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x088=C2=A0 =C2=A0ar.bsp=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ; unchangeable (see __longjmp.S)<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x090=C2=A0 =C2=A0ar.unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x098=C2=A0 =C2=A0&amp;__jmp_buf=C2=A0 =C2=A0 =
=C2=A0 ; address of the jmpbuf (needed to locate NaT bits in unat)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x0a0=C2=A0 =C2=A0 f2<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x0b0=C2=A0 =C2=A0 f3<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x0c0=C2=A0 =C2=A0 f4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x0d0=C2=A0 =C2=A0 f5<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x0e0=C2=A0 =C2=A0f16<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x0f0=C2=A0 =C2=A0f17<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x100=C2=A0 =C2=A0f18<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x110=C2=A0 =C2=A0f19<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x120=C2=A0 =C2=A0f20<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x130=C2=A0 =C2=A0f21<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x130=C2=A0 =C2=A0f22<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x140=C2=A0 =C2=A0f23<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x150=C2=A0 =C2=A0f24<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x160=C2=A0 =C2=A0f25<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x170=C2=A0 =C2=A0f26<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x180=C2=A0 =C2=A0f27<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x190=C2=A0 =C2=A0f28<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x1a0=C2=A0 =C2=A0f29<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x1b0=C2=A0 =C2=A0f30<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A00x1c0=C2=A0 =C2=A0f31 */<br>
-<br>
-#include &lt;grub/symbol.h&gt;<br>
-#include &lt;grub/dl.h&gt;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.file=C2=A0 =C2=A0&quot;setjmp.S&quot;<br>
-<br>
-GRUB_MOD_LICENSE &quot;GPLv2+&quot;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/* The following two entry points are the tradi=
tional entry points: */<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.text<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.proc EXT_C(grub_setjmp)<br>
-FUNCTION(grub_setjmp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0alloc r8=3Dar.pfs,2,0,0,0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov in1=3D1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0br.cond.sptk.many __sigsetjmp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.endp EXT_C(grub_setjmp)<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/* __sigsetjmp(__jmp_buf buf, int savemask) */<=
br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.proc __sigsetjmp<br>
-__sigsetjmp:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0//.prologue ASM_UNW_PRLG_RP|ASM_UNW_PRLG_PFS, A=
SM_UNW_PRLG_GRSAVE(2)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0alloc loc1=3Dar.pfs,2,2,2,0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r16=3Dar.unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r17=3Dar.fpsr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r2=3Din0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0add r3=3D8,in0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.spill.nta [r2]=3Dsp,16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 // r12 (sp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.spill.nta [r3]=3Dgp,16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 // r1 (gp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r2]=3Dr16,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// save caller&#39;s unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r3]=3Dr17,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// save fpsr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0add r8=3D0xa0,in0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.spill.nta [r2]=3Dr4,16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 // r4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.spill.nta [r3]=3Dr5,16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 // r5<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0add r9=3D0xb0,in0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df2,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df3,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov loc0=3Drp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.body<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df4,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df5,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r17=3Db1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df16,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df17,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r18=3Db2<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df18,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df19,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r19=3Db3<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df20,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df21,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r20=3Db4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df22,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df23,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r21=3Db5<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df24,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df25,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r22=3D<a href=3D"http://ar.lc" rel=3D"noref=
errer noreferrer" target=3D"_blank">ar.lc</a><br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df26,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df27,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r24=3Dpr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df28,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df29,32<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r8]=3Df30<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0stf.spill.nta [r9]=3Df31<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.spill.nta [r2]=3Dr6,16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 // r6<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.spill.nta [r3]=3Dr7,16=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 // r7<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r23=3Dar.bsp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r25=3Dar.unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov out0=3Din0<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r2]=3Dloc0,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 // b0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r3]=3Dr17,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov out1=3Din1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r2]=3Dr18,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b2<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r3]=3Dr19,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b3<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r2]=3Dr20,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b4<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r3]=3Dr21,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// b5<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r2]=3Dloc1,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 // ar.pfs<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r3]=3Dr22,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// <a href=3D"http://ar.lc" rel=3D"noreferrer noref=
errer" target=3D"_blank">ar.lc</a><br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r2]=3Dr24,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// pr<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r3]=3Dr23,16=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0// ar.bsp<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r2]=3Dr25=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 // ar.unat<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0st8.nta [r3]=3Din0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 // &amp;__jmp_buf<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov r8=3D0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov rp=3Dloc0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0mov ar.pfs=3Dloc1<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0br.ret.sptk.many rp<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0.endp __sigsetjmp<br>
diff --git a/grub-core/lib/setjmp.S b/grub-core/lib/setjmp.S<br>
index 9c8721088a3ff8f1..1bf29c3cce773658 100644<br>
--- a/grub-core/lib/setjmp.S<br>
+++ b/grub-core/lib/setjmp.S<br>
@@ -12,9 +12,6 @@<br>
=C2=A0#include &quot;./mips/setjmp.S&quot;<br>
=C2=A0#elif defined(__powerpc__) || defined(__PPC__)<br>
=C2=A0#include &quot;./powerpc/setjmp.S&quot;<br>
-#elif defined(__ia64__)<br>
-#include &quot;./ia64/setjmp.S&quot;<br>
-#include &quot;./ia64/longjmp.S&quot;<br>
=C2=A0#elif defined(__arm__)<br>
=C2=A0#include &quot;./arm/setjmp.S&quot;<br>
=C2=A0#elif defined(__aarch64__)<br>
diff --git a/grub-core/loader/ia64/efi/linux.c b/grub-core/loader/ia64/efi/=
linux.c<br>
deleted file mode 100644<br>
index fb9b961f71a20208..0000000000000000<br>
--- a/grub-core/loader/ia64/efi/linux.c<br>
+++ /dev/null<br>
@@ -1,607 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2008,2010=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-#include &lt;grub/loader.h&gt;<br>
-#include &lt;grub/file.h&gt;<br>
-#include &lt;grub/disk.h&gt;<br>
-#include &lt;grub/err.h&gt;<br>
-#include &lt;grub/misc.h&gt;<br>
-#include &lt;grub/types.h&gt;<br>
-#include &lt;grub/command.h&gt;<br>
-#include &lt;grub/dl.h&gt;<br>
-#include &lt;grub/mm.h&gt;<br>
-#include &lt;grub/cache.h&gt;<br>
-#include &lt;grub/kernel.h&gt;<br>
-#include &lt;grub/efi/api.h&gt;<br>
-#include &lt;grub/efi/efi.h&gt;<br>
-#include &lt;grub/elf.h&gt;<br>
-#include &lt;grub/i18n.h&gt;<br>
-#include &lt;grub/env.h&gt;<br>
-#include &lt;grub/linux.h&gt;<br>
-#include &lt;grub/verify.h&gt;<br>
-<br>
-GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
-<br>
-#pragma GCC diagnostic ignored &quot;-Wcast-align&quot;<br>
-<br>
-#define ALIGN_MIN (256*1024*1024)<br>
-<br>
-#define GRUB_ELF_SEARCH 1024<br>
-<br>
-#define BOOT_PARAM_SIZE=C2=A0 =C2=A0 =C2=A0 =C2=A0 16384<br>
-<br>
-struct ia64_boot_param<br>
-{<br>
-=C2=A0 grub_uint64_t command_line;=C2=A0 /* physical address of command li=
ne. */<br>
-=C2=A0 grub_uint64_t efi_systab;=C2=A0 =C2=A0 /* physical address of EFI s=
ystem table */<br>
-=C2=A0 grub_uint64_t efi_memmap;=C2=A0 =C2=A0 /* physical address of EFI m=
emory map */<br>
-=C2=A0 grub_uint64_t efi_memmap_size;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* size of=
 EFI memory map */<br>
-=C2=A0 grub_uint64_t efi_memdesc_size; /* size of an EFI memory map descri=
ptor */<br>
-=C2=A0 grub_uint32_t efi_memdesc_version;=C2=A0 =C2=A0/* memory descriptor=
 version */<br>
-=C2=A0 struct<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 grub_uint16_t num_cols;=C2=A0 =C2=A0 /* number of columns on=
 console output dev */<br>
-=C2=A0 =C2=A0 grub_uint16_t num_rows;=C2=A0 =C2=A0 /* number of rows on co=
nsole output device */<br>
-=C2=A0 =C2=A0 grub_uint16_t orig_x;=C2=A0 =C2=A0 =C2=A0 /* cursor&#39;s x =
position */<br>
-=C2=A0 =C2=A0 grub_uint16_t orig_y;=C2=A0 =C2=A0 =C2=A0 /* cursor&#39;s y =
position */<br>
-=C2=A0 } console_info;<br>
-=C2=A0 grub_uint64_t fpswa;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* physical a=
ddress of the fpswa interface */<br>
-=C2=A0 grub_uint64_t initrd_start;<br>
-=C2=A0 grub_uint64_t initrd_size;<br>
-};<br>
-<br>
-typedef struct<br>
-{<br>
-=C2=A0 grub_uint32_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 revision;<br>
-=C2=A0 grub_uint32_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 reserved;<br>
-=C2=A0 void *fpswa;<br>
-} fpswa_interface_t;<br>
-static fpswa_interface_t *fpswa;<br>
-<br>
-#define NEXT_MEMORY_DESCRIPTOR(desc, size)=C2=A0 =C2=A0 =C2=A0 \<br>
-=C2=A0 ((grub_efi_memory_descriptor_t *) ((char *) (desc) + (size)))<br>
-<br>
-static grub_dl_t my_mod;<br>
-<br>
-static int loaded;<br>
-<br>
-/* Kernel base and size.=C2=A0 */<br>
-static void *kernel_mem;<br>
-static grub_efi_uintn_t kernel_pages;<br>
-static grub_uint64_t entry;<br>
-<br>
-/* Initrd base and size.=C2=A0 */<br>
-static void *initrd_mem;<br>
-static grub_efi_uintn_t initrd_pages;<br>
-static grub_efi_uintn_t initrd_size;<br>
-<br>
-static struct ia64_boot_param *boot_param;<br>
-static grub_efi_uintn_t boot_param_pages;<br>
-<br>
-static inline grub_size_t<br>
-page_align (grub_size_t size)<br>
-{<br>
-=C2=A0 return (size + (1 &lt;&lt; 12) - 1) &amp; (~((1 &lt;&lt; 12) - 1));=
<br>
-}<br>
-<br>
-static void<br>
-query_fpswa (void)<br>
-{<br>
-=C2=A0 grub_efi_handle_t fpswa_image;<br>
-=C2=A0 grub_efi_boot_services_t *bs;<br>
-=C2=A0 grub_efi_status_t status;<br>
-=C2=A0 grub_efi_uintn_t size;<br>
-=C2=A0 static const grub_efi_guid_t fpswa_protocol =3D<br>
-=C2=A0 =C2=A0 { 0xc41b6531, 0x97b9, 0x11d3,<br>
-=C2=A0 =C2=A0 =C2=A0 {0x9a, 0x29, 0x0, 0x90, 0x27, 0x3f, 0xc1, 0x4d} };<br=
>
-<br>
-=C2=A0 if (fpswa !=3D NULL)<br>
-=C2=A0 =C2=A0 return;<br>
-<br>
-=C2=A0 size =3D sizeof(grub_efi_handle_t);<br>
-<br>
-=C2=A0 bs =3D grub_efi_system_table-&gt;boot_services;<br>
-=C2=A0 status =3D bs-&gt;locate_handle (GRUB_EFI_BY_PROTOCOL,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(void *) &amp;fpswa_protocol,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, &amp;size, &amp;fpswa_image);<br>
-=C2=A0 if (status !=3D GRUB_EFI_SUCCESS)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s\n&quot;, _(&quot;Could not loca=
te FPSWA driver&quot;));<br>
-=C2=A0 =C2=A0 =C2=A0 return;<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 status =3D bs-&gt;handle_protocol (fpswa_image,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(void *) &amp;fpswa_protocol, (void *=
) &amp;fpswa);<br>
-=C2=A0 if (status !=3D GRUB_EFI_SUCCESS)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 _(&quot;FPS=
WA protocol wasn&#39;t able to find the interface&quot;));<br>
-=C2=A0 =C2=A0 =C2=A0 return;<br>
-=C2=A0 =C2=A0 }<br>
-}<br>
-<br>
-static void<br>
-free_pages (void)<br>
-{<br>
-=C2=A0 if (kernel_mem)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) kernel_mem, kernel=
_pages);<br>
-=C2=A0 =C2=A0 =C2=A0 kernel_mem =3D 0;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (initrd_mem)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) initrd_mem, initrd=
_pages);<br>
-=C2=A0 =C2=A0 =C2=A0 initrd_mem =3D 0;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (boot_param)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 /* Free bootparam.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) bo=
ot_param,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 boot_param_pages);<br>
-=C2=A0 =C2=A0 =C2=A0 boot_param =3D 0;<br>
-=C2=A0 =C2=A0 }<br>
-}<br>
-<br>
-static void *<br>
-allocate_pages (grub_uint64_t align, grub_uint64_t size_pages,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t nobas=
e)<br>
-{<br>
-=C2=A0 grub_uint64_t size;<br>
-=C2=A0 grub_efi_uintn_t desc_size;<br>
-=C2=A0 grub_efi_memory_descriptor_t *mmap, *mmap_end;<br>
-=C2=A0 grub_efi_uintn_t mmap_size, tmp_mmap_size;<br>
-=C2=A0 grub_efi_memory_descriptor_t *desc;<br>
-=C2=A0 void *mem =3D NULL;<br>
-<br>
-=C2=A0 size =3D size_pages &lt;&lt; 12;<br>
-<br>
-=C2=A0 mmap_size =3D grub_efi_find_mmap_size ();<br>
-=C2=A0 if (!mmap_size)<br>
-=C2=A0 =C2=A0 return 0;<br>
-<br>
-=C2=A0 =C2=A0 /* Read the memory map temporarily, to find free space.=C2=
=A0 */<br>
-=C2=A0 mmap =3D grub_malloc (mmap_size);<br>
-=C2=A0 if (! mmap)<br>
-=C2=A0 =C2=A0 return 0;<br>
-<br>
-=C2=A0 tmp_mmap_size =3D mmap_size;<br>
-=C2=A0 if (grub_efi_get_memory_map (&amp;tmp_mmap_size, mmap, 0, &amp;desc=
_size, 0) &lt;=3D 0)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_IO, &quot;cannot get memory map&=
quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 mmap_end =3D NEXT_MEMORY_DESCRIPTOR (mmap, tmp_mmap_size);<br>
-<br>
-=C2=A0 /* First, find free pages for the real mode code<br>
-=C2=A0 =C2=A0 =C2=A0and the memory map buffer.=C2=A0 */<br>
-=C2=A0 for (desc =3D mmap;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0desc &lt; mmap_end;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0desc =3D NEXT_MEMORY_DESCRIPTOR (desc, desc_siz=
e))<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_uint64_t start, end;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_uint64_t aligned_start;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (desc-&gt;type !=3D GRUB_EFI_CONVENTIONAL_MEMORY)<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 start =3D desc-&gt;physical_start;<br>
-=C2=A0 =C2=A0 =C2=A0 end =3D start + (desc-&gt;num_pages &lt;&lt; 12);<br>
-=C2=A0 =C2=A0 =C2=A0 /* Align is a power of 2.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 aligned_start =3D (start + align - 1) &amp; ~(align -=
 1);<br>
-=C2=A0 =C2=A0 =C2=A0 if (aligned_start + size &gt; end)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
-=C2=A0 =C2=A0 =C2=A0 if (aligned_start =3D=3D nobase)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0aligned_start +=3D align;<br>
-=C2=A0 =C2=A0 =C2=A0 if (aligned_start + size &gt; end)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
-=C2=A0 =C2=A0 =C2=A0 mem =3D grub_efi_allocate_fixed (aligned_start, size_=
pages);<br>
-=C2=A0 =C2=A0 =C2=A0 if (! mem)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, &quo=
t;cannot allocate memory&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (! mem)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;cannot allo=
cate memory&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_free (mmap);<br>
-=C2=A0 return mem;<br>
-<br>
- fail:<br>
-=C2=A0 grub_free (mmap);<br>
-=C2=A0 free_pages ();<br>
-=C2=A0 return 0;<br>
-}<br>
-<br>
-static void<br>
-set_boot_param_console (void)<br>
-{<br>
-=C2=A0 grub_efi_simple_text_output_interface_t *conout;<br>
-=C2=A0 grub_efi_uintn_t cols, rows;<br>
-<br>
-=C2=A0 conout =3D grub_efi_system_table-&gt;con_out;<br>
-=C2=A0 if (conout-&gt;query_mode (conout, conout-&gt;mode-&gt;mode, &amp;c=
ols, &amp;rows)<br>
-=C2=A0 =C2=A0 =C2=A0 !=3D GRUB_EFI_SUCCESS)<br>
-=C2=A0 =C2=A0 return;<br>
-<br>
-=C2=A0 grub_dprintf (&quot;linux&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Console info:=
 cols=3D%lu rows=3D%lu x=3D%u y=3D%u\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cols, rows,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0conout-&gt;mode-&gt=
;cursor_column, conout-&gt;mode-&gt;cursor_row);<br>
-<br>
-=C2=A0 boot_param-&gt;console_info.num_cols =3D cols;<br>
-=C2=A0 boot_param-&gt;console_info.num_rows =3D rows;<br>
-=C2=A0 boot_param-&gt;console_info.orig_x =3D conout-&gt;mode-&gt;cursor_c=
olumn;<br>
-=C2=A0 boot_param-&gt;console_info.orig_y =3D conout-&gt;mode-&gt;cursor_r=
ow;<br>
-}<br>
-<br>
-static grub_err_t<br>
-grub_linux_boot (void)<br>
-{<br>
-=C2=A0 grub_efi_uintn_t mmap_size;<br>
-=C2=A0 grub_efi_uintn_t map_key;<br>
-=C2=A0 grub_efi_uintn_t desc_size;<br>
-=C2=A0 grub_efi_uint32_t desc_version;<br>
-=C2=A0 grub_efi_memory_descriptor_t *mmap_buf;<br>
-=C2=A0 grub_err_t err;<br>
-<br>
-=C2=A0 /* FPSWA.=C2=A0 */<br>
-=C2=A0 query_fpswa ();<br>
-=C2=A0 boot_param-&gt;fpswa =3D (grub_uint64_t)fpswa;<br>
-<br>
-=C2=A0 /* Initrd.=C2=A0 */<br>
-=C2=A0 boot_param-&gt;initrd_start =3D (grub_uint64_t)initrd_mem;<br>
-=C2=A0 boot_param-&gt;initrd_size =3D (grub_uint64_t)initrd_size;<br>
-<br>
-=C2=A0 set_boot_param_console ();<br>
-<br>
-=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;Jump to %016lx\n&quot;, entr=
y);<br>
-<br>
-=C2=A0 /* MDT.<br>
-=C2=A0 =C2=A0 =C2=A0Must be done after grub_machine_fini because map_key i=
s used by<br>
-=C2=A0 =C2=A0 =C2=A0exit_boot_services.=C2=A0 */<br>
-=C2=A0 mmap_size =3D grub_efi_find_mmap_size ();<br>
-=C2=A0 if (! mmap_size)<br>
-=C2=A0 =C2=A0 return grub_errno;<br>
-=C2=A0 mmap_buf =3D grub_efi_allocate_any_pages (page_align (mmap_size) &g=
t;&gt; 12);<br>
-=C2=A0 if (! mmap_buf)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_IO, &quot;cannot allocate memory=
 map&quot;);<br>
-=C2=A0 err =3D grub_efi_finish_boot_services (&amp;mmap_size, mmap_buf, &a=
mp;map_key,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;desc_size,=
 &amp;desc_version);<br>
-=C2=A0 if (err)<br>
-=C2=A0 =C2=A0 return err;<br>
-<br>
-=C2=A0 boot_param-&gt;efi_memmap =3D (grub_uint64_t)mmap_buf;<br>
-=C2=A0 boot_param-&gt;efi_memmap_size =3D mmap_size;<br>
-=C2=A0 boot_param-&gt;efi_memdesc_size =3D desc_size;<br>
-=C2=A0 boot_param-&gt;efi_memdesc_version =3D desc_version;<br>
-<br>
-=C2=A0 /* See you next boot.=C2=A0 */<br>
-=C2=A0 asm volatile (&quot;mov r28=3D%1; br.sptk.few %0&quot; :: &quot;b&q=
uot;(entry),&quot;r&quot;(boot_param));<br>
-<br>
-=C2=A0 /* Never reach here.=C2=A0 */<br>
-=C2=A0 return GRUB_ERR_NONE;<br>
-}<br>
-<br>
-static grub_err_t<br>
-grub_linux_unload (void)<br>
-{<br>
-=C2=A0 free_pages ();<br>
-=C2=A0 grub_dl_unref (my_mod);<br>
-=C2=A0 loaded =3D 0;<br>
-=C2=A0 return GRUB_ERR_NONE;<br>
-}<br>
-<br>
-static grub_err_t<br>
-grub_load_elf64 (grub_file_t file, void *buffer, const char *filename)<br>
-{<br>
-=C2=A0 Elf64_Ehdr *ehdr =3D (Elf64_Ehdr *) buffer;<br>
-=C2=A0 Elf64_Phdr *phdr;<br>
-=C2=A0 int i;<br>
-=C2=A0 grub_uint64_t low_addr;<br>
-=C2=A0 grub_uint64_t high_addr;<br>
-=C2=A0 grub_uint64_t align;<br>
-=C2=A0 grub_uint64_t reloc_offset;<br>
-=C2=A0 const char *relocate;<br>
-<br>
-=C2=A0 if (ehdr-&gt;e_ident[EI_MAG0] !=3D ELFMAG0<br>
-=C2=A0 =C2=A0 =C2=A0 || ehdr-&gt;e_ident[EI_MAG1] !=3D ELFMAG1<br>
-=C2=A0 =C2=A0 =C2=A0 || ehdr-&gt;e_ident[EI_MAG2] !=3D ELFMAG2<br>
-=C2=A0 =C2=A0 =C2=A0 || ehdr-&gt;e_ident[EI_MAG3] !=3D ELFMAG3<br>
-=C2=A0 =C2=A0 =C2=A0 || ehdr-&gt;e_ident[EI_DATA] !=3D ELFDATA2LSB)<br>
-=C2=A0 =C2=A0 return grub_error(GRUB_ERR_UNKNOWN_OS,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0N_(&quot;invalid arch-independent ELF magic&quot;));<br>
-<br>
-=C2=A0 if (ehdr-&gt;e_ident[EI_CLASS] !=3D ELFCLASS64<br>
-=C2=A0 =C2=A0 =C2=A0 || ehdr-&gt;e_version !=3D EV_CURRENT<br>
-=C2=A0 =C2=A0 =C2=A0 || ehdr-&gt;e_machine !=3D EM_IA_64)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_OS,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 N_(&quot;invalid arch-dependent ELF magic&quot;));<br>
-<br>
-=C2=A0 if (ehdr-&gt;e_type !=3D ET_EXEC)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_OS,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 N_(&quot;this ELF file is not of the right type&quot;));<br>
-<br>
-=C2=A0 /* FIXME: Should we support program headers at strange locations?=
=C2=A0 */<br>
-=C2=A0 if (ehdr-&gt;e_phoff + ehdr-&gt;e_phnum * ehdr-&gt;e_phentsize &gt;=
 GRUB_ELF_SEARCH)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_OS, &quot;program header at =
a too high offset&quot;);<br>
-<br>
-=C2=A0 entry =3D ehdr-&gt;e_entry;<br>
-<br>
-=C2=A0 /* Compute low, high and align addresses.=C2=A0 */<br>
-=C2=A0 low_addr =3D ~0UL;<br>
-=C2=A0 high_addr =3D 0;<br>
-=C2=A0 align =3D 0;<br>
-=C2=A0 for (i =3D 0; i &lt; ehdr-&gt;e_phnum; i++)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 phdr =3D (Elf64_Phdr *) ((char *) buffer + ehdr-&gt;e=
_phoff<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 + i * ehdr-&gt;e_phentsize);<br>
-=C2=A0 =C2=A0 =C2=A0 if (phdr-&gt;p_type =3D=3D PT_LOAD)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (phdr-&gt;p_paddr &lt; low_addr)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0low_addr =3D phdr-&gt;p_paddr;<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (phdr-&gt;p_paddr + phdr-&gt;p_memsz =
&gt; high_addr)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0high_addr =3D phdr-&gt;p_paddr + =
phdr-&gt;p_memsz;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (phdr-&gt;p_align &gt; align)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0align =3D phdr-&gt;p_align;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (align &lt; ALIGN_MIN)<br>
-=C2=A0 =C2=A0 align =3D ALIGN_MIN;<br>
-<br>
-=C2=A0 if (high_addr =3D=3D 0)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_OS, &quot;no program entries=
&quot;);<br>
-<br>
-=C2=A0 kernel_pages =3D page_align (high_addr - low_addr) &gt;&gt; 12;<br>
-<br>
-=C2=A0 /* Undocumented on purpose.=C2=A0 */<br>
-=C2=A0 relocate =3D grub_env_get (&quot;linux_relocate&quot;);<br>
-=C2=A0 if (!relocate || grub_strcmp (relocate, &quot;force&quot;) !=3D 0)<=
br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 kernel_mem =3D grub_efi_allocate_fixed (low_addr, ker=
nel_pages);<br>
-=C2=A0 =C2=A0 =C2=A0 reloc_offset =3D 0;<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 /* Try to relocate.=C2=A0 */<br>
-=C2=A0 if (! kernel_mem &amp;&amp; (!relocate || grub_strcmp (relocate, &q=
uot;off&quot;) !=3D 0))<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 kernel_mem =3D allocate_pages (align, kernel_pages, l=
ow_addr);<br>
-=C2=A0 =C2=A0 =C2=A0 if (kernel_mem)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0reloc_offset =3D (grub_uint64_t)kernel_m=
em - low_addr;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;linux&quot;, &quot;=
=C2=A0 Relocated at %p (offset=3D%016lx)\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0kernel_mem, reloc_offset);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entry +=3D reloc_offset;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 if (! kernel_mem)<br>
-=C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;cannot allocate memory for OS&quot;);<br>
-<br>
-=C2=A0 /* Load every loadable segment in memory.=C2=A0 */<br>
-=C2=A0 for (i =3D 0; i &lt; ehdr-&gt;e_phnum; i++)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 phdr =3D (Elf64_Phdr *) ((char *) buffer + ehdr-&gt;e=
_phoff<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 + i * ehdr-&gt;e_phentsize);<br>
-=C2=A0 =C2=A0 =C2=A0 if (phdr-&gt;p_type =3D=3D PT_LOAD)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;linux&quot;, &quot;=
=C2=A0 [paddr=3D%lx load=3D%lx memsz=3D%08lx &quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;off=3D%lx flags=3D%x]\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0phdr-&gt;p_paddr, phdr-&gt;p_paddr + reloc_offset,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0phdr-&gt;p_memsz, phdr-&gt;p_offset, phdr-&gt;p_flags);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_file_seek (file, phdr-&gt;p_off=
set) =3D=3D (grub_off_t)-1)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_file_read (file, (void *) (phdr=
-&gt;p_paddr + reloc_offset),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0phdr-&gt;p_filesz)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 !=3D (grub_ssize_t) phdr-=
&gt;p_filesz)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!grub_errno)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ER=
R_BAD_OS, N_(&quot;premature end of file %s&quot;),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0filename);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (phdr-&gt;p_filesz &lt; phdr-&gt;p_m=
emsz)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memset<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0((char *)(phdr-&gt;p_paddr=
 + reloc_offset + phdr-&gt;p_filesz),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, phdr-&gt;p_memsz - phd=
r-&gt;p_filesz);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Sync caches if necessary.=C2=A0 */<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (phdr-&gt;p_flags &amp; PF_X)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_arch_sync_caches<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0((void *)(phdr-&gt;p_paddr=
 + reloc_offset), phdr-&gt;p_memsz);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 loaded =3D 1;<br>
-=C2=A0 return 0;<br>
-}<br>
-<br>
-static grub_err_t<br>
-grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int argc, char *arg=
v[])<br>
-{<br>
-=C2=A0 grub_file_t file =3D 0;<br>
-=C2=A0 char buffer[GRUB_ELF_SEARCH];<br>
-=C2=A0 char *cmdline, *p;<br>
-=C2=A0 grub_ssize_t len;<br>
-=C2=A0 int i;<br>
-<br>
-=C2=A0 grub_dl_ref (my_mod);<br>
-<br>
-=C2=A0 grub_loader_unset ();<br>
-<br>
-=C2=A0 if (argc =3D=3D 0)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename =
expected&quot;));<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);<br>
-=C2=A0 if (! file)<br>
-=C2=A0 =C2=A0 goto fail;<br>
-<br>
-=C2=A0 len =3D grub_file_read (file, buffer, sizeof (buffer));<br>
-=C2=A0 if (len &lt; (grub_ssize_t) sizeof (Elf64_Ehdr))<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 if (!grub_errno)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;premature=
 end of file %s&quot;),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0argv[=
0]);<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;Loading linux: %s\n&quot;, a=
rgv[0]);<br>
-<br>
-=C2=A0 if (grub_load_elf64 (file, buffer, argv[0]))<br>
-=C2=A0 =C2=A0 goto fail;<br>
-<br>
-=C2=A0 len =3D sizeof(&quot;BOOT_IMAGE=3D&quot;) + 8;<br>
-=C2=A0 for (i =3D 0; i &lt; argc; i++)<br>
-=C2=A0 =C2=A0 len +=3D grub_strlen (argv[i]) + 1;<br>
-=C2=A0 len +=3D sizeof (struct ia64_boot_param) + 512; /* Room for extensi=
ons.=C2=A0 */<br>
-=C2=A0 boot_param_pages =3D page_align (len) &gt;&gt; 12;<br>
-=C2=A0 boot_param =3D grub_efi_allocate_any_pages (boot_param_pages);<br>
-=C2=A0 if (boot_param =3D=3D 0)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;cannot=
 allocate memory for bootparams&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_memset (boot_param, 0, len);<br>
-=C2=A0 cmdline =3D ((char *)(boot_param + 1)) + 256;<br>
-<br>
-=C2=A0 /* Build cmdline.=C2=A0 */<br>
-=C2=A0 p =3D grub_stpcpy (cmdline, &quot;BOOT_IMAGE&quot;);<br>
-=C2=A0 for (i =3D 0; i &lt; argc; i++)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 *p++ =3D &#39; &#39;;<br>
-=C2=A0 =C2=A0 =C2=A0 p =3D grub_stpcpy (p, argv[i]);<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 cmdline[10] =3D &#39;=3D&#39;;<br>
-<br>
-=C2=A0 *p =3D &#39;\0&#39;;<br>
-<br>
-=C2=A0 if (grub_verify_string (cmdline, GRUB_VERIFY_KERNEL_CMDLINE))<br>
-=C2=A0 =C2=A0 goto fail;<br>
-<br>
-=C2=A0 boot_param-&gt;command_line =3D (grub_uint64_t) cmdline;<br>
-=C2=A0 boot_param-&gt;efi_systab =3D (grub_uint64_t) grub_efi_system_table=
;<br>
-<br>
-=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
-<br>
-=C2=A0 grub_loader_set (grub_linux_boot, grub_linux_unload, 0);<br>
-<br>
- fail:<br>
-=C2=A0 if (file)<br>
-=C2=A0 =C2=A0 grub_file_close (file);<br>
-<br>
-=C2=A0 if (grub_errno !=3D GRUB_ERR_NONE)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) bo=
ot_param,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 boot_param_pages);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_dl_unref (my_mod);<br>
-=C2=A0 =C2=A0 }<br>
-=C2=A0 return grub_errno;<br>
-}<br>
-<br>
-static grub_err_t<br>
-grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc, char *ar=
gv[])<br>
-{<br>
-=C2=A0 struct grub_linux_initrd_context initrd_ctx =3D { 0, 0, 0 };<br>
-<br>
-=C2=A0 if (argc =3D=3D 0)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename =
expected&quot;));<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (! loaded)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;you need =
to load the kernel first&quot;));<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (grub_initrd_init (argc, argv, &amp;initrd_ctx))<br>
-=C2=A0 =C2=A0 goto fail;<br>
-<br>
-=C2=A0 initrd_size =3D grub_get_initrd_size (&amp;initrd_ctx);<br>
-=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;Loading initrd\n&quot;);<br>
-<br>
-=C2=A0 initrd_pages =3D (page_align (initrd_size) &gt;&gt; 12);<br>
-=C2=A0 initrd_mem =3D grub_efi_allocate_any_pages (initrd_pages);<br>
-=C2=A0 if (! initrd_mem)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;cannot allo=
cate pages&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;[addr=3D0x%lx, size=3D0x%lx]=
\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(grub_uint64_t) ini=
trd_mem, initrd_size);<br>
-<br>
-=C2=A0 if (grub_initrd_load (&amp;initrd_ctx, initrd_mem))<br>
-=C2=A0 =C2=A0 goto fail;<br>
- fail:<br>
-=C2=A0 grub_initrd_close (&amp;initrd_ctx);<br>
-=C2=A0 return grub_errno;<br>
-}<br>
-<br>
-static grub_err_t<br>
-grub_cmd_fpswa (grub_command_t cmd __attribute__ ((unused)),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int argc __attribut=
e__((unused)),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *argv[] __attr=
ibute__((unused)))<br>
-{<br>
-=C2=A0 query_fpswa ();<br>
-=C2=A0 if (fpswa =3D=3D NULL)<br>
-=C2=A0 =C2=A0 grub_puts_ (N_(&quot;No FPSWA found&quot;));<br>
-=C2=A0 else<br>
-=C2=A0 =C2=A0 grub_printf (_(&quot;FPSWA revision: %x\n&quot;), fpswa-&gt;=
revision);<br>
-=C2=A0 return GRUB_ERR_NONE;<br>
-}<br>
-<br>
-static grub_command_t cmd_linux, cmd_initrd, cmd_fpswa;<br>
-<br>
-GRUB_MOD_INIT(linux)<br>
-{<br>
-=C2=A0 cmd_linux =3D grub_register_command (&quot;linux&quot;, grub_cmd_li=
nux,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;FILE [ARGS...=
]&quot;), N_(&quot;Load Linux.&quot;));<br>
-<br>
-=C2=A0 cmd_initrd =3D grub_register_command (&quot;initrd&quot;, grub_cmd_=
initrd,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;FILE&qu=
ot;), N_(&quot;Load initrd.&quot;));<br>
-<br>
-=C2=A0 cmd_fpswa =3D grub_register_command (&quot;fpswa&quot;, grub_cmd_fp=
swa,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;, N_(&quot=
;Display FPSWA version.&quot;));<br>
-<br>
-=C2=A0 my_mod =3D mod;<br>
-}<br>
-<br>
-GRUB_MOD_FINI(linux)<br>
-{<br>
-=C2=A0 grub_unregister_command (cmd_linux);<br>
-=C2=A0 grub_unregister_command (cmd_initrd);<br>
-=C2=A0 grub_unregister_command (cmd_fpswa);<br>
-}<br>
diff --git a/include/grub/cache.h b/include/grub/cache.h<br>
index 7aa8d793395ad2c9..0a424616f9c2c92d 100644<br>
--- a/include/grub/cache.h<br>
+++ b/include/grub/cache.h<br>
@@ -34,7 +34,7 @@ void EXPORT_FUNC(grub_arch_sync_caches) (void *address, g=
rub_size_t len);<br>
=C2=A0#endif<br>
<br>
=C2=A0#ifndef GRUB_MACHINE_EMU<br>
-#if defined (__aarch64__) || defined (__ia64__) || defined (__powerpc__) |=
| \<br>
+#if defined (__aarch64__) || defined (__powerpc__) || \<br>
=C2=A0 =C2=A0 =C2=A0defined (__sparc__)<br>
<br>
=C2=A0#elif defined (__i386__) || defined (__x86_64__)<br>
diff --git a/include/grub/dl.h b/include/grub/dl.h<br>
index acb4d42327d78ebd..7b4841b0be54bdc3 100644<br>
--- a/include/grub/dl.h<br>
+++ b/include/grub/dl.h<br>
@@ -271,21 +271,11 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *e=
hdr,<br>
=C2=A0void grub_arch_dl_init_linker (void);<br>
=C2=A0#endif<br>
<br>
-#define GRUB_IA64_DL_TRAMP_ALIGN 16<br>
-#define GRUB_IA64_DL_GOT_ALIGN 16<br>
-<br>
-grub_err_t<br>
-grub_ia64_dl_get_tramp_got_size (const void *ehdr, grub_size_t *tramp,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t *got);<br>
=C2=A0grub_err_t<br>
=C2=A0grub_arm64_dl_get_tramp_got_size (const void *ehdr, grub_size_t *tram=
p,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t *got);<br>
<br>
-#if defined (__ia64__)<br>
-#define GRUB_ARCH_DL_TRAMP_ALIGN GRUB_IA64_DL_TRAMP_ALIGN<br>
-#define GRUB_ARCH_DL_GOT_ALIGN GRUB_IA64_DL_GOT_ALIGN<br>
-#define grub_arch_dl_get_tramp_got_size grub_ia64_dl_get_tramp_got_size<br=
>
-#elif defined (__aarch64__)<br>
+#if defined (__aarch64__)<br>
=C2=A0#define grub_arch_dl_get_tramp_got_size grub_arm64_dl_get_tramp_got_s=
ize<br>
=C2=A0#else<br>
=C2=A0grub_err_t<br>
diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h<br>
index 98c4ff177e19f0fa..57743cd8dcb5b0ad 100644<br>
--- a/include/grub/efi/pe32.h<br>
+++ b/include/grub/efi/pe32.h<br>
@@ -84,7 +84,6 @@ struct grub_pe32_coff_header<br>
=C2=A0};<br>
<br>
=C2=A0#define GRUB_PE32_MACHINE_I386=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A00x14c<br>
-#define GRUB_PE32_MACHINE_IA64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A00x200<br>
=C2=A0#define GRUB_PE32_MACHINE_X86_64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A00x8664<br>
=C2=A0#define GRUB_PE32_MACHINE_ARMTHUMB_MIXED=C2=A0 =C2=A0 =C2=A0 =C2=A00x=
01c2<br>
=C2=A0#define GRUB_PE32_MACHINE_ARM64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0xAA64<br>
@@ -304,7 +303,6 @@ struct grub_pe32_fixup_block<br>
=C2=A0#define GRUB_PE32_REL_BASED_ARM_MOV32T=C2=A0 7<br>
=C2=A0#define GRUB_PE32_REL_BASED_RISCV_LOW12I 7<br>
=C2=A0#define GRUB_PE32_REL_BASED_RISCV_LOW12S 8<br>
-#define GRUB_PE32_REL_BASED_IA64_IMM64 9<br>
=C2=A0#define GRUB_PE32_REL_BASED_DIR64=C2=A0 =C2=A0 =C2=A0 10<br>
=C2=A0#define GRUB_PE32_REL_BASED_HIGH3ADJ=C2=A0 =C2=A011<br>
<br>
diff --git a/include/grub/elf.h b/include/grub/elf.h<br>
index e6f073bc90331cd4..10d9a119928c730c 100644<br>
--- a/include/grub/elf.h<br>
+++ b/include/grub/elf.h<br>
@@ -2233,115 +2233,6 @@ typedef Elf32_Addr Elf32_Conflict;<br>
=C2=A0/* Keep this the last entry.=C2=A0 */<br>
=C2=A0#define R_ARM_NUM=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 256=
<br>
<br>
-/* IA-64 specific declarations.=C2=A0 */<br>
-<br>
-/* Processor specific flags for the Ehdr e_flags field.=C2=A0 */<br>
-#define EF_IA_64_MASKOS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x0000000f=C2=A0 =C2=A0 =C2=A0 /* os-specific flags */<br>
-#define EF_IA_64_ABI64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x00000010=C2=A0 =
=C2=A0 =C2=A0 /* 64-bit ABI */<br>
-#define EF_IA_64_ARCH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0xff000000=C2=A0 =
=C2=A0 =C2=A0 /* arch. version mask */<br>
-<br>
-/* Processor specific values for the Phdr p_type field.=C2=A0 */<br>
-#define PT_IA_64_ARCHEXT=C2=A0 =C2=A0 =C2=A0 =C2=A0(PT_LOPROC + 0) /* arch=
 extension bits */<br>
-#define PT_IA_64_UNWIND=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 (PT_LOPROC + 1) /* ia64 unwind bits */<br>
-<br>
-/* Processor specific flags for the Phdr p_flags field.=C2=A0 */<br>
-#define PF_IA_64_NORECOV=C2=A0 =C2=A0 =C2=A0 =C2=A00x80000000=C2=A0 =C2=A0=
 =C2=A0 /* spec insns w/o recovery */<br>
-<br>
-/* Processor specific values for the Shdr sh_type field.=C2=A0 */<br>
-#define SHT_IA_64_EXT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (SHT_LOPROC + 0) /=
* extension bits */<br>
-#define SHT_IA_64_UNWIND=C2=A0 =C2=A0 =C2=A0 =C2=A0(SHT_LOPROC + 1) /* unw=
ind bits */<br>
-<br>
-/* Processor specific flags for the Shdr sh_flags field.=C2=A0 */<br>
-#define SHF_IA_64_SHORT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x10000000=C2=A0 =C2=A0 =C2=A0 /* section near gp */<br>
-#define SHF_IA_64_NORECOV=C2=A0 =C2=A0 =C2=A0 0x20000000=C2=A0 =C2=A0 =C2=
=A0 /* spec insns w/o recovery */<br>
-<br>
-/* Processor specific values for the Dyn d_tag field.=C2=A0 */<br>
-#define DT_IA_64_PLT_RESERVE=C2=A0 =C2=A0(DT_LOPROC + 0)<br>
-#define DT_IA_64_NUM=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A01<br>
-<br>
-/* IA-64 relocations.=C2=A0 */<br>
-#define R_IA64_NONE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x00=C2=A0 =
=C2=A0 /* none */<br>
-#define R_IA64_IMM14=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x21=C2=A0 =
=C2=A0 /* symbol + addend, add imm14 */<br>
-#define R_IA64_IMM22=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x22=C2=A0 =
=C2=A0 /* symbol + addend, add imm22 */<br>
-#define R_IA64_IMM64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x23=C2=A0 =
=C2=A0 /* symbol + addend, mov imm64 */<br>
-#define R_IA64_DIR32MSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x24=C2=A0 =C2=A0 /* symbol + addend, data4 MSB */<br>
-#define R_IA64_DIR32LSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x25=C2=A0 =C2=A0 /* symbol + addend, data4 LSB */<br>
-#define R_IA64_DIR64MSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x26=C2=A0 =C2=A0 /* symbol + addend, data8 MSB */<br>
-#define R_IA64_DIR64LSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x27=C2=A0 =C2=A0 /* symbol + addend, data8 LSB */<br>
-#define R_IA64_GPREL22=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x2a=C2=A0 =C2=A0 =
/* @gprel(sym + add), add imm22 */<br>
-#define R_IA64_GPREL64I=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x2b=C2=A0 =C2=A0 /* @gprel(sym + add), mov imm64 */<br>
-#define R_IA64_GPREL32MSB=C2=A0 =C2=A0 =C2=A0 0x2c=C2=A0 =C2=A0 /* @gprel(=
sym + add), data4 MSB */<br>
-#define R_IA64_GPREL32LSB=C2=A0 =C2=A0 =C2=A0 0x2d=C2=A0 =C2=A0 /* @gprel(=
sym + add), data4 LSB */<br>
-#define R_IA64_GPREL64MSB=C2=A0 =C2=A0 =C2=A0 0x2e=C2=A0 =C2=A0 /* @gprel(=
sym + add), data8 MSB */<br>
-#define R_IA64_GPREL64LSB=C2=A0 =C2=A0 =C2=A0 0x2f=C2=A0 =C2=A0 /* @gprel(=
sym + add), data8 LSB */<br>
-#define R_IA64_LTOFF22=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x32=C2=A0 =C2=A0 =
/* @ltoff(sym + add), add imm22 */<br>
-#define R_IA64_LTOFF64I=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x33=C2=A0 =C2=A0 /* @ltoff(sym + add), mov imm64 */<br>
-#define R_IA64_PLTOFF22=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x3a=C2=A0 =C2=A0 /* @pltoff(sym + add), add imm22 */<br>
-#define R_IA64_PLTOFF64I=C2=A0 =C2=A0 =C2=A0 =C2=A00x3b=C2=A0 =C2=A0 /* @p=
ltoff(sym + add), mov imm64 */<br>
-#define R_IA64_PLTOFF64MSB=C2=A0 =C2=A0 =C2=A00x3e=C2=A0 =C2=A0 /* @pltoff=
(sym + add), data8 MSB */<br>
-#define R_IA64_PLTOFF64LSB=C2=A0 =C2=A0 =C2=A00x3f=C2=A0 =C2=A0 /* @pltoff=
(sym + add), data8 LSB */<br>
-#define R_IA64_FPTR64I=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x43=C2=A0 =C2=A0 =
/* @fptr(sym + add), mov imm64 */<br>
-#define R_IA64_FPTR32MSB=C2=A0 =C2=A0 =C2=A0 =C2=A00x44=C2=A0 =C2=A0 /* @f=
ptr(sym + add), data4 MSB */<br>
-#define R_IA64_FPTR32LSB=C2=A0 =C2=A0 =C2=A0 =C2=A00x45=C2=A0 =C2=A0 /* @f=
ptr(sym + add), data4 LSB */<br>
-#define R_IA64_FPTR64MSB=C2=A0 =C2=A0 =C2=A0 =C2=A00x46=C2=A0 =C2=A0 /* @f=
ptr(sym + add), data8 MSB */<br>
-#define R_IA64_FPTR64LSB=C2=A0 =C2=A0 =C2=A0 =C2=A00x47=C2=A0 =C2=A0 /* @f=
ptr(sym + add), data8 LSB */<br>
-#define R_IA64_PCREL60B=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x48=C2=A0 =C2=A0 /* @pcrel(sym + add), brl */<br>
-#define R_IA64_PCREL21B=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x49=C2=A0 =C2=A0 /* @pcrel(sym + add), ptb, call */<br>
-#define R_IA64_PCREL21M=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x4a=C2=A0 =C2=A0 /* @pcrel(sym + add), chk.s */<br>
-#define R_IA64_PCREL21F=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x4b=C2=A0 =C2=A0 /* @pcrel(sym + add), fchkf */<br>
-#define R_IA64_PCREL32MSB=C2=A0 =C2=A0 =C2=A0 0x4c=C2=A0 =C2=A0 /* @pcrel(=
sym + add), data4 MSB */<br>
-#define R_IA64_PCREL32LSB=C2=A0 =C2=A0 =C2=A0 0x4d=C2=A0 =C2=A0 /* @pcrel(=
sym + add), data4 LSB */<br>
-#define R_IA64_PCREL64MSB=C2=A0 =C2=A0 =C2=A0 0x4e=C2=A0 =C2=A0 /* @pcrel(=
sym + add), data8 MSB */<br>
-#define R_IA64_PCREL64LSB=C2=A0 =C2=A0 =C2=A0 0x4f=C2=A0 =C2=A0 /* @pcrel(=
sym + add), data8 LSB */<br>
-#define R_IA64_LTOFF_FPTR22=C2=A0 =C2=A0 0x52=C2=A0 =C2=A0 /* @ltoff(@fptr=
(s+a)), imm22 */<br>
-#define R_IA64_LTOFF_FPTR64I=C2=A0 =C2=A00x53=C2=A0 =C2=A0 /* @ltoff(@fptr=
(s+a)), imm64 */<br>
-#define R_IA64_LTOFF_FPTR32MSB 0x54=C2=A0 =C2=A0 /* @ltoff(@fptr(s+a)), da=
ta4 MSB */<br>
-#define R_IA64_LTOFF_FPTR32LSB 0x55=C2=A0 =C2=A0 /* @ltoff(@fptr(s+a)), da=
ta4 LSB */<br>
-#define R_IA64_LTOFF_FPTR64MSB 0x56=C2=A0 =C2=A0 /* @ltoff(@fptr(s+a)), da=
ta8 MSB */<br>
-#define R_IA64_LTOFF_FPTR64LSB 0x57=C2=A0 =C2=A0 /* @ltoff(@fptr(s+a)), da=
ta8 LSB */<br>
-#define R_IA64_SEGREL32MSB=C2=A0 =C2=A0 =C2=A00x5c=C2=A0 =C2=A0 /* @segrel=
(sym + add), data4 MSB */<br>
-#define R_IA64_SEGREL32LSB=C2=A0 =C2=A0 =C2=A00x5d=C2=A0 =C2=A0 /* @segrel=
(sym + add), data4 LSB */<br>
-#define R_IA64_SEGREL64MSB=C2=A0 =C2=A0 =C2=A00x5e=C2=A0 =C2=A0 /* @segrel=
(sym + add), data8 MSB */<br>
-#define R_IA64_SEGREL64LSB=C2=A0 =C2=A0 =C2=A00x5f=C2=A0 =C2=A0 /* @segrel=
(sym + add), data8 LSB */<br>
-#define R_IA64_SECREL32MSB=C2=A0 =C2=A0 =C2=A00x64=C2=A0 =C2=A0 /* @secrel=
(sym + add), data4 MSB */<br>
-#define R_IA64_SECREL32LSB=C2=A0 =C2=A0 =C2=A00x65=C2=A0 =C2=A0 /* @secrel=
(sym + add), data4 LSB */<br>
-#define R_IA64_SECREL64MSB=C2=A0 =C2=A0 =C2=A00x66=C2=A0 =C2=A0 /* @secrel=
(sym + add), data8 MSB */<br>
-#define R_IA64_SECREL64LSB=C2=A0 =C2=A0 =C2=A00x67=C2=A0 =C2=A0 /* @secrel=
(sym + add), data8 LSB */<br>
-#define R_IA64_REL32MSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x6c=C2=A0 =C2=A0 /* data 4 + REL */<br>
-#define R_IA64_REL32LSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x6d=C2=A0 =C2=A0 /* data 4 + REL */<br>
-#define R_IA64_REL64MSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x6e=C2=A0 =C2=A0 /* data 8 + REL */<br>
-#define R_IA64_REL64LSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x6f=C2=A0 =C2=A0 /* data 8 + REL */<br>
-#define R_IA64_LTV32MSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x74=C2=A0 =C2=A0 /* symbol + addend, data4 MSB */<br>
-#define R_IA64_LTV32LSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x75=C2=A0 =C2=A0 /* symbol + addend, data4 LSB */<br>
-#define R_IA64_LTV64MSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x76=C2=A0 =C2=A0 /* symbol + addend, data8 MSB */<br>
-#define R_IA64_LTV64LSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x77=C2=A0 =C2=A0 /* symbol + addend, data8 LSB */<br>
-#define R_IA64_PCREL21BI=C2=A0 =C2=A0 =C2=A0 =C2=A00x79=C2=A0 =C2=A0 /* @p=
crel(sym + add), 21bit inst */<br>
-#define R_IA64_PCREL22=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x7a=C2=A0 =C2=A0 =
/* @pcrel(sym + add), 22bit inst */<br>
-#define R_IA64_PCREL64I=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x7b=C2=A0 =C2=A0 /* @pcrel(sym + add), 64bit inst */<br>
-#define R_IA64_IPLTMSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x80=C2=A0 =C2=A0 =
/* dynamic reloc, imported PLT, MSB */<br>
-#define R_IA64_IPLTLSB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x81=C2=A0 =C2=A0 =
/* dynamic reloc, imported PLT, LSB */<br>
-#define R_IA64_COPY=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x84=C2=A0 =
=C2=A0 /* copy relocation */<br>
-#define R_IA64_SUB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x85=C2=
=A0 =C2=A0 /* Addend and symbol difference */<br>
-#define R_IA64_LTOFF22X=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x86=C2=A0 =C2=A0 /* LTOFF22, relaxable.=C2=A0 */<br>
-#define R_IA64_LDXMOV=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x87=C2=A0 =C2=A0 =
/* Use of LTOFF22X.=C2=A0 */<br>
-#define R_IA64_TPREL14=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x91=C2=A0 =C2=A0 =
/* @tprel(sym + add), imm14 */<br>
-#define R_IA64_TPREL22=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x92=C2=A0 =C2=A0 =
/* @tprel(sym + add), imm22 */<br>
-#define R_IA64_TPREL64I=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x93=C2=A0 =C2=A0 /* @tprel(sym + add), imm64 */<br>
-#define R_IA64_TPREL64MSB=C2=A0 =C2=A0 =C2=A0 0x96=C2=A0 =C2=A0 /* @tprel(=
sym + add), data8 MSB */<br>
-#define R_IA64_TPREL64LSB=C2=A0 =C2=A0 =C2=A0 0x97=C2=A0 =C2=A0 /* @tprel(=
sym + add), data8 LSB */<br>
-#define R_IA64_LTOFF_TPREL22=C2=A0 =C2=A00x9a=C2=A0 =C2=A0 /* @ltoff(@tpre=
l(s+a)), imm2 */<br>
-#define R_IA64_DTPMOD64MSB=C2=A0 =C2=A0 =C2=A00xa6=C2=A0 =C2=A0 /* @dtpmod=
(sym + add), data8 MSB */<br>
-#define R_IA64_DTPMOD64LSB=C2=A0 =C2=A0 =C2=A00xa7=C2=A0 =C2=A0 /* @dtpmod=
(sym + add), data8 LSB */<br>
-#define R_IA64_LTOFF_DTPMOD22=C2=A0 0xaa=C2=A0 =C2=A0 /* @ltoff(@dtpmod(sy=
m + add)), imm22 */<br>
-#define R_IA64_DTPREL14=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0xb1=C2=A0 =C2=A0 /* @dtprel(sym + add), imm14 */<br>
-#define R_IA64_DTPREL22=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0xb2=C2=A0 =C2=A0 /* @dtprel(sym + add), imm22 */<br>
-#define R_IA64_DTPREL64I=C2=A0 =C2=A0 =C2=A0 =C2=A00xb3=C2=A0 =C2=A0 /* @d=
tprel(sym + add), imm64 */<br>
-#define R_IA64_DTPREL32MSB=C2=A0 =C2=A0 =C2=A00xb4=C2=A0 =C2=A0 /* @dtprel=
(sym + add), data4 MSB */<br>
-#define R_IA64_DTPREL32LSB=C2=A0 =C2=A0 =C2=A00xb5=C2=A0 =C2=A0 /* @dtprel=
(sym + add), data4 LSB */<br>
-#define R_IA64_DTPREL64MSB=C2=A0 =C2=A0 =C2=A00xb6=C2=A0 =C2=A0 /* @dtprel=
(sym + add), data8 MSB */<br>
-#define R_IA64_DTPREL64LSB=C2=A0 =C2=A0 =C2=A00xb7=C2=A0 =C2=A0 /* @dtprel=
(sym + add), data8 LSB */<br>
-#define R_IA64_LTOFF_DTPREL22=C2=A0 0xba=C2=A0 =C2=A0 /* @ltoff(@dtprel(s+=
a)), imm22 */<br>
-<br>
=C2=A0/* SH specific declarations */<br>
<br>
=C2=A0/* SH relocs.=C2=A0 */<br>
diff --git a/include/grub/ia64/efi/memory.h b/include/grub/ia64/efi/memory.=
h<br>
deleted file mode 100644<br>
index 2c64918e3f711610..0000000000000000<br>
--- a/include/grub/ia64/efi/memory.h<br>
+++ /dev/null<br>
@@ -1,6 +0,0 @@<br>
-#ifndef GRUB_MEMORY_CPU_HEADER<br>
-#include &lt;grub/efi/memory.h&gt;<br>
-<br>
-#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffff<br>
-<br>
-#endif /* ! GRUB_MEMORY_CPU_HEADER */<br>
diff --git a/include/grub/ia64/efi/time.h b/include/grub/ia64/efi/time.h<br=
>
deleted file mode 100644<br>
index 897ce9c00738b834..0000000000000000<br>
--- a/include/grub/ia64/efi/time.h<br>
+++ /dev/null<br>
@@ -1,23 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2008=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-#ifndef GRUB_MACHINE_TIME_HEADER<br>
-#define GRUB_MACHINE_TIME_HEADER=C2=A0 =C2=A0 =C2=A0 =C2=A01<br>
-<br>
-#include &lt;grub/efi/time.h&gt;<br>
-<br>
-#endif /* ! GRUB_MACHINE_TIME_HEADER */<br>
diff --git a/include/grub/ia64/kernel.h b/include/grub/ia64/kernel.h<br>
deleted file mode 100644<br>
index c5496a00b65afbad..0000000000000000<br>
--- a/include/grub/ia64/kernel.h<br>
+++ /dev/null<br>
@@ -1,25 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2010=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-#ifndef GRUB_CPU_KERNEL_HEADER<br>
-#define GRUB_CPU_KERNEL_HEADER=C2=A0 =C2=A01<br>
-<br>
-#define GRUB_MOD_ALIGN 0x1<br>
-#define GRUB_MOD_GAP=C2=A0 =C2=A00x0<br>
-<br>
-#endif /* ! GRUB_CPU_KERNEL_HEADER */<br>
diff --git a/include/grub/ia64/reloc.h b/include/grub/ia64/reloc.h<br>
deleted file mode 100644<br>
index 45c8fba2728ce5b3..0000000000000000<br>
--- a/include/grub/ia64/reloc.h<br>
+++ /dev/null<br>
@@ -1,44 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2013=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-#ifndef GRUB_IA64_RELOC_H<br>
-#define GRUB_IA64_RELOC_H 1<br>
-<br>
-struct grub_ia64_trampoline;<br>
-<br>
-void<br>
-grub_ia64_add_value_to_slot_20b (grub_addr_t addr, grub_uint32_t value);<b=
r>
-void<br>
-grub_ia64_add_value_to_slot_21 (grub_addr_t addr, grub_uint32_t value);<br=
>
-void<br>
-grub_ia64_set_immu64 (grub_addr_t addr, grub_uint64_t value);<br>
-void<br>
-grub_ia64_make_trampoline (struct grub_ia64_trampoline *tr, grub_uint64_t =
addr);<br>
-<br>
-struct grub_ia64_trampoline<br>
-{<br>
-=C2=A0 /* nop.m */<br>
-=C2=A0 grub_uint8_t nop[5];<br>
-=C2=A0 /* movl r15 =3D addr*/<br>
-=C2=A0 grub_uint8_t addr_hi[6];<br>
-=C2=A0 grub_uint8_t e0;<br>
-=C2=A0 grub_uint8_t addr_lo[4];<br>
-=C2=A0 grub_uint8_t jump[0x20];<br>
-};<br>
-<br>
-#endif<br>
diff --git a/include/grub/ia64/setjmp.h b/include/grub/ia64/setjmp.h<br>
deleted file mode 100644<br>
index 0a62113795ef49b3..0000000000000000<br>
--- a/include/grub/ia64/setjmp.h<br>
+++ /dev/null<br>
@@ -1,28 +0,0 @@<br>
-/* Define the machine-dependent type `jmp_buf&#39;.=C2=A0 Linux/IA-64 vers=
ion.<br>
-=C2=A0 =C2=A0Copyright (C) 1999, 2000, 2008 Free Software Foundation, Inc.=
<br>
-=C2=A0 =C2=A0Contributed by David Mosberger-Tang &lt;<a href=3D"mailto:dav=
idm@hpl.hp.com" target=3D"_blank" rel=3D"noreferrer">davidm@hpl.hp.com</a>&=
gt;.<br>
-<br>
-=C2=A0 =C2=A0The GNU C Library is free software; you can redistribute it a=
nd/or<br>
-=C2=A0 =C2=A0modify it under the terms of the GNU Library General Public L=
icense as<br>
-=C2=A0 =C2=A0published by the Free Software Foundation; either version 2 o=
f the<br>
-=C2=A0 =C2=A0License, or (at your option) any later version.<br>
-<br>
-=C2=A0 =C2=A0The GNU C Library is distributed in the hope that it will be =
useful,<br>
-=C2=A0 =C2=A0but WITHOUT ANY WARRANTY; without even the implied warranty o=
f<br>
-=C2=A0 =C2=A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 Se=
e the GNU<br>
-=C2=A0 =C2=A0Library General Public License for more details.<br>
-<br>
-=C2=A0 =C2=A0You should have received a copy of the GNU Library General Pu=
blic<br>
-=C2=A0 =C2=A0License along with the GNU C Library; see the file COPYING.LI=
B.=C2=A0 If not,<br>
-=C2=A0 =C2=A0write to the Free Software Foundation, Inc., 59 Temple Place =
- Suite 330,<br>
-=C2=A0 =C2=A0Boston, MA 02111-1307, USA.=C2=A0 */<br>
-<br>
-/* User code must not depend on the internal representation of jmp_buf. */=
<br>
-<br>
-#define _JBLEN 70<br>
-<br>
-/* the __jmp_buf element type should be __float80 per ABI... */<br>
-typedef long grub_jmp_buf[_JBLEN] __attribute__ ((aligned (16))); /* guara=
ntees 128-bit alignment! */<br>
-<br>
-int grub_setjmp (grub_</blockquote></div>

--000000000000a30f0005fb728fef--

