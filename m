Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZRmNo-0000I7-HU
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2015 15:17:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZRmNi-0000Gi-27
	for grub-devel@gnu.org; Tue, 18 Aug 2015 15:17:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZRmNd-0000es-Q3
	for grub-devel@gnu.org; Tue, 18 Aug 2015 15:17:10 -0400
Received: from mail-vk0-x22c.google.com ([2607:f8b0:400c:c05::22c]:33585)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZRmNd-0000en-Hp
	for grub-devel@gnu.org; Tue, 18 Aug 2015 15:17:05 -0400
Received: by vkao123 with SMTP id o123so13172912vka.0
	for <grub-devel@gnu.org>; Tue, 18 Aug 2015 12:17:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=piLq6OpGhkHlG7XOpQ1+ss3Tlrqk2CBiedxgJ5VtlVo=;
	b=BifxMW5Z1LW5jPh8hU8GTiepvtFgcB16oBceW1mzcaH3GoQS1o98jWGFZ7hBKzOjmm
	yambtRb6dzbg/1YEs+DV+z/xb8+s68jBfzVX0zki0psKn4ZFi7f/c7abDVKBoYrKcdWT
	hd2qzoaWqdJA2CBdjQNElXDdi8iJKZuw80RbHu0Z/5Ka2nYymVI52AiQCCfQrczlqUiw
	QQWAXwByo6Uw/hp3kxEll1xsATqR+6cJclOMS+8O9Sl5XM31EkHjU3djzwn0FCE0glOZ
	Ad7mOGubhTUK6iSZYr9zvoQmYoe32U0nwuDdO8BYRLpk920uLfLeJh/GIwB2tvj6Nzet
	PClw==
MIME-Version: 1.0
X-Received: by 10.52.110.68 with SMTP id hy4mr2900208vdb.89.1439925425157;
	Tue, 18 Aug 2015 12:17:05 -0700 (PDT)
Received: by 10.31.204.7 with HTTP; Tue, 18 Aug 2015 12:17:05 -0700 (PDT)
In-Reply-To: <CALdTtnv-uhEKm9Jd1aN=roUXfvye02F6nNed=ByXYg2y3MF4DA@mail.gmail.com>
References: <20150818173044.GA2020@fluid.dannf>
	<CAKcyEGoSBs1=Ze7Oe0f5ciQFcSCadM4Ta6ABzyG_xOO8ieQ-LA@mail.gmail.com>
	<CALdTtnv-uhEKm9Jd1aN=roUXfvye02F6nNed=ByXYg2y3MF4DA@mail.gmail.com>
Date: Tue, 18 Aug 2015 13:17:05 -0600
Message-ID: <CAKcyEGoN1dfbpVH=xWPKCXGT11NYWGWdpJLdgHDCB-WRcFQEhQ@mail.gmail.com>
Subject: Re: [PATCH] [RFC] Add exitcode support
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec548a64d783ba3051d9ac3fd
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::22c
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
X-List-Received-Date: Tue, 18 Aug 2015 19:17:14 -0000

--bcaec548a64d783ba3051d9ac3fd
Content-Type: text/plain; charset=UTF-8

On Tue, Aug 18, 2015 at 12:56 PM, Dann Frazier <dann.frazier@canonical.com>
wrote:

> On Tue, Aug 18, 2015 at 12:03 PM, Ben Hildred <42656e@gmail.com> wrote:
> > I only briefly scanned this, but this is cool (at least the idea is
> > something I want to see implemented everywhere it makes sense to do so).
>
> Cool, thanks for the feedback :)
>
> > Just one humdinger of a question: does efi assume nonzero is an error?
> Does
> > platform X assume a  nonzero exit is an error? Do we want to assume
> nonzero
> > is an error? What do we do when these assumptions do not agree?
>
> This is the reason for the GRUB_EXITCODE abstraction. I thought we
> could abstract out the behaviors users would like to request (e.g.,
> try the next boot device, halt, report an error, etc), and then map
> those to the proper behavior for the underlying platform (if
> supported). Right now I've implemented two behaviors:
>
>   - GRUB_EXITCODE_NONE, which retains existing behavior
>
Is this true or false in a boolean context?

>   - GRUB_EXITCODE_NEXT (aka exit 1), meaning try the next
> firmware-defined boot device.
>
Is this true or false in a boolean context?

>
> Perhaps this should actually be string arguments to exit ('exit next')
> instead of forcing the user to lookup integer codes. And perhaps it'd
> be more honest to call them "hints" instead of "codes".
>
> Let's assume for a minute that I have compiled grub as a multiboot image
and have called it from another bootloader, say iPXE.Now iPXE assumes that
any false return is an error. What happens when grub returns with exit
next, does iPXE get a true or false? What about exit fred where fred is not
defined by any platform? What if I do an exit config which is only defined
for coreboot?


> > My off the cuff recommendation is for grub to make no assumptions about
> how
> > exit's value will be used in a general case but to instead have a per
> > platform predefined variable (may EXITTYPE) which would provide to the
> > script the semantics of the exit value. I would propose that the first
> three
> > possible values be 'ignored', 'errorlevel', and 'zeroerror'. This would
> > handle all current models that I am aware of. specifically it gives known
> > true and false values everywhere.
>
> I think we're generally on the same page. I do think I prefer passing
> down an abstract request to the low level grub_exit() function vs. a
> series of platform-specific variables because it gives the platform
> code the ability to execute additional code if necessary - e.g.
> setting fw environment variable.
>
> I prefer an integer value being passed to exit, with a hint to tell us how
to interpret the value specifically indicating if zero is true (like shell)
or false (like perl). I would not be specifically opposed to string exits
(aside from code size issues), but string to number mapping  may introduce
error conditions, and what do you do if exit fails?

 -dann
