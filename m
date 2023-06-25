Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDVPA-0002v4-IH
	for mharc-grub-devel@gnu.org; Sun, 25 Jun 2023 15:28:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qDVP8-0002ut-VD
 for grub-devel@gnu.org; Sun, 25 Jun 2023 15:28:11 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qDVP6-0006yM-Tg
 for grub-devel@gnu.org; Sun, 25 Jun 2023 15:28:10 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-51d97ba7c01so572496a12.2
 for <grub-devel@gnu.org>; Sun, 25 Jun 2023 12:28:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1687721284; x=1690313284;
 h=content-disposition:mime-version:mail-followup-to:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=6DkgHpwW2Qrr1SikUsKAvFxP47mEyCTW7DiVWidKCdc=;
 b=BTSg/yPwW+hyFFdJwqqXyuhnTD61k7Aw7eCVaoDYFxrxXObD9KpLDsDRxXuufEHYFW
 5+hGisgkxRh8cNytEnz855kTMy/31UB2sA8k3HuxqyUI/GQPh3c0sqSmOIOF+prgIdXO
 047mXmdvPa/vKh3JLIccRDXdLVWoULx8JOs3nSzR21it7LhvuHoZMyjB5rHKUTpk0W1j
 t533i6+zkWILSlGg/rkw9HGDDl6va+ICvrBNuRSpmrSvsU1r7xiRaKESkzaJpXqwae1h
 rK+dVX9L6hTsLVrP6BgZTIG+ggpbpfKz/wupHqq53iwRQZW5pOR8wMkSbhIjj53aEUID
 2IGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687721284; x=1690313284;
 h=content-disposition:mime-version:mail-followup-to:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6DkgHpwW2Qrr1SikUsKAvFxP47mEyCTW7DiVWidKCdc=;
 b=HxVYihUHJ9uG5DYe07sYKfOtiMS+bDU6lNB01C87FzTOlQCnzt1Md0eqxbX669gOjI
 JaxxDk3oqMlS64br/y80M+K9d8XX6pSWTyNNfm9V4b2/2FGs+xITiLwJiD7ThIi7nWbL
 j3bX2j3ggxoVep/LA+ZqMCflt8/uiYixa+5mH0F7Lz/m4Q/0KzAJ+NCQsmNjYOYe2mnt
 hqCuh4rVcPrCs70M01KbHDkfjOQJ9acda9e/1goHH8YL3VoLJ+yMcF83tIiWKBajpyvx
 3HQnd5LbeZAPoGOQkx4S+PmhBAaZ/H2l/lAdvdrN0ig1rxYn+tzz1gw1LYPBNJZ+SNdd
 Y1UQ==
X-Gm-Message-State: AC+VfDyai0/x2ML5wxFvGirY5qrVk04tQ00kv5AH8AUdn4mkRGt8aq4J
 CcNHRcEgTKWyoJN/nqIo+DHao9+bsvY=
X-Google-Smtp-Source: ACHHUZ6rOCjYBFiljR3ogBz1+jnAsgoLtiEwx2n//noX7CsGdsXcEIQ96kjx3R7lzOoPas8jat+LtQ==
X-Received: by 2002:a17:907:928a:b0:988:c3f9:3ad6 with SMTP id
 bw10-20020a170907928a00b00988c3f93ad6mr17199222ejc.42.1687721283546; 
 Sun, 25 Jun 2023 12:28:03 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 w23-20020a17090633d700b0098cf565d98asm2360350eja.22.2023.06.25.12.28.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 25 Jun 2023 12:28:03 -0700 (PDT)
Date: Sun, 25 Jun 2023 14:27:57 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com, dkiper@net-space.pl
Subject: [PATCH v2] docs: Minor edits to debugging chapter
Message-ID: <ZJiVPZNkp-xH0tco@dj3ntoo>
Mail-Followup-To: grub-devel@gnu.org, development@efficientek.com,
 dkiper@net-space.pl
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Sun, 25 Jun 2023 19:28:11 -0000

Small set of wording and grammatical edits which did not make it in time
for the original review of the chapter.

Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
---
v2:
- apply Glenn's suggestions

Interdiff against v1:
  diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
  index 05a19c26d..0834ca562 100644
  --- a/docs/grub-dev.texi
  +++ b/docs/grub-dev.texi
  @@ -766,8 +766,8 @@ be loading the GRUB image into memory where every byte is already set to 0.
   This means that if a breakpoint is set before GRUB is loaded, GDB will save
   the 0-byte(s) where the the special instruction will go. Then when the firmware
   loads the GRUB image and because it is unaware of the debugger, it will
  -write the GRUB image to memory, overwriting anything that was there previously.
  -Notably in this case the instruction that implements the software breakpoint.
  +write the GRUB image to memory, overwriting anything that was there previously ---
  +notably in this case the instruction that implements the software breakpoint.
   This will be confusing for the person using GDB because GDB will show the
   breakpoint as set, but the brekapoint will never be hit. Furthermore, GDB
   then becomes confused, such that even deleting an recreating the breakpoint
  @@ -783,8 +783,8 @@ the CPU. So they can always be set freely without regard to whether GRUB has
   been loaded or not. The reason that hardware breakpoints aren't always used
   is because there are a limited number of them, usually around 4 on various
   CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script goes
  -out of its way to avoid using hardware breakpoints internally, and when needed,
  -uses them as briefly as possible, thus allowing the user to have a maximal
  +out of its way to avoid using hardware breakpoints internally and uses them as
  +briefly as possible when needed, thus allowing the user to have a maximal
   number at their disposal.
   
   @node OVMF debug log

 docs/grub-dev.texi | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index 72470b42c..0834ca562 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -658,11 +658,11 @@ command must be used. We also need to load a binary image, preferably with
 symbols. This can be done using the GDB command @code{file kernel.exec}, if
 GDB is started from the @file{grub-core} directory in the GRUB2 build
 directory. GRUB2 developers have made this more simple by including a GDB
