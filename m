Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLGqW-0001Tt-93
	for mharc-grub-devel@gnu.org; Mon, 29 Apr 2019 20:42:08 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58636)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLGqT-0001TV-E7
	for grub-devel@gnu.org; Mon, 29 Apr 2019 20:42:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLGqS-0007fZ-Cn
	for grub-devel@gnu.org; Mon, 29 Apr 2019 20:42:05 -0400
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:53330)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hLGqS-0007eN-4V
	for grub-devel@gnu.org; Mon, 29 Apr 2019 20:42:04 -0400
Received: by mail-wm1-x344.google.com with SMTP id 26so1594420wmj.3
	for <grub-devel@gnu.org>; Mon, 29 Apr 2019 17:42:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=6hk/OFcEUeHxyixx2Ob7BZa3ktklbJ/DmpnbY3GxEqc=;
	b=a1VFPUZ08zz+y4U52mhI8loiaBNm94dXhLYp5zt+qQN4gTy5DxrNAGHIhGNNAVXt+r
	C9IttEHr4drlP5AaI+QA5XL4FuXQiGV5Jtrizy4qHdp/sgSkfU/VmIcstDW2SwZQzmEi
	xisMSQE9ZZUz7xzkv5JFrp+u63lIf4GeL0aqBcmvQKywQ3lWJ7sjkc6IBj2p6ahMY3Vu
	BXF1ddPDLEQOAew8SiFn721KrpEseO/iSzvgLlArX+xPbb/yB8Qj+YzDmNPQpzdnQyvu
	F6bK1E9lC9an2VaeGC0/mYYnJwdwl02m1aV3LPRpsWmfRVXXqdwjsRPnEz3YK8utA42I
	8F7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=6hk/OFcEUeHxyixx2Ob7BZa3ktklbJ/DmpnbY3GxEqc=;
	b=JR7i5+5h/OsreSvFDpHtLeDgAUJG906Leq32O/ztifXB8cA2wyed3nCsD6tTop8U+6
	3Y4+F9gLaatYsCD07iA/QsbcxaxCtRWFhzgXYGX6VyNOIeke4Mag6GoqrXEJUV+XhoXa
	iiuEg7eAv0srZzFBzmkps+uNyyP2KNBwCDHvyswA3gGhEZQ4lq1LNsruDrqBQLpZlxmG
	OEQkR9DZ0/WvOWkNiFtXYQxPABPbXT3IIREtO/WT1AQU6Sa98+MdAGJUxX2ZVlUECR4t
	cl/Y/0sI60yQxS1KEmOr5cpUDIIkpkUFtDi8TOF4EnehtZwSmqC2Yu5AMF3xK3i8wQ8b
	Hoow==
X-Gm-Message-State: APjAAAWeHHB4nMbLTA1I3tP1dvBChrCLAu3rvbdpUYIPqX+blYrfUnxT
	8AbwSys/AmjNPoxmDo8r6ulhAA==
X-Google-Smtp-Source: APXvYqzuQcDsCw2V8gt4T21tMALoVA3+41P/TQ1Lr00KcaJgIAtE0BJ4ac9xLmPuY84nPv3V4+2xEA==
X-Received: by 2002:a1c:730c:: with SMTP id d12mr1026227wmb.47.1556584921237; 
	Mon, 29 Apr 2019 17:42:01 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	h16sm13406706wrb.31.2019.04.29.17.42.00
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 29 Apr 2019 17:42:00 -0700 (PDT)
Date: Tue, 30 Apr 2019 01:41:59 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>, Steve McIntyre <steve@einval.com>,
	Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH] arm: Move trampolines into code section
Message-ID: <20190430004159.utwwqsedfdhja2cy@bivouac.eciton.net>
References: <20190430001217.19304-1-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190430001217.19304-1-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::344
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
X-List-Received-Date: Tue, 30 Apr 2019 00:42:06 -0000

On Tue, Apr 30, 2019 at 02:12:17AM +0200, Alexander Graf wrote:
> When creating T32->A32 transition jumps, the relocation code in grub
> will generate trampolines. These trampolines live in the .data section
> of our PE binary which means they are not marked as executable.
> 
> This misbehavior was unmasked by commit a51f953f4ee87 ("mkimage: Align
> efi sections on 4k boundary") which made the X/NX boundary more obvious
> because everything became page aligned.
> 
> To put things into proper order, let's move the arm trampolines into the
> .text section instead. That way everyone knows they are executable.
> 
> Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
> Reported-by: Julien ROBIN <julien.robin28@free.fr>
> Reported-by: Leif Lindholm <leif.lindholm@linaro.org>
> 
> Signed-off-by: Alexander Graf <agraf@csgraf.de>

I can confirm that in combination with
"arm: Align section alignment with manual relocation offset code",
this patch resolves all of my test cases for armhf.

I'm going to grab some sleep and run some tests on !armhf tomorrow.

Many thanks for untangling this!

/
    Leif

> ---
>  util/grub-mkimagexx.c | 29 +++++++++++++----------------
>  1 file changed, 13 insertions(+), 16 deletions(-)
> 
> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> index 2059890c3..af23fae52 100644
> --- a/util/grub-mkimagexx.c
> +++ b/util/grub-mkimagexx.c
> @@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *kernel_path,
>  	  }
>        }
>  
> -  layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> -			      image_target->section_align)
> -    - image_target->vaddr_offset;
> -  layout->exec_size = layout->kernel_size;
> -
> -  /* .data */
> -  for (i = 0, s = smd->sections;
> -       i < smd->num_sections;
> -       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> -    if (SUFFIX (is_data_section) (s, image_target))
> -      layout->kernel_size = SUFFIX (put_section) (s, i, layout->kernel_size, smd,
> -						  image_target);
> -
>  #ifdef MKIMAGE_ELF32
>    if (image_target->elf_target == EM_ARM)
>      {
>        grub_size_t tramp;
> -      layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> -				      image_target->section_align) - image_target->vaddr_offset;
>  
>        layout->kernel_size = ALIGN_UP (layout->kernel_size, 16);
>  
> @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *kernel_path,
>  				       smd->num_sections, image_target);
>  
>        layout->tramp_off = layout->kernel_size;
> -      layout->kernel_size += ALIGN_UP (tramp, 16);
>      }
>  #endif
>  
> +  layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> +			      image_target->section_align)
> +    - image_target->vaddr_offset;
> +  layout->exec_size = layout->kernel_size;
> +
> +  /* .data */
> +  for (i = 0, s = smd->sections;
> +       i < smd->num_sections;
> +       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> +    if (SUFFIX (is_data_section) (s, image_target))
> +      layout->kernel_size = SUFFIX (put_section) (s, i, layout->kernel_size, smd,
> +						  image_target);
> +
>    layout->bss_start = layout->kernel_size;
>    layout->end = layout->kernel_size;
>    
> -- 
> 2.16.4
> 

