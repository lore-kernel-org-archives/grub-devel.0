Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKdty-0000eg-NA
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 14:44:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKdtx-0000eU-6K
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:44:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKdtv-0000e8-5q
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:44:56 -0400
Received: from [199.232.76.173] (port=57347 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKdtv-0000e5-1d
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:44:55 -0400
Received: from smtp-vbr13.xs4all.nl ([194.109.24.33]:3308)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KKdtu-0001LK-8m
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:44:54 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.8/8.13.8) with ESMTP id m6KIioHf060428;
	Sun, 20 Jul 2008 20:44:50 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: Colin D Bennett <colin@gibibit.com>
References: <20080623075438.5861e6d1@gibibit.com> <878wwi6bqy.fsf@xs4all.nl>
	<20080704112801.470827ea@gibibit.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 20 Jul 2008 20:45:37 +0200
In-Reply-To: <20080704112801.470827ea@gibibit.com> (Colin D. Bennett's message
	of "Fri, 4 Jul 2008 11:28:01 -0700")
Message-ID: <87tzekiecu.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [RFC] TSC patch v2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 20 Jul 2008 18:44:57 -0000

Colin D Bennett <colin@gibibit.com> writes:

> Here is an updated version of the TSC patch.
>
> I addressed the issues in your comments with the exception of
> supporting x86 CPUs that don't have a TSC (386 and 486).
>
> I eliminated the grub_time_init() function and the call to it in
> grub_main() in favor of having grub_machine_init() simply call
> grub_tsc_calibrate().  The i386-pc and i386-efi platforms use the TSC.
>
> I also changed the grub_millisleep() generic function to use
> grub_get_time_ms() instead of grub_get_rtc() to achieve better
> precision when a higher resolution time function is available.
>
> Please take a look at it and give me your comments when you have a
> chance.  Thanks!


Great!  Sorry I kept you waiting...

> === modified file 'ChangeLog'
> --- ChangeLog	2008-07-04 02:26:10 +0000
> +++ ChangeLog	2008-07-04 18:08:36 +0000
> @@ -1,3 +1,70 @@
> +2008-07-04  Colin D Bennett <colin@gibibit.com>
> +
> +	High resolution timer support.  Implemented for i386 CPU using TSC.
> +	Extracted generic grub_millisleep() so it's linked in only as needed.
> +	This requires a Pentium compatible CPU; currently the code does not
> +	check for this (so it will fail on 386 and 486 machines).

We really need to keep the current machines working.  If you will drop
support for something, please don't do it in a patch but in a separate
discussion so no one will miss it.  But please, I do not think it will
be that hard to keep this.

> +	* conf/i386-efi.rmk: Added TSC high resolution time module, link with
> +	generic grub_millisleep() function.
> +
> +	* conf/i386-pc.rmk: Likewise.
> +
> +	* conf/sparc64-ieee1275.rmk: Add kern/generic/millisleep.c and
> +	kern/generic/get_time_ms.c to kernel, to use generic time functions.
> +
> +	* conf/powerpc-ieee1275.rmk: Add kern/generic/millisleep.c to kernel,
> +	to use generic grub_millisleep() function.
> +
> +	* conf/i386-linuxbios.rmk: Added kern/generic/get_time_ms.c to the
> +	kernel.

Please describe where you change things.  Just have a look at existing
changelog entries how this was done.

> +	* kern/generic/get_time_ms.c (grub_get_time_ms): New file.  Platform
> +	independent implementation of grub_get_time_ms() using the RTC that
> +	can be linked into a platform's kernel when it does not implement its
> +	own specialized grub_get_time_ms() function.

"New file." is sufficient.

> +	* kern/generic/millisleep.c (grub_millisleep): New file.  Extracted
> +	from grub_millisleep_generic() in kern/misc.c and renamed.  Changed it
> +	to use grub_get_time_ms() instead of grub_get_rtc() for better
> +	precision on when high resolution time is available.

Same here.

> +	* kern/misc.c (grub_millisleep_generic): Deleted.  Moved to
> +	kern/generic/millisleep.c so that it is only included in the kernel
> +	image when a platform does not define a specialized version.

"Deleted." is sufficient.  Or better "Removed.", just because most
people use it :-)

