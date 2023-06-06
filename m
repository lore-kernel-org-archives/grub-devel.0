Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6PZW-0003xG-CR
	for mharc-grub-devel@gnu.org; Tue, 06 Jun 2023 01:49:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1q6PZT-0003ww-Vy
 for grub-devel@gnu.org; Tue, 06 Jun 2023 01:49:32 -0400
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1q6PZR-0001vo-8c
 for grub-devel@gnu.org; Tue, 06 Jun 2023 01:49:31 -0400
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-75ebd39fac8so143869185a.3
 for <grub-devel@gnu.org>; Mon, 05 Jun 2023 22:49:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1686030567;
 x=1688622567; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=OXtmUS4GqJk3E5NWbNjh2jbeiAYY7dZMKLHd1jKt16Q=;
 b=2IkHJUzLNEQigru6Nh283O6yrjtz4iBLDHgUIepqDJz2SXLWoVIZ0Apz7LvhUVx5g/
 n1rJPONb/4/Lx1OfHYZnh7Iy7Tizt/Z79wTAIclAdpQ8CHSuOXtOtnZ81lwM7hVBk4s1
 IdlLwiG5h+opUpyQuGgJ18M/KHWhWW8v3Et4uTrbSt/3Q+2J0GLDDzvkT7FdW1NtIpEG
 kkbNAJ5Lkoon8YI7v+MSb+AgDJph+v8Y4WePDrUcqIA0HxpOg+yWzvKZiOZumn6tkvSL
 j5etgQwb39f9LDMB/DBQIOKxa4314EKOMDXTmaVb1DknYB0Hs8fSZD1COOs34IaMu8rD
 e4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1686030567; x=1688622567;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=OXtmUS4GqJk3E5NWbNjh2jbeiAYY7dZMKLHd1jKt16Q=;
 b=NKRAgxhMTa6JPjcSMBr5YcWmrTtYUuT0kfFti9JCiiUe5DbkqrB4X0SG+f8IK4Z94X
 5c7vtM6rLMVn0Rvpj5QxoKmE0ZVd3bVxnamZiji8jyi9yIOYxIDEnxoFY1alnChiu/X3
 owZqkXr806mtIxX/cB4sLRrW1FVU5eCZDYWmShxh5rnma4H8sd6d5dn8yUfErGzRJev0
 vFykWE82pJBFXvJ0RGmzMuAwI8xxIz5vdTLn9abxOv9ED5kK5P9EKmJMgQIFToI6LSEb
 AEv1rEgWJoFAQUpriU+dHKM+SW22S17/5gTxz7QJsEwsAPZwJQZoLt/59PioA6/w7IoT
 /PIg==
X-Gm-Message-State: AC+VfDyojls58v/p5uuQmmdGLvX32anh+rIZhQDxnHrgH0fUbqzKcirF
 eAQYqjdHJoOMaL3JXnpkOO8r55vZ8AdAvLBBsJI=
X-Google-Smtp-Source: ACHHUZ4t0Zkst4rEZ8hkLdd3KTd07PhaodUUfHC75Mq0GWdipkP+kmyrdWuGjmFX+V+8GtGC7l+mZg==
X-Received: by 2002:a05:620a:414f:b0:75e:c6e1:3caa with SMTP id
 k15-20020a05620a414f00b0075ec6e13caamr936258qko.32.1686030567038; 
 Mon, 05 Jun 2023 22:49:27 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 e20-20020a05620a12d400b0075b1f0e950dsm4728967qkl.5.2023.06.05.22.49.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 Jun 2023 22:49:26 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3] docs: Add debugging chapter to development documentation
Date: Tue,  6 Jun 2023 00:48:39 -0500
Message-Id: <20230606054839.212197-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 06 Jun 2023 05:49:32 -0000

Debugging GRUB can be tricky and require arcane knowledge. This will
help those unfamiliar with the process to get started debugging GRUB
with less effort.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
Changes from v1:
 * Add gdbinfo section