>
> > On Tue, Aug 18, 2015 at 11:30 AM, dann frazier <
> dann.frazier@canonical.com>
> > wrote:
> >>
> >> Some platforms are capable of changing behavior based on the bootloader
> >> exit code. In particular, UEFI boot managers use this code to determine
> >> if they should try the next boot entry or not. I'd like to use this as
> >> a way to make my PXE server tell clients to attempt to boot from their
> >> next entry (presumably an on-disk OS), providing something akin to
> >> pxelinux's "localboot".
> >>
> >> The implementation here is to add a new optional argument to the exit
> >> command. The platform-specific grub_exit() implementations can then
> >> translate it into a platform-appropriate exit code.
> >>
> >> Signed-off-by: dann frazier <dann.frazier@canonical.com>
> >> ---
> >>  grub-core/commands/minicmd.c         | 12 ++++++++----
> >>  grub-core/kern/efi/efi.c             | 20 ++++++++++++++++++--
> >>  grub-core/kern/emu/misc.c            |  3 ++-
> >>  grub-core/kern/i386/coreboot/init.c  |  3 ++-
> >>  grub-core/kern/i386/qemu/init.c      |  3 ++-
> >>  grub-core/kern/ieee1275/init.c       |  3 ++-
> >>  grub-core/kern/mips/arc/init.c       |  3 ++-
> >>  grub-core/kern/mips/loongson/init.c  |  3 ++-
> >>  grub-core/kern/mips/qemu_mips/init.c |  3 ++-
> >>  grub-core/kern/misc.c                |  3 ++-
> >>  grub-core/kern/uboot/init.c          |  5 +++--
> >>  grub-core/kern/xen/init.c            |  2 +-
> >>  include/grub/exitcode.h              | 30
> ++++++++++++++++++++++++++++++
> >>  include/grub/misc.h                  |  3 ++-
> >>  14 files changed, 78 insertions(+), 18 deletions(-)
> >>  create mode 100644 include/grub/exitcode.h
> >>
> >> diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/minicmd.c
> >> index a3a1182..d67cdf1 100644
> >> --- a/grub-core/commands/minicmd.c
> >> +++ b/grub-core/commands/minicmd.c
> >> @@ -28,6 +28,7 @@
> >>  #include <grub/loader.h>
> >>  #include <grub/command.h>
> >>  #include <grub/i18n.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  GRUB_MOD_LICENSE ("GPLv3+");
> >>
> >> @@ -178,10 +179,13 @@ grub_mini_cmd_lsmod (struct grub_command *cmd
> >> __attribute__ ((unused)),
> >>  /* exit */
> >>  static grub_err_t __attribute__ ((noreturn))
> >>  grub_mini_cmd_exit (struct grub_command *cmd __attribute__ ((unused)),
> >> -                   int argc __attribute__ ((unused)),
> >> -                   char *argv[] __attribute__ ((unused)))
> >> +                   int argc, char *argv[])
> >> +
> >>  {
> >> -  grub_exit ();
> >> +  grub_exitcode_t exitcode;
> >> +
> >> +  exitcode = argc ? grub_strtoul(argv[0], 0, 10) : GRUB_EXITCODE_NONE;
> >> +  grub_exit (exitcode);
> >>    /* Not reached.  */
> >>  }
> >>
> >> @@ -207,7 +211,7 @@ GRUB_MOD_INIT(minicmd)
> >>                            0, N_("Show loaded modules."));
> >>    cmd_exit =
> >>      grub_register_command ("exit", grub_mini_cmd_exit,
> >> -                          0, N_("Exit from GRUB."));
> >> +                          N_("[EXITCODE]"), N_("Exit from GRUB."));
> >>  }
> >>
> >>  GRUB_MOD_FINI(minicmd)
> >> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> >> index caf9bcc..33fb737 100644
> >> --- a/grub-core/kern/efi/efi.c
> >> +++ b/grub-core/kern/efi/efi.c
> >> @@ -28,6 +28,7 @@
> >>  #include <grub/kernel.h>
> >>  #include <grub/mm.h>
> >>  #include <grub/loader.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  /* The handle of GRUB itself. Filled in by the startup code.  */
> >>  grub_efi_handle_t grub_efi_image_handle;
> >> @@ -155,11 +156,26 @@ grub_efi_get_loaded_image (grub_efi_handle_t
> >> image_handle)
> >>  }
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode)
> >>  {
> >> +  grub_efi_status_t efi_status;
> >> +
> >>    grub_machine_fini (GRUB_LOADER_FLAG_NORETURN);
> >> +
> >> +  /* Map the GRUB exitcode to a suitable EFI status */
> >> +  switch (exitcode)
> >> +    {
> >> +    case GRUB_EXITCODE_NEXT:
> >> +      /* Anything other than EFI_SUCCESS will do (UEFI 2.5 section
> 3.1.1)
> >> */
> >> +      efi_status = GRUB_EFI_LOAD_ERROR;
> >> +      break;
> >> +    default:
> >> +      efi_status = GRUB_EFI_SUCCESS;
> >> +      break;
> >> +    }
> >> +
> >>    efi_call_4 (grub_efi_system_table->boot_services->exit,
> >> -              grub_efi_image_handle, GRUB_EFI_SUCCESS, 0, 0);
> >> +              grub_efi_image_handle, efi_status, 0, 0);
> >>    for (;;) ;
> >>  }
> >>
> >> diff --git a/grub-core/kern/emu/misc.c b/grub-core/kern/emu/misc.c
> >> index bb606da..4f345d6 100644
> >> --- a/grub-core/kern/emu/misc.c
> >> +++ b/grub-core/kern/emu/misc.c
> >> @@ -35,6 +35,7 @@
> >>  #include <grub/i18n.h>
> >>  #include <grub/time.h>
> >>  #include <grub/emu/misc.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  int verbosity;
> >>
> >> @@ -135,7 +136,7 @@ xasprintf (const char *fmt, ...)
> >>  #endif
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    exit (1);
> >>  }
> >> diff --git a/grub-core/kern/i386/coreboot/init.c
> >> b/grub-core/kern/i386/coreboot/init.c
> >> index 3314f02..07294a1 100644
> >> --- a/grub-core/kern/i386/coreboot/init.c
> >> +++ b/grub-core/kern/i386/coreboot/init.c
> >> @@ -35,13 +35,14 @@
> >>  #include <grub/cpu/floppy.h>
> >>  #include <grub/cpu/tsc.h>
> >>  #include <grub/video.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  extern grub_uint8_t _start[];
> >>  extern grub_uint8_t _end[];
> >>  extern grub_uint8_t _edata[];
> >>
> >>  void  __attribute__ ((noreturn))
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    /* We can't use grub_fatal() in this function.  This would create an
> >> infinite
> >>       loop, since grub_fatal() calls grub_abort() which in turn calls
> >> grub_exit().  */
> >> diff --git a/grub-core/kern/i386/qemu/init.c
> >> b/grub-core/kern/i386/qemu/init.c
> >> index 271b6fb..67e155c 100644
> >> --- a/grub-core/kern/i386/qemu/init.c
> >> +++ b/grub-core/kern/i386/qemu/init.c
> >> @@ -36,13 +36,14 @@
> >>  #include <grub/cpu/tsc.h>
> >>  #include <grub/machine/kernel.h>
> >>  #include <grub/pci.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  extern grub_uint8_t _start[];
> >>  extern grub_uint8_t _end[];
> >>  extern grub_uint8_t _edata[];
> >>
> >>  void  __attribute__ ((noreturn))
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    /* We can't use grub_fatal() in this function.  This would create an
> >> infinite
> >>       loop, since grub_fatal() calls grub_abort() which in turn calls
> >> grub_exit().  */
> >> diff --git a/grub-core/kern/ieee1275/init.c
> >> b/grub-core/kern/ieee1275/init.c
> >> index d5bd74d..996663f 100644
> >> --- a/grub-core/kern/ieee1275/init.c
> >> +++ b/grub-core/kern/ieee1275/init.c
> >> @@ -35,6 +35,7 @@
> >>  #include <grub/offsets.h>
> >>  #include <grub/memory.h>
> >>  #include <grub/loader.h>
> >> +#include <grub/exitcode.h>
> >>  #ifdef __i386__
> >>  #include <grub/cpu/tsc.h>
> >>  #endif
> >> @@ -60,7 +61,7 @@ grub_addr_t grub_ieee1275_original_stack;
> >>  #endif
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    grub_ieee1275_exit ();
> >>  }
> >> diff --git a/grub-core/kern/mips/arc/init.c
> >> b/grub-core/kern/mips/arc/init.c
> >> index 3834a14..28189b4 100644
> >> --- a/grub-core/kern/mips/arc/init.c
> >> +++ b/grub-core/kern/mips/arc/init.c
> >> @@ -36,6 +36,7 @@
> >>  #include <grub/i18n.h>
> >>  #include <grub/disk.h>
> >>  #include <grub/partition.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  const char *type_names[] = {
> >>  #ifdef GRUB_CPU_WORDS_BIGENDIAN
> >> @@ -276,7 +277,7 @@ grub_halt (void)
> >>  }
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    GRUB_ARC_FIRMWARE_VECTOR->exit ();
> >>
> >> diff --git a/grub-core/kern/mips/loongson/init.c
> >> b/grub-core/kern/mips/loongson/init.c
> >> index 7b96531..5958653 100644
> >> --- a/grub-core/kern/mips/loongson/init.c
> >> +++ b/grub-core/kern/mips/loongson/init.c
> >> @@ -38,6 +38,7 @@
> >>  #include <grub/serial.h>
> >>  #include <grub/loader.h>
> >>  #include <grub/at_keyboard.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  grub_err_t
> >>  grub_machine_mmap_iterate (grub_memory_hook_t hook, void *hook_data)
> >> @@ -304,7 +305,7 @@ grub_halt (void)
> >>  }
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    grub_halt ();
> >>  }
> >> diff --git a/grub-core/kern/mips/qemu_mips/init.c
> >> b/grub-core/kern/mips/qemu_mips/init.c
> >> index be88b77..b807b78 100644
> >> --- a/grub-core/kern/mips/qemu_mips/init.c
> >> +++ b/grub-core/kern/mips/qemu_mips/init.c
> >> @@ -17,6 +17,7 @@
> >>  #include <grub/serial.h>
> >>  #include <grub/loader.h>
> >>  #include <grub/at_keyboard.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  static inline int
> >>  probe_mem (grub_addr_t addr)
> >> @@ -75,7 +76,7 @@ grub_machine_fini (int flags __attribute__ ((unused)))
> >>  }
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    grub_halt ();
> >>  }
> >> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> >> index 906d2c2..0db98cc 100644
> >> --- a/grub-core/kern/misc.c
> >> +++ b/grub-core/kern/misc.c
> >> @@ -24,6 +24,7 @@
> >>  #include <grub/term.h>
> >>  #include <grub/env.h>
> >>  #include <grub/i18n.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  union printf_arg
> >>  {
> >> @@ -1087,7 +1088,7 @@ grub_abort (void)
> >>        grub_getkey ();
> >>      }
> >>
> >> -  grub_exit ();
> >> +  grub_exit (GRUB_EXITCODE_NONE);
> >>  }
> >>
> >>  void
> >> diff --git a/grub-core/kern/uboot/init.c b/grub-core/kern/uboot/init.c
> >> index 5dcc106..1f27fa9 100644
> >> --- a/grub-core/kern/uboot/init.c
> >> +++ b/grub-core/kern/uboot/init.c
> >> @@ -32,6 +32,7 @@
> >>  #include <grub/uboot/api_public.h>
> >>  #include <grub/cpu/system.h>
> >>  #include <grub/cache.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  extern char __bss_start[];
> >>  extern char _end[];
> >> @@ -43,7 +44,7 @@ extern grub_uint32_t grub_uboot_machine_type;
> >>  extern grub_addr_t grub_uboot_boot_data;
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    grub_uboot_return (0);
> >>  }
> >> @@ -94,7 +95,7 @@ grub_machine_init (void)
> >>    if (!ver)
> >>      {
> >>        /* Don't even have a console to log errors to... */
> >> -      grub_exit ();
> >> +      grub_exit (GRUB_EXITCODE_NONE);
> >>      }
> >>    else if (ver > API_SIG_VERSION)
> >>      {
> >> diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c
> >> index 0559c03..0fc3723 100644
> >> --- a/grub-core/kern/xen/init.c
> >> +++ b/grub-core/kern/xen/init.c
> >> @@ -549,7 +549,7 @@ grub_machine_init (void)
> >>  }
> >>
> >>  void
> >> -grub_exit (void)
> >> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
> >>  {
> >>    struct sched_shutdown arg;
> >>
> >> diff --git a/include/grub/exitcode.h b/include/grub/exitcode.h
> >> new file mode 100644
> >> index 0000000..7f179f4
> >> --- /dev/null
> >> +++ b/include/grub/exitcode.h
> >> @@ -0,0 +1,30 @@
> >> +/* exitcode.h - declare exitcode types */
> >> +/*
> >> + *  GRUB  --  GRand Unified Bootloader
> >> + *  Copyright (C) 2015  Free Software Foundation, Inc.
> >> + *
> >> + *  GRUB is free software: you can redistribute it and/or modify
> >> + *  it under the terms of the GNU General Public License as published
> by
> >> + *  the Free Software Foundation, either version 3 of the License, or
> >> + *  (at your option) any later version.
> >> + *
> >> + *  GRUB is distributed in the hope that it will be useful,
> >> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> >> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> >> + *  GNU General Public License for more details.
> >> + *
> >> + *  You should have received a copy of the GNU General Public License
> >> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> >> + */
> >> +
> >> +#ifndef GRUB_EXITCODE_HEADER
> >> +#define GRUB_EXITCODE_HEADER   1
> >> +
> >> +typedef enum
> >> +  {
> >> +    GRUB_EXITCODE_NONE = 0,
> >> +    GRUB_EXITCODE_NEXT,
> >> +  }
> >> +grub_exitcode_t;
> >> +
> >> +#endif /* ! GRUB_EXITCODE_HEADER */
> >> diff --git a/include/grub/misc.h b/include/grub/misc.h
> >> index 2a9f87c..18dc77c 100644
> >> --- a/include/grub/misc.h
> >> +++ b/include/grub/misc.h
> >> @@ -26,6 +26,7 @@
> >>  #include <grub/err.h>
> >>  #include <grub/i18n.h>
> >>  #include <grub/compiler.h>
> >> +#include <grub/exitcode.h>
> >>
> >>  #define ALIGN_UP(addr, align) \
> >>         ((addr + (typeof (addr)) align - 1) & ~((typeof (addr)) align -
> >> 1))
> >> @@ -334,7 +335,7 @@ int EXPORT_FUNC(grub_vsnprintf) (char *str,
> >> grub_size_t n, const char *fmt,
> >>  char *EXPORT_FUNC(grub_xasprintf) (const char *fmt, ...)
> >>       __attribute__ ((format (GNU_PRINTF, 1, 2))) WARN_UNUSED_RESULT;
> >>  char *EXPORT_FUNC(grub_xvasprintf) (const char *fmt, va_list args)
> >> WARN_UNUSED_RESULT;
> >> -void EXPORT_FUNC(grub_exit) (void) __attribute__ ((noreturn));
> >> +void EXPORT_FUNC(grub_exit) (grub_exitcode_t exitcode) __attribute__
> >> ((noreturn));
> >>  grub_uint64_t EXPORT_FUNC(grub_divmod64) (grub_uint64_t n,
> >>                                           grub_uint64_t d,
> >>                                           grub_uint64_t *r);
> >> --
> >> 2.5.0
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> >
> > --
> > --
> > Ben Hildred
> > Automation Support Services
> > 303 815 6721
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--bcaec548a64d783ba3051d9ac3fd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_extra"><br><div class=3D"gmail_quo=
te">On Tue, Aug 18, 2015 at 12:56 PM, Dann Frazier <span dir=3D"ltr">&lt;<a=
 href=3D"mailto:dann.frazier@canonical.com" target=3D"_blank">dann.frazier@=
canonical.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span=
 class=3D"">On Tue, Aug 18, 2015 at 12:03 PM, Ben Hildred &lt;<a href=3D"ma=
ilto:42656e@gmail.com">42656e@gmail.com</a>&gt; wrote:<br>
&gt; I only briefly scanned this, but this is cool (at least the idea is<br=
>
&gt; something I want to see implemented everywhere it makes sense to do so=
).<br>
<br>
</span>Cool, thanks for the feedback :)<br>
<span class=3D""><br>
&gt; Just one humdinger of a question: does efi assume nonzero is an error?=
 Does<br>
&gt; platform X assume a=C2=A0 nonzero exit is an error? Do we want to assu=
me nonzero<br>
&gt; is an error? What do we do when these assumptions do not agree?<br>
<br>
</span>This is the reason for the GRUB_EXITCODE abstraction. I thought we<b=
r>
could abstract out the behaviors users would like to request (e.g.,<br>
try the next boot device, halt, report an error, etc), and then map<br>
those to the proper behavior for the underlying platform (if<br>
supported). Right now I&#39;ve implemented two behaviors:<br>
<br>
=C2=A0 - GRUB_EXITCODE_NONE, which retains existing behavior<br></blockquot=
e><div>Is this true or false in a boolean context?</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
=C2=A0 - GRUB_EXITCODE_NEXT (aka exit 1), meaning try the next<br>
firmware-defined boot device.<br></blockquote><div>Is this true or false in=
 a boolean context?=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Perhaps this should actually be string arguments to exit (&#39;exit next&#3=
9;)<br>
instead of forcing the user to lookup integer codes. And perhaps it&#39;d<b=
r>
be more honest to call them &quot;hints&quot; instead of &quot;codes&quot;.=
<br>
<span class=3D""><br></span></blockquote><div>Let&#39;s assume for a minute=
 that I have compiled grub as a multiboot image and have called it from ano=
ther bootloader, say iPXE.Now iPXE assumes that any false return is an erro=
r. What happens when grub returns with exit next, does iPXE get a true or f=
alse? What about exit fred where fred is not defined by any platform? What =
if I do an exit config which is only defined for coreboot?</div><div>=C2=A0=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex"><span class=3D"">
&gt; My off the cuff recommendation is for grub to make no assumptions abou=
t how<br>
&gt; exit&#39;s value will be used in a general case but to instead have a =
per<br>
&gt; platform predefined variable (may EXITTYPE) which would provide to the=
<br>
&gt; script the semantics of the exit value. I would propose that the first=
 three<br>
&gt; possible values be &#39;ignored&#39;, &#39;errorlevel&#39;, and &#39;z=
eroerror&#39;. This would<br>
&gt; handle all current models that I am aware of. specifically it gives kn=
own<br>
&gt; true and false values everywhere.<br>
<br>
</span>I think we&#39;re generally on the same page. I do think I prefer pa=
ssing<br>
down an abstract request to the low level grub_exit() function vs. a<br>
series of platform-specific variables because it gives the platform<br>
code the ability to execute additional code if necessary - e.g.<br>
setting fw environment variable.<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br></font></span></blockquo=
te><div>I prefer an integer value being passed to exit, with a hint to tell=
 us how to interpret the value specifically indicating if zero is true (lik=
e shell) or false (like perl). I would not be specifically opposed to strin=
g exits (aside from code size issues), but string to number mapping =C2=A0m=
ay introduce error conditions, and what do you do if exit fails?</div><div>=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex"><span class=3D"HOEnZb"><font color=
=3D"#888888">
=C2=A0-dann<br>
</font></span><div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; On Tue, Aug 18, 2015 at 11:30 AM, dann frazier &lt;<a href=3D"mailto:d=
ann.frazier@canonical.com">dann.frazier@canonical.com</a>&gt;<br>
&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Some platforms are capable of changing behavior based on the bootl=
oader<br>
&gt;&gt; exit code. In particular, UEFI boot managers use this code to dete=
rmine<br>
&gt;&gt; if they should try the next boot entry or not. I&#39;d like to use=
 this as<br>
&gt;&gt; a way to make my PXE server tell clients to attempt to boot from t=
heir<br>
&gt;&gt; next entry (presumably an on-disk OS), providing something akin to=
<br>
&gt;&gt; pxelinux&#39;s &quot;localboot&quot;.<br>
&gt;&gt;<br>
&gt;&gt; The implementation here is to add a new optional argument to the e=
xit<br>
&gt;&gt; command. The platform-specific grub_exit() implementations can the=
n<br>
&gt;&gt; translate it into a platform-appropriate exit code.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: dann frazier &lt;<a href=3D"mailto:dann.frazier@can=
onical.com">dann.frazier@canonical.com</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 grub-core/commands/minicmd.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 12 ++++++++----<br>
&gt;&gt;=C2=A0 grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0| 20 ++++++++++++++++++--<br>
&gt;&gt;=C2=A0 grub-core/kern/emu/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/i386/coreboot/init.c=C2=A0 |=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/i386/qemu/init.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/ieee1275/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/mips/arc/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/mips/loongson/init.c=C2=A0 |=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/mips/qemu_mips/init.c |=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 grub-core/kern/uboot/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 5 +++--<br>
&gt;&gt;=C2=A0 grub-core/kern/xen/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 2 +-<br>
&gt;&gt;=C2=A0 include/grub/exitcode.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 | 30 ++++++++++++++++++++++++++++++<br>
&gt;&gt;=C2=A0 include/grub/misc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 14 files changed, 78 insertions(+), 18 deletions(-)<br>
&gt;&gt;=C2=A0 create mode 100644 include/grub/exitcode.h<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/min=
icmd.c<br>
&gt;&gt; index a3a1182..d67cdf1 100644<br>
&gt;&gt; --- a/grub-core/commands/minicmd.c<br>
&gt;&gt; +++ b/grub-core/commands/minicmd.c<br>
&gt;&gt; @@ -28,6 +28,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/loader.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/command.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;&gt;<br>
&gt;&gt; @@ -178,10 +179,13 @@ grub_mini_cmd_lsmod (struct grub_command *cm=
d<br>
&gt;&gt; __attribute__ ((unused)),<br>
&gt;&gt;=C2=A0 /* exit */<br>
&gt;&gt;=C2=A0 static grub_err_t __attribute__ ((noreturn))<br>
&gt;&gt;=C2=A0 grub_mini_cmd_exit (struct grub_command *cmd __attribute__ (=
(unused)),<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0int argc __attribute__ ((unused)),<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0char *argv[] __attribute__ ((unused)))<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0int argc, char *argv[])<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt; -=C2=A0 grub_exit ();<br>
&gt;&gt; +=C2=A0 grub_exitcode_t exitcode;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 exitcode =3D argc ? grub_strtoul(argv[0], 0, 10) : GRUB_EX=
ITCODE_NONE;<br>
&gt;&gt; +=C2=A0 grub_exit (exitcode);<br>
&gt;&gt;=C2=A0 =C2=A0 /* Not reached.=C2=A0 */<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; @@ -207,7 +211,7 @@ GRUB_MOD_INIT(minicmd)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, N_(&quot;Show loaded modules.&quot;));<b=
r>
&gt;&gt;=C2=A0 =C2=A0 cmd_exit =3D<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_register_command (&quot;exit&quot;, grub_=
mini_cmd_exit,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 0, N_(&quot;Exit from GRUB.&quot;));<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[EXITCODE]&quot;), N_(&quot;Exit from =
GRUB.&quot;));<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 GRUB_MOD_FINI(minicmd)<br>
&gt;&gt; diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<b=
r>
&gt;&gt; index caf9bcc..33fb737 100644<br>
&gt;&gt; --- a/grub-core/kern/efi/efi.c<br>
&gt;&gt; +++ b/grub-core/kern/efi/efi.c<br>
&gt;&gt; @@ -28,6 +28,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/kernel.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/mm.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/loader.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 /* The handle of GRUB itself. Filled in by the startup code.=
=C2=A0 */<br>
&gt;&gt;=C2=A0 grub_efi_handle_t grub_efi_image_handle;<br>
&gt;&gt; @@ -155,11 +156,26 @@ grub_efi_get_loaded_image (grub_efi_handle_t=
<br>
&gt;&gt; image_handle)<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode)<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt; +=C2=A0 grub_efi_status_t efi_status;<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0 grub_machine_fini (GRUB_LOADER_FLAG_NORETURN);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 /* Map the GRUB exitcode to a suitable EFI status */<br>
&gt;&gt; +=C2=A0 switch (exitcode)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 case GRUB_EXITCODE_NEXT:<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 /* Anything other than EFI_SUCCESS will do (=
UEFI 2.5 section 3.1.1)<br>
&gt;&gt; */<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 efi_status =3D GRUB_EFI_LOAD_ERROR;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt;&gt; +=C2=A0 =C2=A0 default:<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 efi_status =3D GRUB_EFI_SUCCESS;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0 efi_call_4 (grub_efi_system_table-&gt;boot_services-&=
gt;exit,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_image_h=
andle, GRUB_EFI_SUCCESS, 0, 0);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_image_h=
andle, efi_status, 0, 0);<br>
&gt;&gt;=C2=A0 =C2=A0 for (;;) ;<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/kern/emu/misc.c b/grub-core/kern/emu/misc.c=
<br>
&gt;&gt; index bb606da..4f345d6 100644<br>
&gt;&gt; --- a/grub-core/kern/emu/misc.c<br>
&gt;&gt; +++ b/grub-core/kern/emu/misc.c<br>
&gt;&gt; @@ -35,6 +35,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/time.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/emu/misc.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 int verbosity;<br>
&gt;&gt;<br>
&gt;&gt; @@ -135,7 +136,7 @@ xasprintf (const char *fmt, ...)<br>
&gt;&gt;=C2=A0 #endif<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 exit (1);<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt; diff --git a/grub-core/kern/i386/coreboot/init.c<br>
&gt;&gt; b/grub-core/kern/i386/coreboot/init.c<br>
&gt;&gt; index 3314f02..07294a1 100644<br>
&gt;&gt; --- a/grub-core/kern/i386/coreboot/init.c<br>
&gt;&gt; +++ b/grub-core/kern/i386/coreboot/init.c<br>
&gt;&gt; @@ -35,13 +35,14 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/cpu/floppy.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/cpu/tsc.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/video.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 extern grub_uint8_t _start[];<br>
&gt;&gt;=C2=A0 extern grub_uint8_t _end[];<br>
&gt;&gt;=C2=A0 extern grub_uint8_t _edata[];<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void=C2=A0 __attribute__ ((noreturn))<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 /* We can&#39;t use grub_fatal() in this function.=C2=
=A0 This would create an<br>
&gt;&gt; infinite<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0loop, since grub_fatal() calls grub_abor=
t() which in turn calls<br>
&gt;&gt; grub_exit().=C2=A0 */<br>
&gt;&gt; diff --git a/grub-core/kern/i386/qemu/init.c<br>
&gt;&gt; b/grub-core/kern/i386/qemu/init.c<br>
&gt;&gt; index 271b6fb..67e155c 100644<br>
&gt;&gt; --- a/grub-core/kern/i386/qemu/init.c<br>
&gt;&gt; +++ b/grub-core/kern/i386/qemu/init.c<br>
&gt;&gt; @@ -36,13 +36,14 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/cpu/tsc.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/machine/kernel.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/pci.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 extern grub_uint8_t _start[];<br>
&gt;&gt;=C2=A0 extern grub_uint8_t _end[];<br>
&gt;&gt;=C2=A0 extern grub_uint8_t _edata[];<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void=C2=A0 __attribute__ ((noreturn))<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 /* We can&#39;t use grub_fatal() in this function.=C2=
=A0 This would create an<br>
&gt;&gt; infinite<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0loop, since grub_fatal() calls grub_abor=
t() which in turn calls<br>
&gt;&gt; grub_exit().=C2=A0 */<br>
&gt;&gt; diff --git a/grub-core/kern/ieee1275/init.c<br>
&gt;&gt; b/grub-core/kern/ieee1275/init.c<br>
&gt;&gt; index d5bd74d..996663f 100644<br>
&gt;&gt; --- a/grub-core/kern/ieee1275/init.c<br>
&gt;&gt; +++ b/grub-core/kern/ieee1275/init.c<br>
&gt;&gt; @@ -35,6 +35,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/offsets.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/memory.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/loader.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;=C2=A0 #ifdef __i386__<br>
&gt;&gt;=C2=A0 #include &lt;grub/cpu/tsc.h&gt;<br>
&gt;&gt;=C2=A0 #endif<br>
&gt;&gt; @@ -60,7 +61,7 @@ grub_addr_t grub_ieee1275_original_stack;<br>
&gt;&gt;=C2=A0 #endif<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 grub_ieee1275_exit ();<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt; diff --git a/grub-core/kern/mips/arc/init.c<br>
&gt;&gt; b/grub-core/kern/mips/arc/init.c<br>
&gt;&gt; index 3834a14..28189b4 100644<br>
&gt;&gt; --- a/grub-core/kern/mips/arc/init.c<br>
&gt;&gt; +++ b/grub-core/kern/mips/arc/init.c<br>
&gt;&gt; @@ -36,6 +36,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/disk.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/partition.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 const char *type_names[] =3D {<br>
&gt;&gt;=C2=A0 #ifdef GRUB_CPU_WORDS_BIGENDIAN<br>
&gt;&gt; @@ -276,7 +277,7 @@ grub_halt (void)<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 GRUB_ARC_FIRMWARE_VECTOR-&gt;exit ();<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/kern/mips/loongson/init.c<br>
&gt;&gt; b/grub-core/kern/mips/loongson/init.c<br>
&gt;&gt; index 7b96531..5958653 100644<br>
&gt;&gt; --- a/grub-core/kern/mips/loongson/init.c<br>
&gt;&gt; +++ b/grub-core/kern/mips/loongson/init.c<br>
&gt;&gt; @@ -38,6 +38,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/serial.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/loader.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/at_keyboard.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 grub_err_t<br>
&gt;&gt;=C2=A0 grub_machine_mmap_iterate (grub_memory_hook_t hook, void *ho=
ok_data)<br>
&gt;&gt; @@ -304,7 +305,7 @@ grub_halt (void)<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 grub_halt ();<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt; diff --git a/grub-core/kern/mips/qemu_mips/init.c<br>
&gt;&gt; b/grub-core/kern/mips/qemu_mips/init.c<br>
&gt;&gt; index be88b77..b807b78 100644<br>
&gt;&gt; --- a/grub-core/kern/mips/qemu_mips/init.c<br>
&gt;&gt; +++ b/grub-core/kern/mips/qemu_mips/init.c<br>
&gt;&gt; @@ -17,6 +17,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/serial.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/loader.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/at_keyboard.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 static inline int<br>
&gt;&gt;=C2=A0 probe_mem (grub_addr_t addr)<br>
&gt;&gt; @@ -75,7 +76,7 @@ grub_machine_fini (int flags __attribute__ ((unu=
sed)))<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 grub_halt ();<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt; diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
&gt;&gt; index 906d2c2..0db98cc 100644<br>
&gt;&gt; --- a/grub-core/kern/misc.c<br>
&gt;&gt; +++ b/grub-core/kern/misc.c<br>
&gt;&gt; @@ -24,6 +24,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/term.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/env.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 union printf_arg<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt; @@ -1087,7 +1088,7 @@ grub_abort (void)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_getkey ();<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 grub_exit ();<br>
&gt;&gt; +=C2=A0 grub_exit (GRUB_EXITCODE_NONE);<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; diff --git a/grub-core/kern/uboot/init.c b/grub-core/kern/uboot/in=
it.c<br>
&gt;&gt; index 5dcc106..1f27fa9 100644<br>
&gt;&gt; --- a/grub-core/kern/uboot/init.c<br>
&gt;&gt; +++ b/grub-core/kern/uboot/init.c<br>
&gt;&gt; @@ -32,6 +32,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/uboot/api_public.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/cpu/system.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/cache.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 extern char __bss_start[];<br>
&gt;&gt;=C2=A0 extern char _end[];<br>
&gt;&gt; @@ -43,7 +44,7 @@ extern grub_uint32_t grub_uboot_machine_type;<br=
>
&gt;&gt;=C2=A0 extern grub_addr_t grub_uboot_boot_data;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 grub_uboot_return (0);<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt; @@ -94,7 +95,7 @@ grub_machine_init (void)<br>
&gt;&gt;=C2=A0 =C2=A0 if (!ver)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Don&#39;t even have a console to log=
 errors to... */<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 grub_exit ();<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_exit (GRUB_EXITCODE_NONE);<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;=C2=A0 =C2=A0 else if (ver &gt; API_SIG_VERSION)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt; diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c=
<br>
&gt;&gt; index 0559c03..0fc3723 100644<br>
&gt;&gt; --- a/grub-core/kern/xen/init.c<br>
&gt;&gt; +++ b/grub-core/kern/xen/init.c<br>
&gt;&gt; @@ -549,7 +549,7 @@ grub_machine_init (void)<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt; -grub_exit (void)<br>
&gt;&gt; +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 struct sched_shutdown arg;<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/include/grub/exitcode.h b/include/grub/exitcode.h<br>
&gt;&gt; new file mode 100644<br>
&gt;&gt; index 0000000..7f179f4<br>
&gt;&gt; --- /dev/null<br>
&gt;&gt; +++ b/include/grub/exitcode.h<br>
&gt;&gt; @@ -0,0 +1,30 @@<br>
&gt;&gt; +/* exitcode.h - declare exitcode types */<br>
&gt;&gt; +/*<br>
&gt;&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt;&gt; + *=C2=A0 Copyright (C) 2015=C2=A0 Free Software Foundation, Inc.<=
br>
&gt;&gt; + *<br>
&gt;&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or mo=
dify<br>
&gt;&gt; + *=C2=A0 it under the terms of the GNU General Public License as =
published by<br>
&gt;&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Li=
cense, or<br>
&gt;&gt; + *=C2=A0 (at your option) any later version.<br>
&gt;&gt; + *<br>
&gt;&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<=
br>
&gt;&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warra=
nty of<br>
&gt;&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=
=A0 See the<br>
&gt;&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt;&gt; + *<br>
&gt;&gt; + *=C2=A0 You should have received a copy of the GNU General Publi=
c License<br>
&gt;&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http:/=
/www.gnu.org/licenses/" rel=3D"noreferrer" target=3D"_blank">http://www.gnu=
.org/licenses/</a>&gt;.<br>
&gt;&gt; + */<br>
&gt;&gt; +<br>
&gt;&gt; +#ifndef GRUB_EXITCODE_HEADER<br>
&gt;&gt; +#define GRUB_EXITCODE_HEADER=C2=A0 =C2=A01<br>
&gt;&gt; +<br>
&gt;&gt; +typedef enum<br>
&gt;&gt; +=C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 GRUB_EXITCODE_NONE =3D 0,<br>
&gt;&gt; +=C2=A0 =C2=A0 GRUB_EXITCODE_NEXT,<br>
&gt;&gt; +=C2=A0 }<br>
&gt;&gt; +grub_exitcode_t;<br>
&gt;&gt; +<br>
&gt;&gt; +#endif /* ! GRUB_EXITCODE_HEADER */<br>
&gt;&gt; diff --git a/include/grub/misc.h b/include/grub/misc.h<br>
&gt;&gt; index 2a9f87c..18dc77c 100644<br>
&gt;&gt; --- a/include/grub/misc.h<br>
&gt;&gt; +++ b/include/grub/misc.h<br>
&gt;&gt; @@ -26,6 +26,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/err.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/compiler.h&gt;<br>
&gt;&gt; +#include &lt;grub/exitcode.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 #define ALIGN_UP(addr, align) \<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0((addr + (typeof (addr)) align - =
1) &amp; ~((typeof (addr)) align -<br>
&gt;&gt; 1))<br>
&gt;&gt; @@ -334,7 +335,7 @@ int EXPORT_FUNC(grub_vsnprintf) (char *str,<br=
>
&gt;&gt; grub_size_t n, const char *fmt,<br>
&gt;&gt;=C2=A0 char *EXPORT_FUNC(grub_xasprintf) (const char *fmt, ...)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0__attribute__ ((format (GNU_PRINTF, 1, 2=
))) WARN_UNUSED_RESULT;<br>
&gt;&gt;=C2=A0 char *EXPORT_FUNC(grub_xvasprintf) (const char *fmt, va_list=
 args)<br>
&gt;&gt; WARN_UNUSED_RESULT;<br>
&gt;&gt; -void EXPORT_FUNC(grub_exit) (void) __attribute__ ((noreturn));<br=
>
&gt;&gt; +void EXPORT_FUNC(grub_exit) (grub_exitcode_t exitcode) __attribut=
e__<br>
&gt;&gt; ((noreturn));<br>
&gt;&gt;=C2=A0 grub_uint64_t EXPORT_FUNC(grub_divmod64) (grub_uint64_t n,<b=
r>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0grub_uint64_t d,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0grub_uint64_t *r);<br>
&gt;&gt; --<br>
&gt;&gt; 2.5.0<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; --<br>
&gt; --<br>
&gt; Ben Hildred<br>
&gt; Automation Support Services<br>
&gt; <a href=3D"tel:303%20815%206721" value=3D"+13038156721">303 815 6721</=
a><br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</div></div></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br>=
<div class=3D"gmail_signature"><div>--</div><div><div>Ben Hildred</div><div=
>Automation Support Services</div></div><div>303 815 6721</div></div>
</div></div>

--bcaec548a64d783ba3051d9ac3fd--