> +	* commands/sleep.c (grub_interruptible_millisleep): Uses
> +	grub_get_time_ms() instead of grub_get_rtc() to stay in sync with
> +	grub_millisleep() from kern/generic/millisleep.c.
> +
> +	* include/grub/i386/tsc.h (grub_get_tsc): New file.  Inline function
> +	grub_get_tsc() uses x86 RDTSC instruction (available on Pentium+ CPUs)
> +	to read the counter value for the TSC.
> +	(grub_tsc_calibrate): Declare this function for grub_machine_init().

Same as above.

> +	* kern/i386/tsc.c (grub_get_time_ms): x86 TSC support providing a high
> +	resolution clock.

I would simply say: "New function."

> +	(grub_tsc_calibrate): New function to calibrate the TSC using RTC.

No need to explain what it does.

> +	* include/grub/time.h (grub_get_time_ms): Added grub_get_time_ms()
> +	function to return the current time in millseconds since the epoch.
> +	This supports higher resolution time than grub_get_rtc() on some
> +	platforms such as i386-pc, where the RTC has only about 1/18 s
> +	precision but a higher precision timer such as the TSC is available.

Perhaps: "New prototype."

You forgot to mention you included <grub/types.h>.  Please make sure
you mention all other inclusions of header files you added as well.

> +	* kern/i386/efi/init.c (grub_millisleep): Deleted.  Don't define
> +	grub_millisleep() -- it just called grub_millisleep_generic() but now
> +	it is linked to kern/generic/millisleep.c for the implementation.

Only "Removed." will be sufficient.

> +	* kern/sparc64/ieee1275/init.c (grub_millisleep): Deleted.

Hurray! ;-)

> +	* kern/i386/pc/init.c (grub_machine_init): Call grub_tsc_calibrate().
> +	(grub_millisleep): Deleted.
> +
> +	* kern/ieee1275/init.c (grub_millisleep): Deleted.
> +	(grub_get_rtc): Now calls grub_get_time_ms(), which does the real
> +	work.