---
Interdiff against v2:
  diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
  index 188ca9c7ca6e..72470b42c61a 100644
  --- a/docs/grub-dev.texi
  +++ b/docs/grub-dev.texi
  @@ -638,7 +638,7 @@ various targets using @command{gdb} and the @samp{gdb_grub} GDB script.
   @section i386-pc
   
   The i386-pc target is a good place to start when first debugging GRUB2
  -because in some respects its easier than EFI platforms. The reason being
  +because in some respects it's easier than EFI platforms. The reason being
   that the initial load address is always known in advance. To start
   debugging GRUB2 first QEMU must be started in GDB stub mode. The following
   command is a simple illustration:
  @@ -688,11 +688,11 @@ it does add the module symbols with the appropriate offset.
   @section x86_64-efi
   
   Using GDB to debug GRUB2 for the x86_64-efi target has some similarities with
  -the i386-pc target. Please read be familiar with the @ref{i386-pc} section
  -when reading this one. Extra care must be used to run QEMU such that it boots
  -a UEFI firmware. This usually involves either using the @samp{-bios} option
  -with a UEFI firmware blob (eg. @file{OVMF.fd}) or loading the firmware via
  -pflash. This document will not go further into how to do this as there are
  +the i386-pc target. Please read and familiarize yourself with the @ref{i386-pc}
  +section when reading this one. Extra care must be used to run QEMU such that it
  +boots a UEFI firmware. This usually involves either using the @samp{-bios}
  +option with a UEFI firmware blob (eg. @file{OVMF.fd}) or loading the firmware
  +via pflash. This document will not go further into how to do this as there are
   ample resource on the web.
   
   Like all EFI implementations, on x86_64-efi the (U)EFI firmware that loads
  @@ -700,7 +700,7 @@ the GRUB2 EFI application determines at runtime where the application will
   be loaded. This means that we do not know where to tell GDB to load the
   symbols for the GRUB2 core until the (U)EFI firmware determines it. There are
   two good ways of figuring this out when running in QEMU: use a @ref{OVMF debug log,
  -debug build of OVMF} and check the debug log or have GRUB2 say where it is
  +debug build of OVMF} and check the debug log, or have GRUB2 say where it is
   loaded. Neither of these are ideal because they both generally give the
   information after GRUB2 is already running, which makes debugging early boot
   infeasible. Technically, the first method does give the load address before
  @@ -734,11 +734,11 @@ application must be run via QEMU at least once prior in order to get the
   load address. Two methods for obtaining the load address are described in
   two subsections below. Generally speaking, the load address does not change
   between QEMU runs. There are exceptions to this, namely that different
  -GRUB2 EFI applications can be run at different addresses. Also, its been
  +GRUB2 EFI applications can be run at different addresses. Also, it has been
   observed that after running the EFI application for the first time, the
   second run will some times have a different load address, but subsequent
   runs of the same EFI application will have the same load address as the
  -second run. And its a near certainty that if the GRUB EFI binary has changed,
  +second run. And it's a near certainty that if the GRUB EFI binary has changed,
   eg. been recompiled, the load address will also be different.
   
   This ability to predict what the load address will be allows one to assume
  @@ -752,7 +752,7 @@ gdb -x gdb_grub -ex 'dynamic_load_symbols @var{address of .text section}'
   @end example
   
   If you load the symbols in this manner and, after continuing execution, do
  -not see output showing the loading of modules symbol, then its very likely
  +not see output showing the loading of modules symbol, then it is very likely
   that the load address was incorrect.
   
   Another thing to be aware of is how the loading of the GRUB image by the
  @@ -760,8 +760,8 @@ firmware affects previously set software breakpoints. On x86 platforms,
   software breakpoints are implemented by GDB by writing a special processor
   instruction at the location of the desired breakpoint. This special instruction
   when executed will stop the program execution and hand control to the
  -debugger, GDB. GDB will first saves the instruction bytes that will be
  -overwritten at the breakpoint, and will put them back when the breakpoint
  +debugger, GDB. GDB will first save the instruction bytes that are
  +overwritten at the breakpoint and will put them back when the breakpoint
   is hit. If GRUB is being run for the first time in QEMU, the firmware will
   be loading the GRUB image into memory where every byte is already set to 0.
   This means that if a breakpoint is set before GRUB is loaded, GDB will save

 docs/grub-dev.texi | 224 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 224 insertions(+)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index 31eb99ea2994..72470b42c61a 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -79,6 +79,7 @@ This edition documents version @value{VERSION}.
 * Contributing Changes::
 * Setting up and running test suite::
 * Updating External Code::