-script which does much of the setup. This file at @file{grub-core/gdb_grub}
-of the build directory and is also installed via @command{make install}.
+script which does much of the setup. This file is at @file{grub-core/gdb_grub}
+in the build directory and is also installed via @command{make install}.
 If not building GRUB, the distribution may have a package which installs
 this GDB script along with debug symbol binaries, such as Debian's
-@samp{grub-pc-dbg} package. The GDB scripts is intended to by used
+@samp{grub-pc-dbg} package. The GDB script is intended to be used
 like so, assuming:
 
 @example
@@ -719,14 +719,13 @@ expected when breaking on functions, but, for instance, global variables
 will point to the wrong address in memory and thus give incorrect values
 (which can be difficult to debug).
 
-The calculating of the correct offsets for sections when loading symbol
-files are taken care of when loading the kernel symbols via the user-defined
-GDB command @command{dynamic_load_kernel_exec_symbols}, which takes one
-argument, the address where the text section is loaded, as determined by
-one of the methods above. Alternatively, the command @command{dynamic_load_symbols}
-with the text section address as an agrument can be called to load the
-kernel symbols and setup loading the module symbols as they are loaded at
-runtime.
+Calculating the correct offsets for sections is taken care of automatically
+when loading the kernel symbols via the user-defined GDB command
+@command{dynamic_load_kernel_exec_symbols}, which takes one argument, the
+address where the text section is loaded as determined by one of the methods
+above. Alternatively, the command @command{dynamic_load_symbols} with the text
+section address as an agrument can be called to load the kernel symbols and set
+up loading the module symbols as they are loaded at runtime.
 
 In the author's experience, when debugging with QEMU and OVMF, to have
 debugging symbols loaded at the start of GRUB2 execution the GRUB2 EFI
@@ -736,7 +735,7 @@ two subsections below. Generally speaking, the load address does not change
 between QEMU runs. There are exceptions to this, namely that different
 GRUB2 EFI applications can be run at different addresses. Also, it has been
 observed that after running the EFI application for the first time, the
-second run will some times have a different load address, but subsequent
+second run will sometimes have a different load address, but subsequent
 runs of the same EFI application will have the same load address as the
 second run. And it's a near certainty that if the GRUB EFI binary has changed,
 eg. been recompiled, the load address will also be different.
@@ -752,7 +751,7 @@ gdb -x gdb_grub -ex 'dynamic_load_symbols @var{address of .text section}'
 @end example
 
 If you load the symbols in this manner and, after continuing execution, do
-not see output showing the loading of modules symbol, then it is very likely
+not see output showing the module symbols loading, then it is very likely
 that the load address was incorrect.
 
 Another thing to be aware of is how the loading of the GRUB image by the
@@ -767,7 +766,7 @@ be loading the GRUB image into memory where every byte is already set to 0.
 This means that if a breakpoint is set before GRUB is loaded, GDB will save
 the 0-byte(s) where the the special instruction will go. Then when the firmware
 loads the GRUB image and because it is unaware of the debugger, it will
-write the GRUB image to memory, overwriting anything that was there previously,
+write the GRUB image to memory, overwriting anything that was there previously ---
 notably in this case the instruction that implements the software breakpoint.
 This will be confusing for the person using GDB because GDB will show the
 breakpoint as set, but the brekapoint will never be hit. Furthermore, GDB
@@ -783,10 +782,10 @@ implemented by having the breakpoint address in special debug registers on
 the CPU. So they can always be set freely without regard to whether GRUB has
 been loaded or not. The reason that hardware breakpoints aren't always used
 is because there are a limited number of them, usually around 4 on various
-CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script
-goes out of its way to not use hardware breakpoints internally and when
-needed use them as short a time as possible, thus allowing the user to have a
-maximal number at their disposal.
+CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script goes
+out of its way to avoid using hardware breakpoints internally and uses them as
+briefly as possible when needed, thus allowing the user to have a maximal
+number at their disposal.
 
 @node OVMF debug log
 @subsection OVMF debug log
@@ -797,7 +796,7 @@ here is one} which is not officially recommended). OVMF will output debug
 messages to a special serial device, which we must add to QEMU. The following
 QEMU command will run the debug OVMF and write the debug messages to a
 file named @file{debug.log}. It is assumed that @file{disk.img} is a disk
-image or block device that is setup to boot GRUB2 EFI.
+image or block device that is set up to boot GRUB2 EFI.
 
 @example
 qemu-system-x86_64 -bios /path/to/debug/OVMF.fd \
-- 
2.39.3