As you can see from my comments, you do not have to say what something
does in the changelog entry.  Our changelog entries log changes only,
not the rationale why it was changed, that should perhaps go into
comments inside the sourcecode.  If you want, you can explain why you
made the changes at the beginning of the changelog entry (although I
wouldn't use it for any change), like you did. :-)

I noticed a few changes that were not in the Changelog entry.  Can you
please make sure everything is in the changelog entry?  If the
ChangeLog does not exactly describe what changed in the patch, it will
become harder for me to review the patch...

>  2008-07-04  Pavel Roskin  <proski@gnu.org>
>  
>  	* kern/i386/linuxbios/init.c (grub_machine_init): Cast addr to
>
> === modified file 'commands/sleep.c'
> --- commands/sleep.c	2008-05-16 20:55:29 +0000
> +++ commands/sleep.c	2008-07-04 16:55:48 +0000
> @@ -43,15 +43,15 @@
>    grub_printf ("%d    ", n);
>  }
>  
> -/* Based on grub_millisleep() from kern/misc.c.  */
> +/* Based on grub_millisleep() from kern/generic/millisleep.c.  */
>  static int
>  grub_interruptible_millisleep (grub_uint32_t ms)
>  {
> -  grub_uint32_t end_at;
> -  
> -  end_at = grub_get_rtc () + grub_div_roundup (ms * GRUB_TICKS_PER_SECOND, 1000);
> -  
> -  while (grub_get_rtc () < end_at)
> +  grub_uint64_t start;
> +
> +  start = grub_get_time_ms ();
> +
> +  while (grub_get_time_ms () - start < ms)
>      if (grub_checkkey () >= 0 &&
>  	GRUB_TERM_ASCII_CHAR (grub_getkey ()) == GRUB_TERM_ESC)
>        return 1;
>
> === modified file 'conf/i386-efi.rmk'
> --- conf/i386-efi.rmk	2008-06-19 04:14:16 +0000
> +++ conf/i386-efi.rmk	2008-07-03 04:19:16 +0000
> @@ -84,7 +84,9 @@
>  	kern/misc.c kern/mm.c kern/loader.c kern/rescue.c kern/term.c \
>  	kern/i386/dl.c kern/i386/efi/init.c kern/parser.c kern/partition.c \
>  	kern/env.c symlist.c kern/efi/efi.c kern/efi/init.c kern/efi/mm.c \
> -	term/efi/console.c disk/efi/efidisk.c
> +	term/efi/console.c disk/efi/efidisk.c \
> +	kern/i386/tsc.c \
> +	kern/generic/millisleep.c
>  kernel_mod_HEADERS = arg.h boot.h cache.h device.h disk.h dl.h elf.h elfload.h \
>  	env.h err.h file.h fs.h kernel.h loader.h misc.h mm.h net.h parser.h \
>  	partition.h pc_partition.h rescue.h symbol.h term.h time.h types.h \
>
> === modified file 'conf/i386-linuxbios.rmk'
> --- conf/i386-linuxbios.rmk	2008-06-19 04:14:16 +0000
> +++ conf/i386-linuxbios.rmk	2008-07-04 16:55:48 +0000
> @@ -18,6 +18,7 @@
>  	kern/misc.c kern/mm.c kern/loader.c kern/rescue.c kern/term.c \
>  	kern/i386/dl.c kern/parser.c kern/partition.c \
>  	kern/env.c \
> +	kern/generic/get_time_ms.c \
>  	term/i386/pc/console.c \
>  	term/i386/pc/at_keyboard.c term/i386/pc/vga_text.c \
>  	symlist.c
>
> === modified file 'conf/i386-pc.rmk'
> --- conf/i386-pc.rmk	2008-06-19 04:14:16 +0000
> +++ conf/i386-pc.rmk	2008-07-03 04:19:16 +0000
> @@ -43,6 +43,8 @@
>  	kern/disk.c kern/dl.c kern/file.c kern/fs.c kern/err.c \
>  	kern/misc.c kern/mm.c kern/loader.c kern/rescue.c kern/term.c \
>  	kern/i386/dl.c kern/i386/pc/init.c kern/parser.c kern/partition.c \
> +	kern/i386/tsc.c \
> +	kern/generic/millisleep.c \
>  	kern/env.c \
>  	term/i386/pc/console.c \
>  	symlist.c
>
> === modified file 'conf/powerpc-ieee1275.rmk'
> --- conf/powerpc-ieee1275.rmk	2008-06-19 04:14:16 +0000
> +++ conf/powerpc-ieee1275.rmk	2008-07-03 04:19:16 +0000
> @@ -85,6 +85,7 @@
>  	kern/ieee1275/init.c term/ieee1275/ofconsole.c 		\
>  	kern/ieee1275/openfw.c disk/ieee1275/ofdisk.c 		\
>  	kern/parser.c kern/partition.c kern/env.c kern/powerpc/dl.c 	\
> +	kern/generic/millisleep.c                                       \
>  	symlist.c kern/powerpc/cache.S
>  kernel_elf_HEADERS = grub/powerpc/ieee1275/ieee1275.h
>  kernel_elf_CFLAGS = $(COMMON_CFLAGS)
>
> === modified file 'conf/sparc64-ieee1275.rmk'
> --- conf/sparc64-ieee1275.rmk	2008-06-19 00:04:59 +0000
> +++ conf/sparc64-ieee1275.rmk	2008-07-03 04:19:16 +0000
> @@ -73,6 +73,7 @@
>  	kern/rescue.c kern/term.c term/ieee1275/ofconsole.c \
>  	kern/sparc64/ieee1275/openfw.c disk/ieee1275/ofdisk.c \
>  	kern/partition.c kern/env.c kern/sparc64/dl.c symlist.c \
> +	kern/generic/millisleep.c kern/generic/get_time_ms.c \
>  	kern/sparc64/cache.S kern/parser.c
>  kernel_elf_HEADERS = grub/sparc64/ieee1275/ieee1275.h
>  kernel_elf_CFLAGS = $(COMMON_CFLAGS)
>
> === added file 'include/grub/i386/tsc.h'
> --- include/grub/i386/tsc.h	1970-01-01 00:00:00 +0000
> +++ include/grub/i386/tsc.h	2008-07-04 17:55:21 +0000
> @@ -0,0 +1,43 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2008  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#ifndef KERNEL_CPU_TSC_HEADER
> +#define KERNEL_CPU_TSC_HEADER	1
> +
> +#include <grub/types.h>
> +
> +/* Read the TSC value, which increments with each CPU clock cycle. */

Very minor nitpick, but for consistency.  After a "." we insert two
spaces.

> +static __inline grub_uint64_t
> +grub_get_tsc (void)
> +{
> +  grub_uint32_t lo, hi;
> +
> +  /* The CPUID instruction is a 'serializing' instruction, and
> +     avoids out-of-order execution of the RDTSC instruction. */
> +  __asm__ __volatile__ ("xorl %%eax, %%eax\n\t"
> +                        "cpuid":::"%rax", "%rbx", "%rcx", "%rdx");
> +  /* Read TSC value.  We cannot use "=A", since this would use
> +     %rax on x86_64. */
> +  __asm__ __volatile__ ("rdtsc":"=a" (lo), "=d" (hi));
> +
> +  return (((grub_uint64_t) hi) << 32) | lo;
> +}
> +
> +void grub_tsc_calibrate (void);
> +
> +#endif /* ! KERNEL_CPU_TSC_HEADER */
>
> === modified file 'include/grub/time.h'
> --- include/grub/time.h	2007-10-22 19:02:16 +0000
> +++ include/grub/time.h	2008-07-03 04:19:16 +0000
> @@ -1,6 +1,6 @@
>  /*
>   *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2007  Free Software Foundation, Inc.
> + *  Copyright (C) 2007, 2008  Free Software Foundation, Inc.
>   *
>   *  GRUB is free software: you can redistribute it and/or modify
>   *  it under the terms of the GNU General Public License as published by
> @@ -19,12 +19,13 @@
>  #ifndef KERNEL_TIME_HEADER
>  #define KERNEL_TIME_HEADER	1
>  
> +#include <grub/types.h>

You forgot this in the ChangeLog entry.

>  #include <grub/symbol.h>
>  #include <grub/machine/time.h>
>  #include <grub/cpu/time.h>
>  
>  void EXPORT_FUNC(grub_millisleep) (grub_uint32_t ms);
> -void EXPORT_FUNC(grub_millisleep_generic) (grub_uint32_t ms);
> +grub_uint64_t EXPORT_FUNC(grub_get_time_ms) (void);
>  
>  static __inline void
>  grub_sleep (grub_uint32_t s)
>
> === added directory 'kern/generic'
> === added file 'kern/generic/get_time_ms.c'
> --- kern/generic/get_time_ms.c	1970-01-01 00:00:00 +0000
> +++ kern/generic/get_time_ms.c	2008-07-04 16:55:48 +0000
> @@ -0,0 +1,37 @@
> +/* get_time_ms.c - generic time implementation -- using platform RTC.
> + * The generic implementation of these functions can be used for architectures
> + * or platforms that do not have a more specialized implementation. */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2008  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/time.h>
> +#include <grub/misc.h>
> +
> +/* Calculate the time in milliseconds since the epoch based on the RTC. */
> +grub_uint64_t
> +grub_get_time_ms (void)
> +{
> +  /* By dimensional analysis: 
> +    
> +      1000 ms   N rtc ticks       1 s
> +      ------- * ----------- * ----------- = 1000*N/T ms
> +        1 s          1        T rtc ticks
> +   */
> +  grub_uint64_t ticks_ms_per_sec = ((grub_uint64_t) 1000) * grub_get_rtc ();
> +  return grub_divmod64 (ticks_ms_per_sec, GRUB_TICKS_PER_SECOND, 0);
> +}
>
> === added file 'kern/generic/millisleep.c'
> --- kern/generic/millisleep.c	1970-01-01 00:00:00 +0000
> +++ kern/generic/millisleep.c	2008-07-04 16:55:48 +0000
> @@ -0,0 +1,39 @@
> +/* millisleep.c - generic millisleep function.
> + * The generic implementation of these functions can be used for architectures
> + * or platforms that do not have a more specialized implementation. */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 1999,2000,2001,2002,2003,2004,2005,2006,2007,2008  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/misc.h>
> +#include <grub/time.h>
> +
> +void
> +grub_millisleep (grub_uint32_t ms)
> +{
> +  grub_uint64_t start;
> +
> +  start = grub_get_time_ms ();
> +
> +  /* Instead of setting an end time and looping while the current time is 
> +     less than that, comparing the elapsed sleep time with the desired sleep
> +     time handles the (unlikely!) case that the timer would wrap around 
> +     during the sleep. */
> +
> +  while (grub_get_time_ms () - start < ms)
> +    grub_cpu_idle ();
> +}
>
> === modified file 'kern/i386/efi/init.c'
> --- kern/i386/efi/init.c	2007-10-22 18:59:33 +0000
> +++ kern/i386/efi/init.c	2008-07-04 17:55:21 +0000
> @@ -25,18 +25,13 @@
>  #include <grub/cache.h>
>  #include <grub/kernel.h>
>  #include <grub/efi/efi.h>
> -#include <grub/time.h>

Did you mention this in the changelog entry?

> -
> -void
> -grub_millisleep (grub_uint32_t ms)
> -{
> -  grub_millisleep_generic (ms);
> -}
> +#include <grub/cpu/tsc.h>
>  
>  void
>  grub_machine_init (void)
>  {
>    grub_efi_init ();
> +  grub_tsc_calibrate ();
>  }

You forgot this one too.

>  void
>
> === modified file 'kern/i386/pc/init.c'
> --- kern/i386/pc/init.c	2008-06-15 17:21:16 +0000
> +++ kern/i386/pc/init.c	2008-07-04 18:03:26 +0000
> @@ -30,6 +30,7 @@
>  #include <grub/env.h>
>  #include <grub/cache.h>
>  #include <grub/time.h>
> +#include <grub/cpu/tsc.h>
>  
>  struct mem_region
>  {
> @@ -46,12 +47,6 @@
>  grub_size_t grub_os_area_size;
>  grub_size_t grub_lower_mem, grub_upper_mem;
>  
> -void
> -grub_millisleep (grub_uint32_t ms)
> -{
> -  grub_millisleep_generic (ms);
> -}
> -
>  void 
>  grub_arch_sync_caches (void *address __attribute__ ((unused)),
>  		       grub_size_t len __attribute__ ((unused)))
> @@ -231,6 +226,8 @@
>    
>    if (! grub_os_area_addr)
>      grub_fatal ("no upper memory");
> +
> +  grub_tsc_calibrate ();
>  }

This looks weird...  Which function did you change here and did you
mention it in the changelog entry?  Did you use "diff -up"?

>  void
>
> === added file 'kern/i386/tsc.c'
> --- kern/i386/tsc.c	1970-01-01 00:00:00 +0000
> +++ kern/i386/tsc.c	2008-07-04 17:55:21 +0000
> @@ -0,0 +1,89 @@
> +/* kern/i386/tsc.c - x86 TSC time source implementation
> + * Requires Pentium or better x86 CPU that supports the RDTSC instruction.
> + * This module uses the RTC (via grub_get_rtc()) to calibrate the TSC to 
> + * real time.
> + *
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2008  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/types.h>
> +#include <grub/time.h>
> +#include <grub/misc.h>
> +#include <grub/i386/tsc.h>
> +
> +/* Calibrated reference for TSC=0.  This defines the time since the epoch in 
> +   milliseconds that TSC=0 refers to. */
> +static grub_uint64_t tsc_boot_time;
> +
> +/* Calibrated TSC rate.  (In TSC ticks per millisecond.) */
> +static grub_uint64_t tsc_ticks_per_ms;
> +
> +
> +/* Declared in <grub/time.h>. */
> +grub_uint64_t
> +grub_get_time_ms (void)
> +{
> +  return tsc_boot_time + grub_divmod64 (grub_get_tsc (), tsc_ticks_per_ms, 0);
> +}
> +
> +
> +/* How many RTC ticks to use for calibration loop. (>= 1) */
> +#define CALIBRATION_TICKS 2
> +
> +/* Calibrate the TSC based on the RTC.  */
> +void
> +grub_tsc_calibrate (void)
> +{
> +  /* First calbrate the TSC rate (relative, not absolute time). */
> +  grub_uint64_t start_tsc;
> +  grub_uint64_t end_tsc;
> +  grub_uint32_t initial_tick;
> +  grub_uint32_t start_tick;
> +  grub_uint32_t end_tick;
> +
> +  /* Wait for the start of the next tick;
> +     we'll base out timing off this edge. */
> +  initial_tick = grub_get_rtc ();
> +  do
> +    {
> +      start_tick = grub_get_rtc ();
> +    }
> +  while (start_tick == initial_tick);
> +  start_tsc = grub_get_tsc ();
> +
> +  /* Wait for the start of the next tick.  This will
> +     be the end of the 1-tick period. */
> +  do
> +    {
> +      end_tick = grub_get_rtc ();
> +    }
> +  while (end_tick - start_tick < CALIBRATION_TICKS);
> +  end_tsc = grub_get_tsc ();
> +
> +  tsc_ticks_per_ms =
> +    grub_divmod64 (grub_divmod64
> +                   (end_tsc - start_tsc, end_tick - start_tick, 0)
> +                   * GRUB_TICKS_PER_SECOND, 1000, 0);
> +
> +  /* Reference the TSC zero (boot time) to the epoch to 
> +     get an absolute real time reference. */
> +  grub_uint64_t ms_since_boot = grub_divmod64 (end_tsc, tsc_ticks_per_ms, 0);
> +  grub_uint64_t mstime_now = grub_divmod64 ((grub_uint64_t) 1000 * end_tick,
> +                                            GRUB_TICKS_PER_SECOND,
> +                                            0);
> +  tsc_boot_time = mstime_now - ms_since_boot;
> +}
>
> === modified file 'kern/ieee1275/init.c'
> --- kern/ieee1275/init.c	2008-07-04 02:01:55 +0000
> +++ kern/ieee1275/init.c	2008-07-04 18:06:56 +0000
> @@ -47,12 +47,6 @@
>  extern char _end[];
>  
>  void
> -grub_millisleep (grub_uint32_t ms)
> -{
> -  grub_millisleep_generic (ms);
> -}
> -
> -void
>  grub_exit (void)
>  {
>    grub_ieee1275_exit ();
> @@ -260,8 +254,8 @@
>    grub_console_fini ();
>  }
>  
> -grub_uint32_t
> -grub_get_rtc (void)
> +grub_uint64_t
> +grub_get_time_ms (void)
>  {
>    grub_uint32_t msecs = 0;
>  
> @@ -270,6 +264,12 @@
>    return msecs;
>  }
>  
> +grub_uint32_t
> +grub_get_rtc (void)
> +{
> +  return grub_get_time_ms ();
> +}
> +
>  grub_addr_t
>  grub_arch_modules_addr (void)
>  {
>
> === modified file 'kern/misc.c'
> --- kern/misc.c	2008-06-15 23:42:48 +0000
> +++ kern/misc.c	2008-07-04 18:03:26 +0000
> @@ -23,7 +23,6 @@
>  #include <stdarg.h>
>  #include <grub/term.h>
>  #include <grub/env.h>
> -#include <grub/time.h>
>  
>  void *
>  grub_memmove (void *dest, const void *src, grub_size_t n)
> @@ -1018,17 +1017,6 @@
>    return p - dest;
>  }
>  
> -void
> -grub_millisleep_generic (grub_uint32_t ms)
> -{
> -  grub_uint32_t end_at;
> -
> -  end_at = grub_get_rtc () + grub_div_roundup (ms * GRUB_TICKS_PER_SECOND, 1000);
> -
> -  while (grub_get_rtc () < end_at)
> -    grub_cpu_idle ();
> -}
> -
>  /* Abort GRUB. This function does not return.  */
>  void
>  grub_abort (void)
>
> === modified file 'kern/sparc64/ieee1275/init.c'
> --- kern/sparc64/ieee1275/init.c	2007-10-22 18:59:33 +0000
> +++ kern/sparc64/ieee1275/init.c	2008-07-04 17:55:21 +0000
> @@ -66,12 +66,6 @@
>    /* Never reached.  */
>  }
>  
> -void
> -grub_millisleep (grub_uint32_t ms)
> -{
> -  grub_millisleep_generic (ms);
> -}
> -
>  int
>  grub_ieee1275_test_flag (enum grub_ieee1275_flag flag)
>  {



