Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCMqq-00024W-UU
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 12:08:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qCMqo-00023R-J0
 for grub-devel@gnu.org; Thu, 22 Jun 2023 12:08:02 -0400
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qCMqm-0007Xv-AR
 for grub-devel@gnu.org; Thu, 22 Jun 2023 12:08:02 -0400
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-666e5f0d60bso3750273b3a.3
 for <grub-devel@gnu.org>; Thu, 22 Jun 2023 09:07:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687450078;
 x=1690042078; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=OBZccGymua2GoSb/gXaaXNU6BBDrhzXxO8d78BaF3l4=;
 b=rMc5DIGSJ3HqyySvwHxS9Pmb1ykzPniiTgPx8xcuOWrukI+24TX0ajldBCKwpPFAVJ
 LFQeWgxGBb1LH2rFvdbKR7r9zwpC44d2fZggDkVv4l+sp+zRDigkJt9MHXSe3DxLIB8M
 eBosPnI2Ifs1Wf4TVO5LVaLO4f5p0XMmgkgvCOF0xJcdDcC5oxLUjU7dQ4u7YPwsCHNp
 +cBVnGC57YJ/xACJH921uDSHGP8ZzrQvkU16D2bLEYfZhDBYTuDtNqk6jKd/pS8DN4YJ
 jfp9bnAmjqhedJo9Xjz9ffbZHO3BubhrXY0Ug0x2dWlPkN+UsV2K7DVn12HVEvdqraai
 7RAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687450078; x=1690042078;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=OBZccGymua2GoSb/gXaaXNU6BBDrhzXxO8d78BaF3l4=;
 b=MmJrudbNY4TKTMEXSP/Lgj+WjmE2b5rfk4bUo1h9Taw77zFK8QyVBMOXK65959s4lN
 QgzP4Ur5gk9SkjfwNtH7BXLO3Jkt08DUlUdvAPzo5koyookJ7o8Ot0oogr89oKmtQ6pa
 5HchAkqRcfZ7UBE4wcDQh/f4IKvp4vu3BB4XEzKq44PadJvXViDHbsdmQ+oHW+eYylf4
 LRKUtFbg/qNZm/czzjJoy5pPFA2Gvf+pSwxigNyurOtiG672HBD3DxbrBG74q7Kp8zgk
 a+rcLrkh57YEnqsLU+YyH0rJBF0wuydqekgFx6piRRAHlq7yG5+S+VCbhQuTc+UvmTYt
 xi3A==
X-Gm-Message-State: AC+VfDyypyLo5glETkOw0G9awXavy6o5Z9W2jjU946IcAUb10leBDw1x
 b7TWMlsaaBaLLUBCOtvTTti4eg==
X-Google-Smtp-Source: ACHHUZ67VccoQpF/qpmllpCcVfSAUV/gVS3wZySOJvwVRGkvzj52QPGiL9mRfulC4fDqIOquA/VMyA==
X-Received: by 2002:a05:6a00:1a42:b0:662:f0d0:a77d with SMTP id
 h2-20020a056a001a4200b00662f0d0a77dmr14504240pfv.30.1687450077855; 
 Thu, 22 Jun 2023 09:07:57 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 t4-20020a63f344000000b0052c22778e64sm4941431pgj.66.2023.06.22.09.07.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 22 Jun 2023 09:07:57 -0700 (PDT)
Date: Thu, 22 Jun 2023 11:07:40 -0500
From: Glenn Washburn <development@efficientek.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH] docs: Minor edits to debugging chapter
Message-ID: <20230622110740.30c15b91@crass-HP-ZBook-15-G2>
In-Reply-To: <ZI_R7wFDILwOcBzK@dj3ntoo>
References: <ZI_R7wFDILwOcBzK@dj3ntoo>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=development@efficientek.com; helo=mail-pf1-x436.google.com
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
X-List-Received-Date: Thu, 22 Jun 2023 16:08:02 -0000

On Sun, 18 Jun 2023 22:56:31 -0500
Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:

> Small set of wording and grammatical edits which did not make it in time
> for the original review of the chapter.
> 
> Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
> ---
>  docs/grub-dev.texi | 39 +++++++++++++++++++--------------------
>  1 file changed, 19 insertions(+), 20 deletions(-)
> 
> diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> index 72470b42c..05a19c26d 100644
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
> @@ -767,8 +766,8 @@ be loading the GRUB image into memory where every byte is already set to 0.
>  This means that if a breakpoint is set before GRUB is loaded, GDB will save
>  the 0-byte(s) where the the special instruction will go. Then when the firmware
>  loads the GRUB image and because it is unaware of the debugger, it will
> -write the GRUB image to memory, overwriting anything that was there previously,
> -notably in this case the instruction that implements the software breakpoint.
> +write the GRUB image to memory, overwriting anything that was there previously.
> +Notably in this case the instruction that implements the software breakpoint.

This is not a complete sentence (where is the verb?). The sentence is
kind of long, which be what you're trying to change. The phrase
starting with "notably" is a parenthetical phrase. Perhaps it would
be more readable to replace the comma (which is nonetheless correct)
with an emdash (my preference) or put in parenthesis (other ways of
denoting parenthetical phrases).

>  This will be confusing for the person using GDB because GDB will show the
>  breakpoint as set, but the brekapoint will never be hit. Furthermore, GDB
>  then becomes confused, such that even deleting an recreating the breakpoint
> @@ -783,10 +782,10 @@ implemented by having the breakpoint address in special debug registers on
>  the CPU. So they can always be set freely without regard to whether GRUB has
>  been loaded or not. The reason that hardware breakpoints aren't always used
>  is because there are a limited number of them, usually around 4 on various
> -CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script
> -goes out of its way to not use hardware breakpoints internally and when
> -needed use them as short a time as possible, thus allowing the user to have a
> -maximal number at their disposal.
> +CPUs, and specifically exactly 4 for x86 CPUs. The @file{gdb_grub} script goes
> +out of its way to avoid using hardware breakpoints internally, and when needed,

s/, and when/and, when/ would be correct.

The "when needed" is a dependent clause and should be grouped
accordingly for clarity. The comma before the and is optional and
uneeded for this conjunction.

> +uses them as briefly as possible, thus allowing the user to have a maximal
> +number at their disposal.

Perhaps to be more clear the "when needed" should come after "possible"
with no commas.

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

There's a couple of changes that are a matter of personal preference,
but I'm okay with those changes. Thanks for proof reading this.

Glenn

