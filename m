Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPWtM-0003Dg-0G
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2013 07:39:12 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPWtF-00037M-VL
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:39:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPWtA-0005Et-6a
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:39:05 -0400
Received: from mail-ee0-f45.google.com ([74.125.83.45]:42326)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPWtA-0005Ej-0T
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:39:00 -0400
Received: by mail-ee0-f45.google.com with SMTP id c50so2132251eek.32
	for <grub-devel@gnu.org>; Tue, 09 Apr 2013 04:38:59 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=WpxBiQ19KNvjSVAyAu7GvJ1X/Wi5/tx3LG5DI6bi0WM=;
	b=p0bz7+33q1mbOT80EdjxTuSWH9Qn/kebr7et2iNExlEm7t8xACyvpvhQWuh5EyFTDg
	K+4ZcL/jckkYjE5l3IxLTJE6kCz1ZWNSXte9V1s3ZQbfWl4cvaV509tlzeqASyg4DObs
	0XMhbrFbLfEBWC+HdnM+7nLPolZwU8s9Kvcex25cga9sI0p6zBAvKNb/J3c5+ajFUx/W
	nFGNkWFnm+dM+iZR7f5RcJUuJ/SkTgHH6II4q3XulDYX53MhixZZM0mop81DX0luV8Nr
	6tshiP3pUvRBmXSuhovzlv2GisYPmdsIq6d086delaO4KVA9oD43MWWjbTRMn141uBe/
	It/Q==
X-Received: by 10.15.32.67 with SMTP id z43mr49815650eeu.24.1365507539161;
	Tue, 09 Apr 2013 04:38:59 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id cd3sm27690622eeb.6.2013.04.09.04.38.56
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Tue, 09 Apr 2013 04:38:58 -0700 (PDT)
Date: Tue, 9 Apr 2013 11:39:27 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 4/7] Support for ARM/U-Boot platforms
Message-ID: <20130409113927.GX23069@rocoto.smurfnet.nu>
References: <CAF7UmSwm_MMp7Kw4+ozEt4TNQRNTydBFoG_FSA2GuK5ZMSjF2A@mail.gmail.com>
	<51635D98.7020901@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <51635D98.7020901@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQkbyrCNdD6LY4gR9i87oCCsTBbBpBxNjUDXbtgDgWJPxJonBAVYj45WVXsyv6QDV7E2LYEQ
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.45
Cc: phcoder@gmail.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Apr 2013 11:39:10 -0000

On Tue, Apr 09, 2013 at 02:15:20AM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > === added directory 'grub-core/kern/arm/uboot'
> > === added file 'grub-core/kern/arm/uboot/startup.S'
> > --- grub-core/kern/arm/uboot/startup.S	1970-01-01 00:00:00 +0000
> > +++ grub-core/kern/arm/uboot/startup.S	2013-03-24 13:03:31 +0000
[...]
> > +	@ Set up a new stack, beyond the end of copied modules.
> > +	ldr	r3, =GRUB_KERNEL_MACHINE_STACK_SIZE
> > +	add	r3, r1, r3	@ Place stack beyond end of modules
> > +	and	sp, r3, #~0x7	@ Ensure 8-byte alignment
> > +
> > +	@ Since we _are_ the C run-time, we need to manually zero the BSS
> > +	@ region before continuing
> > +	bl	uboot_get_real_bss_start	@ zero from here
> 
> This start is wrong. Even if modules start later due to alignment, BSS
> starts at __bss_start. Additional problem is that both __bss_start and
> _end may be unaligned unless special care is taken (like putting a dummy
> uint32_t at the beginning of BSS by putting it at the end of startup.S
> or using ld options)
 
My main concern here is getting the module start address right.
But see below.

> > +	ldr	r1, =EXT_C(_end)		@ to here
> > +	mov	r2, #0
> > +1:	str	r2, [r0], #4
> > +	cmp	r0, r1
> > +	bne	1b
> > +
> > +	@ Global variables now accessible - store kernel parameters in memory
> > +	ldr     r12, =EXT_C(uboot_machine_type)
> > +	str     r4, [r12]
> > +	ldr     r12, =EXT_C(uboot_boot_data)
> > +	str     r5, [r12]
> > +	
> 
> Instead of temporary stashing the values to registers you can just init
> those values in C code to e.g. 0x55aa55aa so they'll be in .data and so
> accessible from the very beginning.

Neat :)
I'll do that.
 
> > +	b	EXT_C(grub_main)
> > +
> > +	/*
> > +	 * __bss_start does not actually point to the start of the runtime
> > +	 * BSS, but rather to the next byte following the preceding data.
> > +	 */
> 
> Only modules are aligned. BSS itself is still at _bss.
 
My issue with this statement is that this definition of BSS can
include padding before the first symbol inside the BSS.
I accept that it can also contain less-aligned symbols, which is a
problem that I need to handle in the code above.

> > +FUNCTION (uboot_get_real_bss_start)
> > +	ldr	r0, =EXT_C(__bss_start)		@ src
> > +	tst	r0, #(GRUB_KERNEL_MACHINE_MOD_ALIGN - 1)
> > +	beq	1f
> > +	mvn	r1, #(GRUB_KERNEL_MACHINE_MOD_ALIGN - 1)
> > +	and	r0, r0, r1
> > +	add	r0, r0, #(GRUB_KERNEL_MACHINE_MOD_ALIGN)
> 
> Can be trivially simplified to:
> mvn	r1, #(GRUB_KERNEL_MACHINE_MOD_ALIGN - 1)
> add	r0, r0, r1
> and	r0, r0, r1

Yes, I may have been a bit silly when writing the above (and now), but
I don't follow (0xfffffff8 + __bss_start) & 0xfffffff8 ?
Do you mean:
	mvn   r1, #(GRUB_KERNEL_MACHINE_MOD_ALIGN)
	add   r0, r0, #(GRUB_KERNEL_MACHINE_MOD_ALIGN - 1)
	and   r0, r0, r1

> which can be then inlined. Also it's more reliable to save grub_modbase
> as soon as we computed it in asm part (and use 0x55aa55aa trick to make
> it accessible early)
 
OK, that makes sense. And having done that, it can be inlined, since I no
longer need it from within uboot/init.c.

/
    Leif

