Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDpln-0003Qq-83
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2023 13:12:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qDple-0003Jc-BI
 for grub-devel@gnu.org; Mon, 26 Jun 2023 13:12:50 -0400
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qDplb-0007ME-A9
 for grub-devel@gnu.org; Mon, 26 Jun 2023 13:12:45 -0400
Received: by mail-ua1-x932.google.com with SMTP id
 a1e0cc1a2514c-76d846a4b85so1081481241.1
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 10:12:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687799561;
 x=1690391561; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=/TD40NDtIAkICR7SM2Y6c21H9eKv6HF/A8RqIpe3ozI=;
 b=IjN3b2OTI1wuqt2rGBmouQxsAfg2tmsmwBGqQWyV787niASaRvmD71Iko03R2lzy+Z
 h8ElmiB/fRTOEv9O+SwOrK6k3jyvx3qgecW9D9nWSxcJWNlR/hbH5yvMMC/NPGXojzSW
 Jm+PEmC7FuioKZJN+QdAuri4hM1NKrZh03dDOeZUVBsgJl96HNgt45KOmATFsVZtmYKU
 y6XYFuXa5RliTWdq+fF6aNH7d4R6sc4+lACYs2cPF4jtvns2vyyXgMRgFabXwTvRyHmI
 bvAd9KXK4z0nvCNBYG0cWkGSL71i9CsYmk5WUfNOtH587fVp2tXRkJBOeuRaGYYNaDI5
 WIng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687799561; x=1690391561;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/TD40NDtIAkICR7SM2Y6c21H9eKv6HF/A8RqIpe3ozI=;
 b=UcCZiruX50rCueLj7cjICQzzQ10igw1NfOaBc5p8G81VjAKh+sPLQv8wLuzKWkjK5M
 Qb0j7CnzDuvZ5WERocZhJsix6/4uwVwF0rZT3fRGeqb2rElH3mUMhAiZOOCnriUewjt6
 49402tVpZZYi+lwbICaVfnD9UqwsmnnBfS+ovc9D4rK/p47WjikF3/SufuZvIywSVSsm
 LQKv4eEc7SPeYsmkWwgW3pjHDU6lYGncBugqC4LyY2ToIDIrdPisHiSrJPX//UmX7qX6
 CStyiCTEbPAlIXUimtOyNgzueSdG+00vALVoHZCRpj9yYlYPIx/QGQ2uvtmteeHihCjB
 3wiQ==
X-Gm-Message-State: AC+VfDwpgwfgKaSauNUeBUOX7lrYNci7061bvG1A8uhQLUKReC9MkW53
 r1JiPjyipMz+063qXu6EQiLEMQ==
X-Google-Smtp-Source: ACHHUZ5xWsoAW1L6xlOkkvsdLFy4mk2TtrX99dcX2b9N4WkE2SersEOEoIBMXvXgcTvcl3UySNrz3g==
X-Received: by 2002:a67:ff10:0:b0:440:b9d8:f5d0 with SMTP id
 v16-20020a67ff10000000b00440b9d8f5d0mr9618235vsp.35.1687799561426; 
 Mon, 26 Jun 2023 10:12:41 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 g27-20020a67d49b000000b00440a4536855sm295040vsj.25.2023.06.26.10.12.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Jun 2023 10:12:41 -0700 (PDT)
Date: Mon, 26 Jun 2023 12:12:33 -0500
From: Glenn Washburn <development@efficientek.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH v2] docs: Minor edits to debugging chapter
Message-ID: <20230626121233.0e082ae5@crass-HP-ZBook-15-G2>
In-Reply-To: <ZJiVPZNkp-xH0tco@dj3ntoo>
References: <ZJiVPZNkp-xH0tco@dj3ntoo>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::932;
 envelope-from=development@efficientek.com; helo=mail-ua1-x932.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 26 Jun 2023 17:12:53 -0000

On Sun, 25 Jun 2023 14:27:57 -0500
Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:

> Small set of wording and grammatical edits which did not make it in time
> for the original review of the chapter.

LGTM.

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

