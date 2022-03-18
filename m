Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nV6Yt-0000cd-Ud
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2022 02:58:11 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33616)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nV6Ys-0000cT-RY
 for grub-devel@gnu.org; Fri, 18 Mar 2022 02:58:10 -0400
Received: from [2607:f8b0:4864:20::f32] (port=44893
 helo=mail-qv1-xf32.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nV6Yq-0006vE-Qy
 for grub-devel@gnu.org; Fri, 18 Mar 2022 02:58:10 -0400
Received: by mail-qv1-xf32.google.com with SMTP id kj11so2042148qvb.11
 for <grub-devel@gnu.org>; Thu, 17 Mar 2022 23:58:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=S2rRqlwxR8S+3oCPayxmt+9RpT2KSPb8tnrwbjbIx4s=;
 b=ngDTK8m03gK+uwQfGnwPtaHR66ka1G5uAxlmCu8Z1TBhksj14sGZ7ZDSEhzaCWahbu
 zw62+4uPwj8YzPc7gQP3RLWW6uDJgMb7ObmFwh64jgjpggI7fShd2HX6r3nihBM8ZYjG
 mXPLm9sCkbh1p/65lxILqsQjEBhUNJt9ZJZS0cjO8/culoghkhHs4IszxbJIWvLQXZX7
 Z85lobACOyAMvnOuUAwEYyTb3P3h93+M78cTLemtBGyYIqDd3XcBzX1FBt7e2+mPHjOU
 aoujhAV1rUNDSOpQsaxPHm9yGjCg2ddAQaStFWDXvwdLOxK9jOIoltcteWkcsrlTX3iU
 Vb1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=S2rRqlwxR8S+3oCPayxmt+9RpT2KSPb8tnrwbjbIx4s=;
 b=PgOJ1Z2E4iP2/cxdV1DND8YSaVkJTIwOA384dSBAuAh6523alCybKcVUp3M7u89ATG
 UKYcqenIuFs8x2FGDZ97gKKfG+NSIcwO2bvWX38t5cInQ4AzVgazC/PRe13PMLHSBErF
 QLtuoyXtGDHDzicKnWBify4VI+sf2Oou5HBa893J+tRROj5LB7tyRn/DO6SQKdulOCnK
 Fc5wfGTkzgyJNzZq2Q1XD4liwKnE95sPy6EFo1IW7KkGINzW61i6J6OHybOsbKcwJ1E+
 1r7EfDnJZqds6H6pXIJKzcF85n6OuqS48bDC2fvUeawhFV9SzlgMPO42CWbpVJea9PYV
 FLUQ==
X-Gm-Message-State: AOAM532gLGPbkH4A1pvrC9vXW8JbPLamkH1e4ahS80SdMKihlohVXzbl
 eojjstrFuUdW9ByPIaEObDtAqg==
X-Google-Smtp-Source: ABdhPJw4WDhWo53Io4YdUbqMvRxXmFQyczEvN+En8EHHkeGx1IZ6eaSFw0YsOAxF3idJ56GUfMi5Ig==
X-Received: by 2002:a05:6214:250a:b0:440:a330:9599 with SMTP id
 gf10-20020a056214250a00b00440a3309599mr6206482qvb.8.1647586687755; 
 Thu, 17 Mar 2022 23:58:07 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 (51-15-0-88.rev.poneytelecom.eu.
 [51.15.0.88]) by smtp.gmail.com with ESMTPSA id
 b17-20020a05622a021100b002e1f86db385sm2363818qtx.68.2022.03.17.23.58.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Mar 2022 23:58:07 -0700 (PDT)
Date: Fri, 18 Mar 2022 01:57:39 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gdb: Add malloc and free symbols to kernel.exec to
 improve gdb functionality
Message-ID: <20220318015739.4806fb0e@crass-HP-ZBook-15-G2>
In-Reply-To: <20220316205918.peho5dss562z4hrf@tomti.i.net-space.pl>
References: <20220303002512.10596-1-development@efficientek.com>
 <20220309154957.fprzbmse3kk3ap5y@tomti.i.net-space.pl>
 <20220309142528.6161cde6@crass-HP-ZBook-15-G2>
 <20220310230958.qinphsq4pdk5y5m2@tomti.i.net-space.pl>
 <20220315132348.qfljpcxh6e7ekcbp@tomti.i.net-space.pl>
 <20220315143553.066b6fbf@crass-HP-ZBook-15-G2>
 <20220316205918.peho5dss562z4hrf@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f32
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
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
X-List-Received-Date: Fri, 18 Mar 2022 06:58:11 -0000

On Wed, 16 Mar 2022 21:59:18 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Mar 15, 2022 at 02:36:12PM -0500, Glenn Washburn wrote:
> > On Tue, 15 Mar 2022 14:23:48 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >  
> > > On Fri, Mar 11, 2022 at 12:09:58AM +0100, Daniel Kiper wrote:  
> > > > On Wed, Mar 09, 2022 at 02:25:28PM -0600, Glenn Washburn wrote:  
> > > > > On Wed, 9 Mar 2022 16:49:57 +0100
> > > > > Daniel Kiper <dkiper@net-space.pl> wrote:
> > > > >  
> > > > > > On Wed, Mar 02, 2022 at 06:25:12PM -0600, Glenn Washburn wrote:  
> > > > > > > Add linker flags when linking kernel.exec to have malloc and free point to
> > > > > > > grub_malloc and grub_free respectively. Some gdb functionality depends on
> > > > > > > gdb locating the symbols "malloc" and "free", such as dynamically creating
> > > > > > > strings for arguments to injected function calls. A trivial example would
> > > > > > > the gdb command 'p strlen("astring")'.
> > > > > > >
> > > > > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > > > > ---
> > > > > > > This should have been included in the gdb patch series I recently sent,
> > > > > > > although its not required by nor requires any of those patches.
> > > > > > >
> > > > > > > Glenn
> > > > > > >
> > > > > > > ---
> > > > > > >  conf/Makefile.common | 1 +
> > > > > > >  1 file changed, 1 insertion(+)
> > > > > > >
> > > > > > > diff --git a/conf/Makefile.common b/conf/Makefile.common
> > > > > > > index f0bb6e160a..069b428c1a 100644
> > > > > > > --- a/conf/Makefile.common
> > > > > > > +++ b/conf/Makefile.common
> > > > > > > @@ -36,6 +36,7 @@ BUILD_CPPFLAGS += $(CPPFLAGS_DEFAULT)
> > > > > > >
> > > > > > >  CFLAGS_KERNEL = $(CFLAGS_PLATFORM) -ffreestanding
> > > > > > >  LDFLAGS_KERNEL = $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC)
> > > > > > > +LDFLAGS_KERNEL += -Wl,--defsym=malloc=grub_malloc -Wl,--defsym=free=grub_free  
> > > > > >
> > > > > > Could not we teach gdb somehow to use grub_malloc()/grub_free() instead
> > > > > > of malloc()/free()?  
> > > > >
> > > > > Considering the tons of options that GDB has, I was hoping the same
> > > > > thing. Unfortunately, it appears to be hardcoded[1]. So not without
> > > > > changing the source.  
> > > >
> > > > :-( I expected you checked that but wanted to be sure... :-)
> > > >
> > > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>  
> > >
> > > Sadly this patch breaks Windows builds... :-(
> > >
> > > i686-w64-mingw32-gcc -std=gnu99 -fno-common -Os -m32 -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings -Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototypes -Wmissing-declarations  -Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declarations -Wformat=2 -march=i386 -falign-functions=1 -falign-loops=1 -falign-jumps=1 -freg-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-sse3 -mno-3dnow -msoft-float -fno-dwarf2-cfi-asm -fno-reorder-functions -mno-stack-arg-probe -fno-asynchronous-unwind-tables -fno-unwind-tables -fno-ident -mstack-protector-guard=global -fstack-protector -Wtrampolines -Werror   -ffreestanding   -m32 -Wl,-mi386pe  -nostdlib -Wl,-N -Wl,--defsym=malloc=grub_malloc -Wl,--defsym=free=grub_free -Wl,-r   -o kernel.exec.exe kern/i386/efi/kernel_exec-startup.o kern/i386/efi/kernel_exec-tsc.o kern/i386/kernel_exec-tsc_pmtimer.o kern/i386/efi/kernel_exec-init.o bus/kernel_exec-pci.o kern/i386/kernel_exec-dl.o kern/i386/kernel_exec-tsc.o kern/i386/kernel_exec-tsc_pit.o disk/efi/kernel_exec-efidisk.o kern/efi/kernel_exec-efi.o kern/efi/kernel_exec-init.o kern/efi/kernel_exec-mm.o term/efi/kernel_exec-console.o kern/kernel_exec-acpi.o kern/efi/kernel_exec-acpi.o kern/efi/kernel_exec-sb.o kern/kernel_exec-lockdown.o kern/kernel_exec-compiler-rt.o kern/kernel_exec-mm.o kern/kernel_exec-time.o kern/generic/kernel_exec-millisleep.o kern/kernel_exec-buffer.o kern/kernel_exec-command.o kern/kernel_exec-corecmd.o kern/kernel_exec-device.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o kern/kernel_exec-env.o kern/kernel_exec-err.o kern/kernel_exec-file.o kern/kernel_exec-fs.o kern/kernel_exec-list.o kern/kernel_exec-main.o kern/kernel_exec-misc.o kern/kernel_exec-parser.o kern/kernel_exec-partition.o kern/kernel_exec-rescue_parser.o kern/kernel_exec-rescue_reader.o kern/kernel_exec-term.o kern/kernel_exec-verifiers.o kernel_exec-symlist.o
> > > --defsym:1: undefined symbol `grub_malloc' referenced in expression
> > > collect2: error: ld returned 1 exit status
> > > Makefile:29017: recipe for target 'kernel.exec.exe' failed  
> >
> > I'll look into it. At first glance, I had to say its odd that there is
> > no grub_malloc symbol found as this must be exported for modules to
> > use.
> >
> > Also, it looks like you're building for i386-efi, which seems strange.
> > Do you get this error with both x86_64-efi and i386-pc? Regardless, I'll  
> 
> I get this error for i386-efi and i386-pc but not for x86_64-efi.
> It looks this work for i386-efi and i386-pc:
> 
> diff --git a/conf/Makefile.common b/conf/Makefile.common
> index b343a038e..e278b3bd6 100644
> --- a/conf/Makefile.common
> +++ b/conf/Makefile.common
> @@ -36,6 +36,7 @@ BUILD_CPPFLAGS += $(CPPFLAGS_DEFAULT)
> 
>  CFLAGS_KERNEL = $(CFLAGS_PLATFORM) -ffreestanding
>  LDFLAGS_KERNEL = $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC)
> +LDFLAGS_KERNEL += -Wl,--defsym=_malloc=_grub_malloc -Wl,--defsym=_free=_grub_free

Thanks, this helps a lot.

>  CPPFLAGS_KERNEL = $(CPPFLAGS_CPU) $(CPPFLAGS_PLATFORM) -DGRUB_KERNEL=1
>  CCASFLAGS_KERNEL = $(CCASFLAGS_CPU) $(CCASFLAGS_PLATFORM)
>  STRIPFLAGS_KERNEL = -R .rel.dyn -R .reginfo -R .note -R .comment -R .drectve -R .note.gnu.gold-version -R .MIPS.abiflags -R .ARM.exidx
> 
> So, we need some ifdefery here.
> 
> > look in to replicating it on a windows cross-compiler on Linux. Also,
> > it looks like the build machine is windows, as opposed to on Linux
> > with a wnidows cross compiler. What exactly was your build and host
> > machine type as detected by configure?  
> 
> I cross compile GRUB for Windows on Debian. If you want to make the same just install
> mingw-w64 and mingw-w64-tools packages and run following configure commands:
>   - ./configure --target=x86_64-w64-mingw32 --with-platform=efi --host=x86_64-w64-mingw32 --enable-stack-protector
>   - ./configure --target=i686-w64-mingw32 --with-platform=efi --host=i686-w64-mingw32 --enable-stack-protector
>   - ./configure --target=i686-w64-mingw32 --with-platform=pc --host=i686-w64-mingw32

Also very helpful. I've integrated the windows build into my test scripts.

> The make command works as usual.
> 
> Of course --enable-stack-protector is optional but I enable it.
> 
> > Would you find it acceptable to only conditionally include those
> > arguments? I'm thinking excluding builds where the build or host are  
> 
> Yep.
> 
> > windows environments. I'd be surprised to hear anyone using GDB on
> > windows to debug GRUB.  
> 
> Yeah, that would be interesting but why not... :-)

Actually, with your help, I figured out how to not have to exclude windows
builds, although I can only build test it.

Glenn