+* Debugging::
 * Porting::
 * Error Handling::
 * Stack and heap size::
@@ -595,6 +596,229 @@ cp minilzo-2.10/*.[hc] grub-core/lib/minilzo
 rm -r minilzo-2.10*
 @end example
 
+@node Debugging
+@chapter Debugging
+
+GRUB2 can be difficult to debug because it runs on the bare-metal and thus
+does not have the debugging facilities normally provided by an operating
+system. This chapter aims to provide useful information on some ways to
+debug GRUB2 for some architectures. It by no means intends to be exhaustive.
+The focus will be one x86_64 and i386 architectures. Luckily for some issues
+virtual machines have made the ability to debug GRUB2 much easier, and this
+chapter will focus debugging via the QEMU virtual machine. We will not be
+going over debugging of the userland tools (eg. grub-install), there are
+many tutorials on debugging programs in userland.
+
+You will need GDB and the QEMU binaries for your system, on Debian these
+can be installed with the @samp{gdb} and @samp{qemu-system-x86} packages.
+Also it is assumed that you have already successfully compiled GRUB2 from
+source for the target specified in the section below and have some
+familiarity with GDB. When GRUB2 is built it will create many different
+binaries. The ones of concern will be in the @file{grub-core}
+directory of the GRUB2 build dir. To aide in debugging we will want the
+debugging symbols generated during the build because these symbols are not
+kept in the binaries which get installed to the boot location. The build
+process outputs two sets of binaries, one without symbols which gets executed
+at boot, and another set of ELF images with debugging symbols. The built
+images with debugging symbols will have a @file{.image} suffix, and the ones
+without a @file{.img} suffix. Similarly, loadable modules with debugging
+symbols will have a @file{.module} suffix, and ones without a @file{.mod}
+suffix. In the case of the kernel the binary with symbols is named
+@file{kernel.exec}.
+
+In the following sections, information will be provided on debugging on
+various targets using @command{gdb} and the @samp{gdb_grub} GDB script.
+
+@menu
+* i386-pc::
+* x86_64-efi::
+@end menu
+
+@node i386-pc
+@section i386-pc
+
+The i386-pc target is a good place to start when first debugging GRUB2
+because in some respects it's easier than EFI platforms. The reason being
+that the initial load address is always known in advance. To start
+debugging GRUB2 first QEMU must be started in GDB stub mode. The following
+command is a simple illustration:
+
+@example
+qemu-system-i386 -drive file=disk.img,format=raw \
+    -device virtio-scsi-pci,id=scsi0 -S -s
+@end example
+
+This will start a QEMU instance booting from @file{disk.img}. It will pause
+at start waiting for a GDB instance to attach to it. You should change
+@file{disk.img} to something more appropriate. A block device can be used,
+but you may need to run QEMU as a privileged user.
+
+To connect to this QEMU instance with GDB, the @code{target remote} GDB
+command must be used. We also need to load a binary image, preferably with
+symbols. This can be done using the GDB command @code{file kernel.exec}, if
+GDB is started from the @file{grub-core} directory in the GRUB2 build
+directory. GRUB2 developers have made this more simple by including a GDB
+script which does much of the setup. This file at @file{grub-core/gdb_grub}
+of the build directory and is also installed via @command{make install}.
+If not building GRUB, the distribution may have a package which installs
+this GDB script along with debug symbol binaries, such as Debian's
+@samp{grub-pc-dbg} package. The GDB scripts is intended to by used
+like so, assuming:
+
+@example
+cd $(dirname /path/to/script/gdb_grub)
+gdb -x gdb_grub
+@end example
+
+Once GDB has been started with the @file{gdb_grub} script it will
+automatically connect to the QEMU instance. You can then do things you
+normally would in GDB like set a break point on @var{grub_main}.
+
+Setting breakpoints in modules is trickier since they haven't been loaded
+yet and are loaded at addresses determined at runtime. The module could be
+loaded to different addresses in different QEMU instances. The debug symbols
+in the modules @file{.module} binary, thus are always wrong, and GDB needs
+to be told where to load the symbols to. But this must happen at runtime
+after GRUB2 has determined where the module will get loaded. Luckily the
+@file{gdb_grub} script takes care of this with the @command{runtime_load_module}
+command, which configures GDB to watch for GRUB2 module loading and when
+it does add the module symbols with the appropriate offset.
+
+@node x86_64-efi
+@section x86_64-efi
+
+Using GDB to debug GRUB2 for the x86_64-efi target has some similarities with
+the i386-pc target. Please read and familiarize yourself with the @ref{i386-pc}
+section when reading this one. Extra care must be used to run QEMU such that it
+boots a UEFI firmware. This usually involves either using the @samp{-bios}
+option with a UEFI firmware blob (eg. @file{OVMF.fd}) or loading the firmware
+via pflash. This document will not go further into how to do this as there are
+ample resource on the web.
+
+Like all EFI implementations, on x86_64-efi the (U)EFI firmware that loads
+the GRUB2 EFI application determines at runtime where the application will
+be loaded. This means that we do not know where to tell GDB to load the
+symbols for the GRUB2 core until the (U)EFI firmware determines it. There are
+two good ways of figuring this out when running in QEMU: use a @ref{OVMF debug log,
+debug build of OVMF} and check the debug log, or have GRUB2 say where it is
+loaded. Neither of these are ideal because they both generally give the
+information after GRUB2 is already running, which makes debugging early boot
+infeasible. Technically, the first method does give the load address before
+GRUB2 is run, but without debugging the EFI firmware with symbols, the author
+currently does not know how to cause the OVMF firmware to pause at that point
+to use the load address before GRUB2 is run.
+
+Even after getting the application load address, the loading of core symbols
+is complicated by the fact that the debugging symbols for the kernel are in
+an ELF binary named @file{kernel.exec} while what is in memory are sections
+for the PE32+ EFI binary. When @command{grub-mkimage} creates the PE32+
+binary it condenses several segments from the ELF kernel binary into one
+.data section in the PE32+ binary. This must be taken into account to
+properly load the other non-text sections. Otherwise, GDB will work as
+expected when breaking on functions, but, for instance, global variables
+will point to the wrong address in memory and thus give incorrect values
+(which can be difficult to debug).
+
+The calculating of the correct offsets for sections when loading symbol
+files are taken care of when loading the kernel symbols via the user-defined
+GDB command @command{dynamic_load_kernel_exec_symbols}, which takes one
+argument, the address where the text section is loaded, as determined by
+one of the methods above. Alternatively, the command @command{dynamic_load_symbols}
+with the text section address as an agrument can be called to load the
+kernel symbols and setup loading the module symbols as they are loaded at
+runtime.
+
+In the author's experience, when debugging with QEMU and OVMF, to have
+debugging symbols loaded at the start of GRUB2 execution the GRUB2 EFI
+application must be run via QEMU at least once prior in order to get the
+load address. Two methods for obtaining the load address are described in
+two subsections below. Generally speaking, the load address does not change
+between QEMU runs. There are exceptions to this, namely that different
+GRUB2 EFI applications can be run at different addresses. Also, it has been
+observed that after running the EFI application for the first time, the
+second run will some times have a different load address, but subsequent
+runs of the same EFI application will have the same load address as the
+second run. And it's a near certainty that if the GRUB EFI binary has changed,
+eg. been recompiled, the load address will also be different.
+
+This ability to predict what the load address will be allows one to assume
+the load address on subsequent runs and thus load the symbols before GRUB2
+starts. The following command illustrates this, assuming that QEMU is
+running and waiting for a debugger connection and the current working
+directory is where @file{gdb_grub} resides:
+
+@example
+gdb -x gdb_grub -ex 'dynamic_load_symbols @var{address of .text section}'
+@end example
+
+If you load the symbols in this manner and, after continuing execution, do
+not see output showing the loading of modules symbol, then it is very likely
+that the load address was incorrect.
+
+Another thing to be aware of is how the loading of the GRUB image by the
+firmware affects previously set software breakpoints. On x86 platforms,
+software breakpoints are implemented by GDB by writing a special processor
+instruction at the location of the desired breakpoint. This special instruction
+when executed will stop the program execution and hand control to the
+debugger, GDB. GDB will first save the instruction bytes that are
+overwritten at the breakpoint and will put them back when the breakpoint
+is hit. If GRUB is being run for the first time in QEMU, the firmware will
+be loading the GRUB image into memory where every byte is already set to 0.
+This means that if a breakpoint is set before GRUB is loaded, GDB will save
+the 0-byte(s) where the the special instruction will go. Then when the firmware
+loads the GRUB image and because it is unaware of the debugger, it will
+write the GRUB image to memory, overwriting anything that was there previously,
+notably in this case the instruction that implements the software breakpoint.
+This will be confusing for the person using GDB because GDB will show the
+breakpoint as set, but the brekapoint will never be hit. Furthermore, GDB
+then becomes confused, such that even deleting an recreating the breakpoint
+will not create usable breakpoints. The @file{gdb_grub} script takes care of
+this by saving the breakpoints just before they are overwritten, and then
+restores them at the start of GRUB execution. So breakpoints for GRUB can be
+set before GRUB is loaded, but be mindful of this effect if you are confused
+as to why breakpoints are not getting hit.
+
+Also note, that hardware breakpoints do not suffer this problem. They are
+implemented by having the breakpoint address in special debug registers on
+the CPU. So they can always be set freely without regard to whether GRUB has
+been loaded or not. The reason that hardware breakpoints aren't always used
+is because there are a limited number of them, usually around 4 on various
+CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script
+goes out of its way to not use hardware breakpoints internally and when
+needed use them as short a time as possible, thus allowing the user to have a
+maximal number at their disposal.
+
+@node OVMF debug log
+@subsection OVMF debug log
+
+In order to get the GRUB2 load address from OVMF, first, a debug build
+of OVMF must be obtained (@uref{https://github.com/retrage/edk2-nightly/raw/master/bin/DEBUGX64_OVMF.fd,
+here is one} which is not officially recommended). OVMF will output debug
+messages to a special serial device, which we must add to QEMU. The following
+QEMU command will run the debug OVMF and write the debug messages to a
+file named @file{debug.log}. It is assumed that @file{disk.img} is a disk
+image or block device that is setup to boot GRUB2 EFI.
+
+@example
+qemu-system-x86_64 -bios /path/to/debug/OVMF.fd \
+    -drive file=disk.img,format=raw \
+    -device virtio-scsi-pci,id=scsi0 \
+    -debugcon file:debug.log -global isa-debugcon.iobase=0x402
+@end example
+
+If GRUB2 was started by the (U)EFI firmware, then in the @file{debug.log}
+file one of the last lines should be a log message like:
+@samp{Loading driver at 0x00006AEE000 EntryPoint=0x00006AEE756}. This
+means that the GRUB2 EFI application was loaded at @samp{0x00006AEE000} and
+its .text section is at @samp{0x00006AEE756}.
+
+@node Using the gdbinfo command
+@subsection Using the gdbinfo command
+
+On EFI platforms the command @command{gdbinfo} will output a string that
+is to be run in a GDB session running with the @file{gdb_grub} GDB script.
+
+
 @node Porting
 @chapter Porting
 
-- 
2.34.1