> 
> Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
> ---
> v2:
> - apply Glenn's suggestions
> 
> Interdiff against v1:
>   diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
>   index 05a19c26d..0834ca562 100644
>   --- a/docs/grub-dev.texi
>   +++ b/docs/grub-dev.texi
>   @@ -766,8 +766,8 @@ be loading the GRUB image into memory where every byte is already set to 0.
>    This means that if a breakpoint is set before GRUB is loaded, GDB will save
>    the 0-byte(s) where the the special instruction will go. Then when the firmware
>    loads the GRUB image and because it is unaware of the debugger, it will
>   -write the GRUB image to memory, overwriting anything that was there previously.
>   -Notably in this case the instruction that implements the software breakpoint.
>   +write the GRUB image to memory, overwriting anything that was there previously ---
>   +notably in this case the instruction that implements the software breakpoint.
>    This will be confusing for the person using GDB because GDB will show the
>    breakpoint as set, but the brekapoint will never be hit. Furthermore, GDB
>    then becomes confused, such that even deleting an recreating the breakpoint
>   @@ -783,8 +783,8 @@ the CPU. So they can always be set freely without regard to whether GRUB has
>    been loaded or not. The reason that hardware breakpoints aren't always used
>    is because there are a limited number of them, usually around 4 on various
>    CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script goes
>   -out of its way to avoid using hardware breakpoints internally, and when needed,
>   -uses them as briefly as possible, thus allowing the user to have a maximal
>   +out of its way to avoid using hardware breakpoints internally and uses them as
>   +briefly as possible when needed, thus allowing the user to have a maximal
>    number at their disposal.
>    
>    @node OVMF debug log
> 
>  docs/grub-dev.texi | 37 ++++++++++++++++++-------------------
>  1 file changed, 18 insertions(+), 19 deletions(-)
> 
> diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> index 72470b42c..0834ca562 100644
> --- a/docs/grub-dev.texi
> +++ b/docs/grub-dev.texi
> @@ -658,11 +658,11 @@ command must be used. We also need to load a binary image, preferably with
>  symbols. This can be done using the GDB command @code{file kernel.exec}, if
>  GDB is started from the @file{grub-core} directory in the GRUB2 build
>  directory. GRUB2 developers have made this more simple by including a GDB
> -script which does much of the setup. This file at @file{grub-core/gdb_grub}
> -of the build directory and is also installed via @command{make install}.
> +script which does much of the setup. This file is at @file{grub-core/gdb_grub}
> +in the build directory and is also installed via @command{make install}.
>  If not building GRUB, the distribution may have a package which installs
>  this GDB script along with debug symbol binaries, such as Debian's
> -@samp{grub-pc-dbg} package. The GDB scripts is intended to by used
> +@samp{grub-pc-dbg} package. The GDB script is intended to be used
>  like so, assuming:
>  
>  @example
> @@ -719,14 +719,13 @@ expected when breaking on functions, but, for instance, global variables
>  will point to the wrong address in memory and thus give incorrect values
>  (which can be difficult to debug).
>  
> -The calculating of the correct offsets for sections when loading symbol
> -files are taken care of when loading the kernel symbols via the user-defined
> -GDB command @command{dynamic_load_kernel_exec_symbols}, which takes one
> -argument, the address where the text section is loaded, as determined by
> -one of the methods above. Alternatively, the command @command{dynamic_load_symbols}
> -with the text section address as an agrument can be called to load the
> -kernel symbols and setup loading the module symbols as they are loaded at
> -runtime.
> +Calculating the correct offsets for sections is taken care of automatically
> +when loading the kernel symbols via the user-defined GDB command
> +@command{dynamic_load_kernel_exec_symbols}, which takes one argument, the
> +address where the text section is loaded as determined by one of the methods
> +above. Alternatively, the command @command{dynamic_load_symbols} with the text
> +section address as an agrument can be called to load the kernel symbols and set
> +up loading the module symbols as they are loaded at runtime.
>  
>  In the author's experience, when debugging with QEMU and OVMF, to have
>  debugging symbols loaded at the start of GRUB2 execution the GRUB2 EFI
> @@ -736,7 +735,7 @@ two subsections below. Generally speaking, the load address does not change
>  between QEMU runs. There are exceptions to this, namely that different
>  GRUB2 EFI applications can be run at different addresses. Also, it has been
>  observed that after running the EFI application for the first time, the
> -second run will some times have a different load address, but subsequent
> +second run will sometimes have a different load address, but subsequent
>  runs of the same EFI application will have the same load address as the
>  second run. And it's a near certainty that if the GRUB EFI binary has changed,
>  eg. been recompiled, the load address will also be different.
> @@ -752,7 +751,7 @@ gdb -x gdb_grub -ex 'dynamic_load_symbols @var{address of .text section}'
>  @end example
>  
>  If you load the symbols in this manner and, after continuing execution, do
> -not see output showing the loading of modules symbol, then it is very likely
> +not see output showing the module symbols loading, then it is very likely
>  that the load address was incorrect.
>  
>  Another thing to be aware of is how the loading of the GRUB image by the
> @@ -767,7 +766,7 @@ be loading the GRUB image into memory where every byte is already set to 0.
>  This means that if a breakpoint is set before GRUB is loaded, GDB will save
>  the 0-byte(s) where the the special instruction will go. Then when the firmware
>  loads the GRUB image and because it is unaware of the debugger, it will
> -write the GRUB image to memory, overwriting anything that was there previously,
> +write the GRUB image to memory, overwriting anything that was there previously ---
>  notably in this case the instruction that implements the software breakpoint.
>  This will be confusing for the person using GDB because GDB will show the
>  breakpoint as set, but the brekapoint will never be hit. Furthermore, GDB
> @@ -783,10 +782,10 @@ implemented by having the breakpoint address in special debug registers on
>  the CPU. So they can always be set freely without regard to whether GRUB has
>  been loaded or not. The reason that hardware breakpoints aren't always used
>  is because there are a limited number of them, usually around 4 on various
> -CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script
> -goes out of its way to not use hardware breakpoints internally and when
> -needed use them as short a time as possible, thus allowing the user to have a
> -maximal number at their disposal.
> +CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script goes
> +out of its way to avoid using hardware breakpoints internally and uses them as
> +briefly as possible when needed, thus allowing the user to have a maximal
> +number at their disposal.
>  
>  @node OVMF debug log
>  @subsection OVMF debug log
> @@ -797,7 +796,7 @@ here is one} which is not officially recommended). OVMF will output debug
>  messages to a special serial device, which we must add to QEMU. The following
>  QEMU command will run the debug OVMF and write the debug messages to a
>  file named @file{debug.log}. It is assumed that @file{disk.img} is a disk
> -image or block device that is setup to boot GRUB2 EFI.
> +image or block device that is set up to boot GRUB2 EFI.
>  
>  @example
>  qemu-system-x86_64 -bios /path/to/debug/OVMF.fd \

