Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLReb-0003lC-NI
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 08:14:33 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33962)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLReY-0003iq-Ni
	for grub-devel@gnu.org; Tue, 30 Apr 2019 08:14:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLReX-0006eB-Du
	for grub-devel@gnu.org; Tue, 30 Apr 2019 08:14:30 -0400
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:52234)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hLReX-0006YV-54
	for grub-devel@gnu.org; Tue, 30 Apr 2019 08:14:29 -0400
Received: by mail-wm1-x342.google.com with SMTP id j13so3573434wmh.2
	for <grub-devel@gnu.org>; Tue, 30 Apr 2019 05:14:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=cubRbR3V9sC7vsgaRUt5ncAMymi1Ld6RtwUQJ0X7wC8=;
	b=FUetiK48cN6DEEIMtNXec7nARqFkhdj/Fv658AtWep7y5A30yo4JiZsfxzaKnfAscv
	a0ff2Y9g73HO1jz7V5CWWpTn9vnZZ6ZF5tV3h1+vkMNzOcPjh7utNZFthY5bwDaZao4l
	+Vf53uLEgp2amgtqwLKI0wEXVWM3jXQ+MiV/EsdwYZ6vR3xvfiVU3F1MFrPejO3y2gFD
	publ60HPEgP5ZXk8PcwLnq6gzlMjgpqt5ywPlDPthMrGUDZkFKn64XIThToop8OirQ1g
	qiLB4YUEQDMNTAX2J0s4/sUrPl89f7FeU3772+VyvNm9Jlr1SvgUCSYmhAJ2kidWQ0BW
	aWSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=cubRbR3V9sC7vsgaRUt5ncAMymi1Ld6RtwUQJ0X7wC8=;
	b=WmGClJopDcQ0qqFb4UvYnXEUVEZXp8IGrS7qVw20ehIMsR1AIZmLu4SiM2FMyO0+81
	8WJF517QE9MlXf4wz1IC60tTUNulGewl2ohCPImhTHMWfKirLG2NaLRlejyh4QlSXBbP
	QFj7xeguV6Sbl10d/dCGmsn1whHc0qeuC93XXAO6vidruWsFM9y2CQ+WSMEWc4YbmiEZ
	EV+khZVBv6vD1MIjKEIVaqEf93H67bGLSd93daKrHqJaPol4u2lE9j48h3WYeZavFGgt
	ocVc1iBtK5Pu5S8jhTvXitgWICU1/xWtIrxWkIf5XYFfLWevrhcG6MA4iXT68PUv4fiO
	+faQ==
X-Gm-Message-State: APjAAAUswmlnd0+Mjj0LmzGJMG9TdlW6Ro/jf9qhCadVSp1H3bS7sf50
	mcyDVgkIrwOJWXdLwaNEzaFO8A==
X-Google-Smtp-Source: APXvYqyLgoN8eypXrfp8TJuOIOVr9Zm5ljfG0T2qBwtFO7ABXZ8WmixQpsolk6OJ972zareEz8WZqw==
X-Received: by 2002:a1c:964a:: with SMTP id y71mr1966605wmd.101.1556626466124; 
	Tue, 30 Apr 2019 05:14:26 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id k1sm2219205wmi.48.2019.04.30.05.14.25
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 30 Apr 2019 05:14:25 -0700 (PDT)
Date: Tue, 30 Apr 2019 13:14:23 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>, Steve McIntyre <steve@einval.com>,
	Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH] arm: Move trampolines into code section
Message-ID: <20190430121423.gxta5es2c3yjlodh@bivouac.eciton.net>
References: <20190430001217.19304-1-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190430001217.19304-1-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Tue, 30 Apr 2019 12:14:32 -0000

On Tue, Apr 30, 2019 at 02:12:17AM +0200, Alexander Graf wrote:
> When creating T32->A32 transition jumps, the relocation code in grub
> will generate trampolines. These trampolines live in the .data section
> of our PE binary which means they are not marked as executable.

Which was always a bug.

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

Right, so with a brain that's actually awake:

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

This patch only moves the below ifdef/conditional before the above
stanza, which remains unchanged. So this does not affect !armhf at
all. The generated diff is less than helpful here.

>  #ifdef MKIMAGE_ELF32
>    if (image_target->elf_target == EM_ARM)
>      {
>        grub_size_t tramp;
> -      layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> -				      image_target->section_align) - image_target->vaddr_offset;

*boggle*, so we were double adjusting these on arm? That explains why
things were confused/confusing.

>  
>        layout->kernel_size = ALIGN_UP (layout->kernel_size, 16);
>  
> @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *kernel_path,

However, the line just left out of context here
# tramp = arm_get_trampoline_size (e, smd->sections, smd->section_entsize,

>  				       smd->num_sections, image_target);

now looks a bit weird. We set "tramp" but never use it.

>  
>        layout->tramp_off = layout->kernel_size;
> -      layout->kernel_size += ALIGN_UP (tramp, 16);

Because we delete this adjustment.
Why is that no longer needed?

/
    Leif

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

