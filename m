Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZRlEg-00050u-Dp
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2015 14:03:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43156)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZRlEb-0004zJ-54
	for grub-devel@gnu.org; Tue, 18 Aug 2015 14:03:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZRlET-0002XT-K6
	for grub-devel@gnu.org; Tue, 18 Aug 2015 14:03:41 -0400
Received: from mail-vk0-x235.google.com ([2607:f8b0:400c:c05::235]:34876)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZRlET-0002Wv-C1
	for grub-devel@gnu.org; Tue, 18 Aug 2015 14:03:33 -0400
Received: by vkfi73 with SMTP id i73so73214036vkf.2
	for <grub-devel@gnu.org>; Tue, 18 Aug 2015 11:03:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Od1xUH7FVcKqbkvSbqciu9npYW4Q4uOYjehERQBDRd0=;
	b=Q1/+MPIHU/aJHN2xi1XlXv4WfgGclcg0gzxt6UmsNGLK1b7+66uOkr18Q9oIGcu2wm
	2uzpsp//ACZz4Gl3/gjm+AY0NnWtGJvm5KipBhn1Ny5/MajQdDbgUD6t6eYgBcDYHoHM
	sAe55vWG/VXMwx4PNXwhA4C4Qcj+k6cKNVxb6qAAgbVxcbqcLcYV3ku0MbB+aZ66rlnB
	I3/BwXzg95AxExvdT+O8Zl9jY0qQ8tqrq2zGYD0JZReMSO1+C5wnu4n4c5ohGEtkGpOX
	IByKxOfvKR7wLRH0RNXE4GVkeuubEJRHxxDYgWEyP2rv4I4n2fqCmerPV16ocLATgMdn
	6IiA==
MIME-Version: 1.0
X-Received: by 10.52.135.4 with SMTP id po4mr10107992vdb.78.1439921012438;
	Tue, 18 Aug 2015 11:03:32 -0700 (PDT)
Received: by 10.31.204.7 with HTTP; Tue, 18 Aug 2015 11:03:32 -0700 (PDT)
In-Reply-To: <20150818173044.GA2020@fluid.dannf>
References: <20150818173044.GA2020@fluid.dannf>
Date: Tue, 18 Aug 2015 12:03:32 -0600
Message-ID: <CAKcyEGoSBs1=Ze7Oe0f5ciQFcSCadM4Ta6ABzyG_xOO8ieQ-LA@mail.gmail.com>
Subject: Re: [PATCH] [RFC] Add exitcode support
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec52d52dd737db4051d99bc9b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::235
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
X-List-Received-Date: Tue, 18 Aug 2015 18:03:44 -0000

--bcaec52d52dd737db4051d99bc9b
Content-Type: text/plain; charset=UTF-8

I only briefly scanned this, but this is cool (at least the idea is
something I want to see implemented everywhere it makes sense to do so).
Just one humdinger of a question: does efi assume nonzero is an error? Does
platform X assume a  nonzero exit is an error? Do we want to assume nonzero
is an error? What do we do when these assumptions do not agree?

My off the cuff recommendation is for grub to make no assumptions about how
exit's value will be used in a general case but to instead have a per
platform predefined variable (may EXITTYPE) which would provide to the
script the semantics of the exit value. I would propose that the first
three possible values be 'ignored', 'errorlevel', and 'zeroerror'. This
would handle all current models that I am aware of. specifically it gives
known true and false values everywhere.

On Tue, Aug 18, 2015 at 11:30 AM, dann frazier <dann.frazier@canonical.com>
wrote:

> Some platforms are capable of changing behavior based on the bootloader
> exit code. In particular, UEFI boot managers use this code to determine
> if they should try the next boot entry or not. I'd like to use this as
> a way to make my PXE server tell clients to attempt to boot from their
> next entry (presumably an on-disk OS), providing something akin to
> pxelinux's "localboot".
>
> The implementation here is to add a new optional argument to the exit
> command. The platform-specific grub_exit() implementations can then
> translate it into a platform-appropriate exit code.
>
> Signed-off-by: dann frazier <dann.frazier@canonical.com>
> ---
>  grub-core/commands/minicmd.c         | 12 ++++++++----
>  grub-core/kern/efi/efi.c             | 20 ++++++++++++++++++--
>  grub-core/kern/emu/misc.c            |  3 ++-
>  grub-core/kern/i386/coreboot/init.c  |  3 ++-
>  grub-core/kern/i386/qemu/init.c      |  3 ++-
>  grub-core/kern/ieee1275/init.c       |  3 ++-
>  grub-core/kern/mips/arc/init.c       |  3 ++-
>  grub-core/kern/mips/loongson/init.c  |  3 ++-
>  grub-core/kern/mips/qemu_mips/init.c |  3 ++-
>  grub-core/kern/misc.c                |  3 ++-
>  grub-core/kern/uboot/init.c          |  5 +++--
>  grub-core/kern/xen/init.c            |  2 +-
>  include/grub/exitcode.h              | 30 ++++++++++++++++++++++++++++++
>  include/grub/misc.h                  |  3 ++-
>  14 files changed, 78 insertions(+), 18 deletions(-)
>  create mode 100644 include/grub/exitcode.h
>
> diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/minicmd.c
> index a3a1182..d67cdf1 100644
> --- a/grub-core/commands/minicmd.c
> +++ b/grub-core/commands/minicmd.c
> @@ -28,6 +28,7 @@
>  #include <grub/loader.h>
>  #include <grub/command.h>
>  #include <grub/i18n.h>
> +#include <grub/exitcode.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -178,10 +179,13 @@ grub_mini_cmd_lsmod (struct grub_command *cmd
> __attribute__ ((unused)),
>  /* exit */
>  static grub_err_t __attribute__ ((noreturn))
>  grub_mini_cmd_exit (struct grub_command *cmd __attribute__ ((unused)),
> -                   int argc __attribute__ ((unused)),
> -                   char *argv[] __attribute__ ((unused)))
> +                   int argc, char *argv[])
> +
>  {
> -  grub_exit ();
> +  grub_exitcode_t exitcode;
> +
> +  exitcode = argc ? grub_strtoul(argv[0], 0, 10) : GRUB_EXITCODE_NONE;
> +  grub_exit (exitcode);
>    /* Not reached.  */
>  }
>
> @@ -207,7 +211,7 @@ GRUB_MOD_INIT(minicmd)
>                            0, N_("Show loaded modules."));
>    cmd_exit =
>      grub_register_command ("exit", grub_mini_cmd_exit,
> -                          0, N_("Exit from GRUB."));
> +                          N_("[EXITCODE]"), N_("Exit from GRUB."));
>  }
>
>  GRUB_MOD_FINI(minicmd)
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index caf9bcc..33fb737 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -28,6 +28,7 @@
>  #include <grub/kernel.h>
>  #include <grub/mm.h>
>  #include <grub/loader.h>
> +#include <grub/exitcode.h>
>
>  /* The handle of GRUB itself. Filled in by the startup code.  */
>  grub_efi_handle_t grub_efi_image_handle;
> @@ -155,11 +156,26 @@ grub_efi_get_loaded_image (grub_efi_handle_t
> image_handle)
>  }
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode)
>  {
> +  grub_efi_status_t efi_status;
> +
>    grub_machine_fini (GRUB_LOADER_FLAG_NORETURN);
> +
> +  /* Map the GRUB exitcode to a suitable EFI status */
> +  switch (exitcode)
> +    {
> +    case GRUB_EXITCODE_NEXT:
> +      /* Anything other than EFI_SUCCESS will do (UEFI 2.5 section 3.1.1)
> */
> +      efi_status = GRUB_EFI_LOAD_ERROR;
> +      break;
> +    default:
> +      efi_status = GRUB_EFI_SUCCESS;
> +      break;
> +    }
> +
>    efi_call_4 (grub_efi_system_table->boot_services->exit,
> -              grub_efi_image_handle, GRUB_EFI_SUCCESS, 0, 0);
> +              grub_efi_image_handle, efi_status, 0, 0);
>    for (;;) ;
>  }
>
> diff --git a/grub-core/kern/emu/misc.c b/grub-core/kern/emu/misc.c
> index bb606da..4f345d6 100644
> --- a/grub-core/kern/emu/misc.c
> +++ b/grub-core/kern/emu/misc.c
> @@ -35,6 +35,7 @@
>  #include <grub/i18n.h>
>  #include <grub/time.h>
>  #include <grub/emu/misc.h>
> +#include <grub/exitcode.h>
>
>  int verbosity;
>
> @@ -135,7 +136,7 @@ xasprintf (const char *fmt, ...)
>  #endif
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    exit (1);
>  }
> diff --git a/grub-core/kern/i386/coreboot/init.c
> b/grub-core/kern/i386/coreboot/init.c
> index 3314f02..07294a1 100644
> --- a/grub-core/kern/i386/coreboot/init.c
> +++ b/grub-core/kern/i386/coreboot/init.c
> @@ -35,13 +35,14 @@
>  #include <grub/cpu/floppy.h>
>  #include <grub/cpu/tsc.h>
>  #include <grub/video.h>
> +#include <grub/exitcode.h>
>
>  extern grub_uint8_t _start[];
>  extern grub_uint8_t _end[];
>  extern grub_uint8_t _edata[];
>
>  void  __attribute__ ((noreturn))
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    /* We can't use grub_fatal() in this function.  This would create an
> infinite
>       loop, since grub_fatal() calls grub_abort() which in turn calls
> grub_exit().  */
> diff --git a/grub-core/kern/i386/qemu/init.c
> b/grub-core/kern/i386/qemu/init.c
> index 271b6fb..67e155c 100644
> --- a/grub-core/kern/i386/qemu/init.c
> +++ b/grub-core/kern/i386/qemu/init.c
> @@ -36,13 +36,14 @@
>  #include <grub/cpu/tsc.h>
>  #include <grub/machine/kernel.h>
>  #include <grub/pci.h>
> +#include <grub/exitcode.h>
>
>  extern grub_uint8_t _start[];
>  extern grub_uint8_t _end[];
>  extern grub_uint8_t _edata[];
>
>  void  __attribute__ ((noreturn))
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    /* We can't use grub_fatal() in this function.  This would create an
> infinite
>       loop, since grub_fatal() calls grub_abort() which in turn calls
> grub_exit().  */
> diff --git a/grub-core/kern/ieee1275/init.c
> b/grub-core/kern/ieee1275/init.c
> index d5bd74d..996663f 100644
> --- a/grub-core/kern/ieee1275/init.c
> +++ b/grub-core/kern/ieee1275/init.c
> @@ -35,6 +35,7 @@
>  #include <grub/offsets.h>
>  #include <grub/memory.h>
>  #include <grub/loader.h>
> +#include <grub/exitcode.h>
>  #ifdef __i386__
>  #include <grub/cpu/tsc.h>
>  #endif
> @@ -60,7 +61,7 @@ grub_addr_t grub_ieee1275_original_stack;
>  #endif
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    grub_ieee1275_exit ();
>  }
> diff --git a/grub-core/kern/mips/arc/init.c
> b/grub-core/kern/mips/arc/init.c
> index 3834a14..28189b4 100644
> --- a/grub-core/kern/mips/arc/init.c
> +++ b/grub-core/kern/mips/arc/init.c
> @@ -36,6 +36,7 @@
>  #include <grub/i18n.h>
>  #include <grub/disk.h>
>  #include <grub/partition.h>
> +#include <grub/exitcode.h>
>
>  const char *type_names[] = {
>  #ifdef GRUB_CPU_WORDS_BIGENDIAN
> @@ -276,7 +277,7 @@ grub_halt (void)
>  }
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    GRUB_ARC_FIRMWARE_VECTOR->exit ();
>
> diff --git a/grub-core/kern/mips/loongson/init.c
> b/grub-core/kern/mips/loongson/init.c
> index 7b96531..5958653 100644
> --- a/grub-core/kern/mips/loongson/init.c
> +++ b/grub-core/kern/mips/loongson/init.c
> @@ -38,6 +38,7 @@
>  #include <grub/serial.h>
>  #include <grub/loader.h>
>  #include <grub/at_keyboard.h>
> +#include <grub/exitcode.h>
>
>  grub_err_t
>  grub_machine_mmap_iterate (grub_memory_hook_t hook, void *hook_data)
> @@ -304,7 +305,7 @@ grub_halt (void)
>  }
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    grub_halt ();
>  }
> diff --git a/grub-core/kern/mips/qemu_mips/init.c
> b/grub-core/kern/mips/qemu_mips/init.c
> index be88b77..b807b78 100644
> --- a/grub-core/kern/mips/qemu_mips/init.c
> +++ b/grub-core/kern/mips/qemu_mips/init.c
> @@ -17,6 +17,7 @@
>  #include <grub/serial.h>
>  #include <grub/loader.h>
>  #include <grub/at_keyboard.h>
> +#include <grub/exitcode.h>
>
>  static inline int
>  probe_mem (grub_addr_t addr)
> @@ -75,7 +76,7 @@ grub_machine_fini (int flags __attribute__ ((unused)))
>  }
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    grub_halt ();
>  }
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 906d2c2..0db98cc 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -24,6 +24,7 @@
>  #include <grub/term.h>
>  #include <grub/env.h>
>  #include <grub/i18n.h>
> +#include <grub/exitcode.h>
>
>  union printf_arg
>  {
> @@ -1087,7 +1088,7 @@ grub_abort (void)
>        grub_getkey ();
>      }
>
> -  grub_exit ();
> +  grub_exit (GRUB_EXITCODE_NONE);
>  }
>
>  void
> diff --git a/grub-core/kern/uboot/init.c b/grub-core/kern/uboot/init.c
> index 5dcc106..1f27fa9 100644
> --- a/grub-core/kern/uboot/init.c
> +++ b/grub-core/kern/uboot/init.c
> @@ -32,6 +32,7 @@
>  #include <grub/uboot/api_public.h>
>  #include <grub/cpu/system.h>
>  #include <grub/cache.h>
> +#include <grub/exitcode.h>
>
>  extern char __bss_start[];
>  extern char _end[];
> @@ -43,7 +44,7 @@ extern grub_uint32_t grub_uboot_machine_type;
>  extern grub_addr_t grub_uboot_boot_data;
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    grub_uboot_return (0);
>  }
> @@ -94,7 +95,7 @@ grub_machine_init (void)
>    if (!ver)
>      {
>        /* Don't even have a console to log errors to... */
> -      grub_exit ();
> +      grub_exit (GRUB_EXITCODE_NONE);
>      }
>    else if (ver > API_SIG_VERSION)
>      {
> diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c
> index 0559c03..0fc3723 100644
> --- a/grub-core/kern/xen/init.c
> +++ b/grub-core/kern/xen/init.c
> @@ -549,7 +549,7 @@ grub_machine_init (void)
>  }
>
>  void
> -grub_exit (void)
> +grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))
>  {
>    struct sched_shutdown arg;
>
> diff --git a/include/grub/exitcode.h b/include/grub/exitcode.h
> new file mode 100644
> index 0000000..7f179f4
> --- /dev/null
> +++ b/include/grub/exitcode.h
> @@ -0,0 +1,30 @@
> +/* exitcode.h - declare exitcode types */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2015  Free Software Foundation, Inc.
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
> +#ifndef GRUB_EXITCODE_HEADER
> +#define GRUB_EXITCODE_HEADER   1
> +
> +typedef enum
> +  {
> +    GRUB_EXITCODE_NONE = 0,
> +    GRUB_EXITCODE_NEXT,
> +  }
> +grub_exitcode_t;
> +
> +#endif /* ! GRUB_EXITCODE_HEADER */
> diff --git a/include/grub/misc.h b/include/grub/misc.h
> index 2a9f87c..18dc77c 100644
> --- a/include/grub/misc.h
> +++ b/include/grub/misc.h
> @@ -26,6 +26,7 @@
>  #include <grub/err.h>
>  #include <grub/i18n.h>
>  #include <grub/compiler.h>
> +#include <grub/exitcode.h>
>
>  #define ALIGN_UP(addr, align) \
>         ((addr + (typeof (addr)) align - 1) & ~((typeof (addr)) align - 1))
> @@ -334,7 +335,7 @@ int EXPORT_FUNC(grub_vsnprintf) (char *str,
> grub_size_t n, const char *fmt,
>  char *EXPORT_FUNC(grub_xasprintf) (const char *fmt, ...)
>       __attribute__ ((format (GNU_PRINTF, 1, 2))) WARN_UNUSED_RESULT;
>  char *EXPORT_FUNC(grub_xvasprintf) (const char *fmt, va_list args)
> WARN_UNUSED_RESULT;
> -void EXPORT_FUNC(grub_exit) (void) __attribute__ ((noreturn));
> +void EXPORT_FUNC(grub_exit) (grub_exitcode_t exitcode) __attribute__
> ((noreturn));
>  grub_uint64_t EXPORT_FUNC(grub_divmod64) (grub_uint64_t n,
>                                           grub_uint64_t d,
>                                           grub_uint64_t *r);
> --
> 2.5.0
>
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

--bcaec52d52dd737db4051d99bc9b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I only briefly scanned this, but this is cool (at least th=
e idea is something I want to see implemented everywhere it makes sense to =
do so). Just one humdinger of a question: does efi assume nonzero is an err=
or? Does platform X assume a =C2=A0nonzero exit is an error?=C2=A0Do we wan=
t to assume nonzero is an error? What do we do when these assumptions do no=
t agree?<div><br></div><div>My off the cuff recommendation is for grub to m=
ake no assumptions about how exit&#39;s value will be used in a general cas=
e but to instead have a per platform predefined variable (may EXITTYPE) whi=
ch would provide to the script the semantics of the exit value. I would pro=
pose that the first three possible values be &#39;ignored&#39;, &#39;errorl=
evel&#39;, and &#39;zeroerror&#39;. This would handle all current models th=
at I am aware of. specifically it gives known true and false values everywh=
ere.</div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">O=
n Tue, Aug 18, 2015 at 11:30 AM, dann frazier <span dir=3D"ltr">&lt;<a href=
=3D"mailto:dann.frazier@canonical.com" target=3D"_blank">dann.frazier@canon=
ical.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Some pla=
tforms are capable of changing behavior based on the bootloader<br>
exit code. In particular, UEFI boot managers use this code to determine<br>
if they should try the next boot entry or not. I&#39;d like to use this as<=
br>
a way to make my PXE server tell clients to attempt to boot from their<br>
next entry (presumably an on-disk OS), providing something akin to<br>
pxelinux&#39;s &quot;localboot&quot;.<br>
<br>
The implementation here is to add a new optional argument to the exit<br>
command. The platform-specific grub_exit() implementations can then<br>
translate it into a platform-appropriate exit code.<br>
<br>
Signed-off-by: dann frazier &lt;<a href=3D"mailto:dann.frazier@canonical.co=
m">dann.frazier@canonical.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/minicmd.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 12 ++=
++++++----<br>
=C2=A0grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 20 ++++++++++++++++++--<br>
=C2=A0grub-core/kern/emu/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 3 ++-<br>
=C2=A0grub-core/kern/i386/coreboot/init.c=C2=A0 |=C2=A0 3 ++-<br>
=C2=A0grub-core/kern/i386/qemu/init.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 ++-<br>
=C2=A0grub-core/kern/ieee1275/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 3 ++=
-<br>
=C2=A0grub-core/kern/mips/arc/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 3 ++=
-<br>
=C2=A0grub-core/kern/mips/loongson/init.c=C2=A0 |=C2=A0 3 ++-<br>
=C2=A0grub-core/kern/mips/qemu_mips/init.c |=C2=A0 3 ++-<br>
=C2=A0grub-core/kern/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 |=C2=A0 3 ++-<br>
=C2=A0grub-core/kern/uboot/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0=
 5 +++--<br>
=C2=A0grub-core/kern/xen/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 2 +-<br>
=C2=A0include/grub/exitcode.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 30 ++++++++++++++++++++++++++++++<br>
=C2=A0include/grub/misc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 3 ++-<br>
=C2=A014 files changed, 78 insertions(+), 18 deletions(-)<br>
=C2=A0create mode 100644 include/grub/exitcode.h<br>
<br>
diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/minicmd.c<br=
>
index a3a1182..d67cdf1 100644<br>
--- a/grub-core/commands/minicmd.c<br>
+++ b/grub-core/commands/minicmd.c<br>
@@ -28,6 +28,7 @@<br>
=C2=A0#include &lt;grub/loader.h&gt;<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -178,10 +179,13 @@ grub_mini_cmd_lsmod (struct grub_command *cmd __attri=
bute__ ((unused)),<br>
=C2=A0/* exit */<br>
=C2=A0static grub_err_t __attribute__ ((noreturn))<br>
=C2=A0grub_mini_cmd_exit (struct grub_command *cmd __attribute__ ((unused))=
,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int a=
rgc __attribute__ ((unused)),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char =
*argv[] __attribute__ ((unused)))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int a=
rgc, char *argv[])<br>
+<br>
=C2=A0{<br>
-=C2=A0 grub_exit ();<br>
+=C2=A0 grub_exitcode_t exitcode;<br>
+<br>
+=C2=A0 exitcode =3D argc ? grub_strtoul(argv[0], 0, 10) : GRUB_EXITCODE_NO=
NE;<br>
+=C2=A0 grub_exit (exitcode);<br>
=C2=A0 =C2=A0/* Not reached.=C2=A0 */<br>
=C2=A0}<br>
<br>
@@ -207,7 +211,7 @@ GRUB_MOD_INIT(minicmd)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A00, N_(&quot;Show loaded modules.&quot;));<br>
=C2=A0 =C2=A0cmd_exit =3D<br>
=C2=A0 =C2=A0 =C2=A0grub_register_command (&quot;exit&quot;, grub_mini_cmd_=
exit,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 0, N_(&quot;Exit from GRUB.&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 N_(&quot;[EXITCODE]&quot;), N_(&quot;Exit from GRUB.&quot=
;));<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(minicmd)<br>
diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<br>
index caf9bcc..33fb737 100644<br>
--- a/grub-core/kern/efi/efi.c<br>
+++ b/grub-core/kern/efi/efi.c<br>
@@ -28,6 +28,7 @@<br>
=C2=A0#include &lt;grub/kernel.h&gt;<br>
=C2=A0#include &lt;grub/mm.h&gt;<br>
=C2=A0#include &lt;grub/loader.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0/* The handle of GRUB itself. Filled in by the startup code.=C2=A0 */=
<br>
=C2=A0grub_efi_handle_t grub_efi_image_handle;<br>
@@ -155,11 +156,26 @@ grub_efi_get_loaded_image (grub_efi_handle_t image_ha=
ndle)<br>
=C2=A0}<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode)<br>
=C2=A0{<br>
+=C2=A0 grub_efi_status_t efi_status;<br>
+<br>
=C2=A0 =C2=A0grub_machine_fini (GRUB_LOADER_FLAG_NORETURN);<br>
+<br>
+=C2=A0 /* Map the GRUB exitcode to a suitable EFI status */<br>
+=C2=A0 switch (exitcode)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 case GRUB_EXITCODE_NEXT:<br>
+=C2=A0 =C2=A0 =C2=A0 /* Anything other than EFI_SUCCESS will do (UEFI 2.5 =
section 3.1.1) */<br>
+=C2=A0 =C2=A0 =C2=A0 efi_status =3D GRUB_EFI_LOAD_ERROR;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 default:<br>
+=C2=A0 =C2=A0 =C2=A0 efi_status =3D GRUB_EFI_SUCCESS;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0efi_call_4 (grub_efi_system_table-&gt;boot_services-&gt;exit,<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_image_handle, GR=
UB_EFI_SUCCESS, 0, 0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_image_handle, ef=
i_status, 0, 0);<br>
=C2=A0 =C2=A0for (;;) ;<br>
=C2=A0}<br>
<br>
diff --git a/grub-core/kern/emu/misc.c b/grub-core/kern/emu/misc.c<br>
index bb606da..4f345d6 100644<br>
--- a/grub-core/kern/emu/misc.c<br>
+++ b/grub-core/kern/emu/misc.c<br>
@@ -35,6 +35,7 @@<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/time.h&gt;<br>
=C2=A0#include &lt;grub/emu/misc.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0int verbosity;<br>
<br>
@@ -135,7 +136,7 @@ xasprintf (const char *fmt, ...)<br>
=C2=A0#endif<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0exit (1);<br>
=C2=A0}<br>
diff --git a/grub-core/kern/i386/coreboot/init.c b/grub-core/kern/i386/core=
boot/init.c<br>
index 3314f02..07294a1 100644<br>
--- a/grub-core/kern/i386/coreboot/init.c<br>
+++ b/grub-core/kern/i386/coreboot/init.c<br>
@@ -35,13 +35,14 @@<br>
=C2=A0#include &lt;grub/cpu/floppy.h&gt;<br>
=C2=A0#include &lt;grub/cpu/tsc.h&gt;<br>
=C2=A0#include &lt;grub/video.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0extern grub_uint8_t _start[];<br>
=C2=A0extern grub_uint8_t _end[];<br>
=C2=A0extern grub_uint8_t _edata[];<br>
<br>
=C2=A0void=C2=A0 __attribute__ ((noreturn))<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0/* We can&#39;t use grub_fatal() in this function.=C2=A0 This =
would create an infinite<br>
=C2=A0 =C2=A0 =C2=A0 loop, since grub_fatal() calls grub_abort() which in t=
urn calls grub_exit().=C2=A0 */<br>
diff --git a/grub-core/kern/i386/qemu/init.c b/grub-core/kern/i386/qemu/ini=
t.c<br>
index 271b6fb..67e155c 100644<br>
--- a/grub-core/kern/i386/qemu/init.c<br>
+++ b/grub-core/kern/i386/qemu/init.c<br>
@@ -36,13 +36,14 @@<br>
=C2=A0#include &lt;grub/cpu/tsc.h&gt;<br>
=C2=A0#include &lt;grub/machine/kernel.h&gt;<br>
=C2=A0#include &lt;grub/pci.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0extern grub_uint8_t _start[];<br>
=C2=A0extern grub_uint8_t _end[];<br>
=C2=A0extern grub_uint8_t _edata[];<br>
<br>
=C2=A0void=C2=A0 __attribute__ ((noreturn))<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0/* We can&#39;t use grub_fatal() in this function.=C2=A0 This =
would create an infinite<br>
=C2=A0 =C2=A0 =C2=A0 loop, since grub_fatal() calls grub_abort() which in t=
urn calls grub_exit().=C2=A0 */<br>
diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.=
c<br>
index d5bd74d..996663f 100644<br>
--- a/grub-core/kern/ieee1275/init.c<br>
+++ b/grub-core/kern/ieee1275/init.c<br>
@@ -35,6 +35,7 @@<br>
=C2=A0#include &lt;grub/offsets.h&gt;<br>
=C2=A0#include &lt;grub/memory.h&gt;<br>
=C2=A0#include &lt;grub/loader.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
=C2=A0#ifdef __i386__<br>
=C2=A0#include &lt;grub/cpu/tsc.h&gt;<br>
=C2=A0#endif<br>
@@ -60,7 +61,7 @@ grub_addr_t grub_ieee1275_original_stack;<br>
=C2=A0#endif<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_ieee1275_exit ();<br>
=C2=A0}<br>
diff --git a/grub-core/kern/mips/arc/init.c b/grub-core/kern/mips/arc/init.=
c<br>
index 3834a14..28189b4 100644<br>
--- a/grub-core/kern/mips/arc/init.c<br>
+++ b/grub-core/kern/mips/arc/init.c<br>
@@ -36,6 +36,7 @@<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/disk.h&gt;<br>
=C2=A0#include &lt;grub/partition.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0const char *type_names[] =3D {<br>
=C2=A0#ifdef GRUB_CPU_WORDS_BIGENDIAN<br>
@@ -276,7 +277,7 @@ grub_halt (void)<br>
=C2=A0}<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0GRUB_ARC_FIRMWARE_VECTOR-&gt;exit ();<br>
<br>
diff --git a/grub-core/kern/mips/loongson/init.c b/grub-core/kern/mips/loon=
gson/init.c<br>
index 7b96531..5958653 100644<br>
--- a/grub-core/kern/mips/loongson/init.c<br>
+++ b/grub-core/kern/mips/loongson/init.c<br>
@@ -38,6 +38,7 @@<br>
=C2=A0#include &lt;grub/serial.h&gt;<br>
=C2=A0#include &lt;grub/loader.h&gt;<br>
=C2=A0#include &lt;grub/at_keyboard.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0grub_err_t<br>
=C2=A0grub_machine_mmap_iterate (grub_memory_hook_t hook, void *hook_data)<=
br>
@@ -304,7 +305,7 @@ grub_halt (void)<br>
=C2=A0}<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_halt ();<br>
=C2=A0}<br>
diff --git a/grub-core/kern/mips/qemu_mips/init.c b/grub-core/kern/mips/qem=
u_mips/init.c<br>
index be88b77..b807b78 100644<br>
--- a/grub-core/kern/mips/qemu_mips/init.c<br>
+++ b/grub-core/kern/mips/qemu_mips/init.c<br>
@@ -17,6 +17,7 @@<br>
=C2=A0#include &lt;grub/serial.h&gt;<br>
=C2=A0#include &lt;grub/loader.h&gt;<br>
=C2=A0#include &lt;grub/at_keyboard.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0static inline int<br>
=C2=A0probe_mem (grub_addr_t addr)<br>
@@ -75,7 +76,7 @@ grub_machine_fini (int flags __attribute__ ((unused)))<br=
>
=C2=A0}<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_halt ();<br>
=C2=A0}<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index 906d2c2..0db98cc 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -24,6 +24,7 @@<br>
=C2=A0#include &lt;grub/term.h&gt;<br>
=C2=A0#include &lt;grub/env.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0union printf_arg<br>
=C2=A0{<br>
@@ -1087,7 +1088,7 @@ grub_abort (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_getkey ();<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 grub_exit ();<br>
+=C2=A0 grub_exit (GRUB_EXITCODE_NONE);<br>
=C2=A0}<br>
<br>
=C2=A0void<br>
diff --git a/grub-core/kern/uboot/init.c b/grub-core/kern/uboot/init.c<br>
index 5dcc106..1f27fa9 100644<br>
--- a/grub-core/kern/uboot/init.c<br>
+++ b/grub-core/kern/uboot/init.c<br>
@@ -32,6 +32,7 @@<br>
=C2=A0#include &lt;grub/uboot/api_public.h&gt;<br>
=C2=A0#include &lt;grub/cpu/system.h&gt;<br>
=C2=A0#include &lt;grub/cache.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0extern char __bss_start[];<br>
=C2=A0extern char _end[];<br>
@@ -43,7 +44,7 @@ extern grub_uint32_t grub_uboot_machine_type;<br>
=C2=A0extern grub_addr_t grub_uboot_boot_data;<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uboot_return (0);<br>
=C2=A0}<br>
@@ -94,7 +95,7 @@ grub_machine_init (void)<br>
=C2=A0 =C2=A0if (!ver)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Don&#39;t even have a console to log errors t=
o... */<br>
-=C2=A0 =C2=A0 =C2=A0 grub_exit ();<br>
+=C2=A0 =C2=A0 =C2=A0 grub_exit (GRUB_EXITCODE_NONE);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0else if (ver &gt; API_SIG_VERSION)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c<br>
index 0559c03..0fc3723 100644<br>
--- a/grub-core/kern/xen/init.c<br>
+++ b/grub-core/kern/xen/init.c<br>
@@ -549,7 +549,7 @@ grub_machine_init (void)<br>
=C2=A0}<br>
<br>
=C2=A0void<br>
-grub_exit (void)<br>
+grub_exit (grub_exitcode_t exitcode __attribute__ ((unused)))<br>
=C2=A0{<br>
=C2=A0 =C2=A0struct sched_shutdown arg;<br>
<br>
diff --git a/include/grub/exitcode.h b/include/grub/exitcode.h<br>
new file mode 100644<br>
index 0000000..7f179f4<br>
--- /dev/null<br>
+++ b/include/grub/exitcode.h<br>
@@ -0,0 +1,30 @@<br>
+/* exitcode.h - declare exitcode types */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2015=C2=A0 Free Software Foundation, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer" target=3D"_blank">http://www.gnu.org/lice=
nses/</a>&gt;.<br>
+ */<br>
+<br>
+#ifndef GRUB_EXITCODE_HEADER<br>
+#define GRUB_EXITCODE_HEADER=C2=A0 =C2=A01<br>
+<br>
+typedef enum<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 GRUB_EXITCODE_NONE =3D 0,<br>
+=C2=A0 =C2=A0 GRUB_EXITCODE_NEXT,<br>
+=C2=A0 }<br>
+grub_exitcode_t;<br>
+<br>
+#endif /* ! GRUB_EXITCODE_HEADER */<br>
diff --git a/include/grub/misc.h b/include/grub/misc.h<br>
index 2a9f87c..18dc77c 100644<br>
--- a/include/grub/misc.h<br>
+++ b/include/grub/misc.h<br>
@@ -26,6 +26,7 @@<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/compiler.h&gt;<br>
+#include &lt;grub/exitcode.h&gt;<br>
<br>
=C2=A0#define ALIGN_UP(addr, align) \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ((addr + (typeof (addr)) align - 1) &amp; ~((ty=
peof (addr)) align - 1))<br>
@@ -334,7 +335,7 @@ int EXPORT_FUNC(grub_vsnprintf) (char *str, grub_size_t=
 n, const char *fmt,<br>
=C2=A0char *EXPORT_FUNC(grub_xasprintf) (const char *fmt, ...)<br>
=C2=A0 =C2=A0 =C2=A0 __attribute__ ((format (GNU_PRINTF, 1, 2))) WARN_UNUSE=
D_RESULT;<br>
=C2=A0char *EXPORT_FUNC(grub_xvasprintf) (const char *fmt, va_list args) WA=
RN_UNUSED_RESULT;<br>
-void EXPORT_FUNC(grub_exit) (void) __attribute__ ((noreturn));<br>
+void EXPORT_FUNC(grub_exit) (grub_exitcode_t exitcode) __attribute__ ((nor=
eturn));<br>
=C2=A0grub_uint64_t EXPORT_FUNC(grub_divmod64) (grub_uint64_t n,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_uint64_t d,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_uint64_t *r);<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
2.5.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</font></span></blockquote></div><br><br clear=3D"all"><div><br></div>-- <b=
r><div class=3D"gmail_signature"><div>--</div><div><div>Ben Hildred</div><d=
iv>Automation Support Services</div></div><div>303 815 6721</div></div>
</div>

--bcaec52d52dd737db4051d99bc9b--

