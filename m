Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUCyN-0007si-H0
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2022 15:36:47 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39156)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nUCyM-0007rH-9Z
 for grub-devel@gnu.org; Tue, 15 Mar 2022 15:36:46 -0400
Received: from [2607:f8b0:4864:20::836] (port=35653
 helo=mail-qt1-x836.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nUCyJ-0006pD-QX
 for grub-devel@gnu.org; Tue, 15 Mar 2022 15:36:45 -0400
Received: by mail-qt1-x836.google.com with SMTP id v14so130544qta.2
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 12:36:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=mLY3CGT1SoIIJyPQy9A3GrMK+0guAlHJVgU6EabX0/s=;
 b=HquDXlMKM3ta8Ea4Gtg5tPuY0+7rfh1eypQ0aYoqGG1hDam+v37ZfDBtOGEAoK6tnG
 wBGrYuOoffaJwpQ6XaLPbaTTKZYizsF3N6Tp4Uf4/HYoQHluxFovd9Lj9jMxFNS364/b
 H6pelZXOMTcvSV67Q6JS+1QJrgKxhK9t8P4OyEqlbTsq84PLor0J7NNJjN9zWrlLwMWp
 yzzn9+JvoXuOC5+pwZAcUNwOdV89hJKOZs26pI3pXDA0YkvRioBl8smXALF26YakK8cG
 DtfkZa+eCFqOWz3FFx3OTjdM2N4HXs4FcSgs7COOrD5zPABufvofpJfqr/fYjr9UJZS3
 JF8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=mLY3CGT1SoIIJyPQy9A3GrMK+0guAlHJVgU6EabX0/s=;
 b=h8niNbEshHSYGlf0PCRWd4ph5L47FJEi7vhJWEFDECJEXi6zdMoNtzd4REh9HzF+IC
 9d0m6RFBGiLcXmH0fXzyhKhsrXgnY4enc0wJy8tA4g3JKRn/7aJaOqtbVpYaAzOHDx2B
 QMR+n3015e5Zg5hloG+57WaMGdkayIVjrr21VWPkPhe/9WqMrUZx94IZc/K4BsGpH9TY
 ALH/mJB9pseSaw7WA9nU7oVp2GZS480AbTN+YKUmQWqEB9fRpLYOEvcEFP3+OA5OH8hD
 IQst+DteHRm6bZlHJrfTI065GCbCCTRbVLwDMDuS+ycw3ZuOzpsaDwxAO5JnUY2u41zb
 eYfg==
X-Gm-Message-State: AOAM533CRjX3B5iyZqFTcSbeO6kNAKxLUaM/FfZ16+Ofqj82sXgyhNnG
 nTp3Ed4tYLO6mbgaAgKRi37fXrp9z90YOA==
X-Google-Smtp-Source: ABdhPJx8EUsaparcHZpZJWFMKsKIWVSRuO3rGqtDfgAg5suUj4ZSKK0Q1Xqng86JwTr3z5cIjr9nGQ==
X-Received: by 2002:a05:622a:1210:b0:2e0:6e26:23a8 with SMTP id
 y16-20020a05622a121000b002e06e2623a8mr23545312qtx.267.1647373002384; 
 Tue, 15 Mar 2022 12:36:42 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 (51-15-0-88.rev.poneytelecom.eu.
 [51.15.0.88]) by smtp.gmail.com with ESMTPSA id
 i66-20020a378645000000b0067b31beb87esm9760395qkd.73.2022.03.15.12.36.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Mar 2022 12:36:42 -0700 (PDT)
Date: Tue, 15 Mar 2022 14:36:12 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gdb: Add malloc and free symbols to kernel.exec to
 improve gdb functionality
Message-ID: <20220315143553.066b6fbf@crass-HP-ZBook-15-G2>
In-Reply-To: <20220315132348.qfljpcxh6e7ekcbp@tomti.i.net-space.pl>
References: <20220303002512.10596-1-development@efficientek.com>
 <20220309154957.fprzbmse3kk3ap5y@tomti.i.net-space.pl>
 <20220309142528.6161cde6@crass-HP-ZBook-15-G2>
 <20220310230958.qinphsq4pdk5y5m2@tomti.i.net-space.pl>
 <20220315132348.qfljpcxh6e7ekcbp@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::836
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 15 Mar 2022 19:36:46 -0000

On Tue, 15 Mar 2022 14:23:48 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Mar 11, 2022 at 12:09:58AM +0100, Daniel Kiper wrote:
> > On Wed, Mar 09, 2022 at 02:25:28PM -0600, Glenn Washburn wrote:
> > > On Wed, 9 Mar 2022 16:49:57 +0100
> > > Daniel Kiper <dkiper@net-space.pl> wrote:
> > >
> > > > On Wed, Mar 02, 2022 at 06:25:12PM -0600, Glenn Washburn wrote:
> > > > > Add linker flags when linking kernel.exec to have malloc and free point to
> > > > > grub_malloc and grub_free respectively. Some gdb functionality depends on
> > > > > gdb locating the symbols "malloc" and "free", such as dynamically creating
> > > > > strings for arguments to injected function calls. A trivial example would
> > > > > the gdb command 'p strlen("astring")'.
> > > > >
> > > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > > ---
> > > > > This should have been included in the gdb patch series I recently sent,
> > > > > although its not required by nor requires any of those patches.
> > > > >
> > > > > Glenn
> > > > >
> > > > > ---
> > > > >  conf/Makefile.common | 1 +
> > > > >  1 file changed, 1 insertion(+)
> > > > >
> > > > > diff --git a/conf/Makefile.common b/conf/Makefile.common
> > > > > index f0bb6e160a..069b428c1a 100644
> > > > > --- a/conf/Makefile.common
> > > > > +++ b/conf/Makefile.common
> > > > > @@ -36,6 +36,7 @@ BUILD_CPPFLAGS += $(CPPFLAGS_DEFAULT)
> > > > >
> > > > >  CFLAGS_KERNEL = $(CFLAGS_PLATFORM) -ffreestanding
> > > > >  LDFLAGS_KERNEL = $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC)
> > > > > +LDFLAGS_KERNEL += -Wl,--defsym=malloc=grub_malloc -Wl,--defsym=free=grub_free
> > > >
> > > > Could not we teach gdb somehow to use grub_malloc()/grub_free() instead
> > > > of malloc()/free()?
> > >
> > > Considering the tons of options that GDB has, I was hoping the same
> > > thing. Unfortunately, it appears to be hardcoded[1]. So not without
> > > changing the source.
> >
> > :-( I expected you checked that but wanted to be sure... :-)
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Sadly this patch breaks Windows builds... :-(
> 
> i686-w64-mingw32-gcc -std=gnu99 -fno-common -Os -m32 -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings -Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototypes -Wmissing-declarations  -Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declarations -Wformat=2 -march=i386 -falign-functions=1 -falign-loops=1 -falign-jumps=1 -freg-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-sse3 -mno-3dnow -msoft-float -fno-dwarf2-cfi-asm -fno-reorder-functions -mno-stack-arg-probe -fno-asynchronous-unwind-tables -fno-unwind-tables -fno-ident -mstack-protector-guard=global -fstack-protector -Wtrampolines -Werror   -ffreestanding   -m32 -Wl,-mi386pe  -nostdlib -Wl,-N -Wl,--defsym=malloc=grub_malloc -Wl,--defsym=free=grub_free -Wl,-r   -o kernel.exec.exe kern/i386/efi/kernel_exec-startup.o kern/i386/efi/kernel_exec-tsc.o kern/i386/kernel_exec-tsc_pmtimer.o kern/i386/efi/kernel_exec-init.o bus/kernel_exec-pci.o kern/i386/kernel_exec-dl.o kern/i386/kernel_exec-tsc.o kern/i386/kernel_exec-tsc_pit.o disk/efi/kernel_exec-efidisk.o kern/efi/kernel_exec-efi.o kern/efi/kernel_exec-init.o kern/efi/kernel_exec-mm.o term/efi/kernel_exec-console.o kern/kernel_exec-acpi.o kern/efi/kernel_exec-acpi.o kern/efi/kernel_exec-sb.o kern/kernel_exec-lockdown.o kern/kernel_exec-compiler-rt.o kern/kernel_exec-mm.o kern/kernel_exec-time.o kern/generic/kernel_exec-millisleep.o kern/kernel_exec-buffer.o kern/kernel_exec-command.o kern/kernel_exec-corecmd.o kern/kernel_exec-device.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o kern/kernel_exec-env.o kern/kernel_exec-err.o kern/kernel_exec-file.o kern/kernel_exec-fs.o kern/kernel_exec-list.o kern/kernel_exec-main.o kern/kernel_exec-misc.o kern/kernel_exec-parser.o kern/kernel_exec-partition.o kern/kernel_exec-rescue_parser.o kern/kernel_exec-rescue_reader.o kern/kernel_exec-term.o kern/kernel_exec-verifiers.o kernel_exec-symlist.o
> --defsym:1: undefined symbol `grub_malloc' referenced in expression
> collect2: error: ld returned 1 exit status
> Makefile:29017: recipe for target 'kernel.exec.exe' failed

I'll look into it. At first glance, I had to say its odd that there is
no grub_malloc symbol found as this must be exported for modules to
use.

Also, it looks like you're building for i386-efi, which seems strange.
Do you get this error with both x86_64-efi and i386-pc? Regardless, I'll
look in to replicating it on a windows cross-compiler on Linux. Also,
it looks like the build machine is windows, as opposed to on Linux
with a wnidows cross compiler. What exactly was your build and host
machine type as detected by configure?

Would you find it acceptable to only conditionally include those
arguments? I'm thinking excluding builds where the build or host are
windows environments. I'd be surprised to hear anyone using GDB on
windows to debug GRUB.

BTW, as you can probably tell, I don't test building for windows and
probably should. Although, I don't want to do it where the build
machine is windows (I think its a good idea, I just don't want to work
on that).

Glenn

> 
> The GCC and ld versions do not matter much.
> 
> i686-w64-mingw32-gcc (GCC) 10-win32 20220113
> Copyright (C) 2020 Free Software Foundation, Inc.
> This is free software; see the source for copying conditions.  There is NO
> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
> 
> GNU ld (GNU Binutils) 2.37
> Copyright (C) 2021 Free Software Foundation, Inc.
> This program is free software; you may redistribute it under the terms of
> the GNU General Public License version 3 or (at your option) a later version.
> This program has absolutely no warranty.
> 
> i686-w64-mingw32-gcc (GCC) 6.3.0 20170516
> Copyright (C) 2016 Free Software Foundation, Inc.
> This is free software; see the source for copying conditions.  There is NO
> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
> 
> GNU ld (GNU Binutils) 2.28
> Copyright (C) 2017 Free Software Foundation, Inc.
> This program is free software; you may redistribute it under the terms of
> the GNU General Public License version 3 or (at your option) a later version.
> This program has absolutely no warranty.
> 
> Daniel

