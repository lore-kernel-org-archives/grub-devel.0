Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zvgts-0000QM-9l
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 02:30:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45110)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zvgtp-0000QG-Tq
	for grub-devel@gnu.org; Mon, 09 Nov 2015 02:29:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zvgto-0003Rr-Ft
	for grub-devel@gnu.org; Mon, 09 Nov 2015 02:29:57 -0500
Received: from mail-oi0-x22e.google.com ([2607:f8b0:4003:c06::22e]:35597)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zvgto-0003RV-AC
	for grub-devel@gnu.org; Mon, 09 Nov 2015 02:29:56 -0500
Received: by oige206 with SMTP id e206so41476156oig.2
	for <grub-devel@gnu.org>; Sun, 08 Nov 2015 23:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=2Lims2Kot+z4hPI9/qw+EQ0rjpH30yc/wuLFLOx2HoM=;
	b=yVwO2E7veAhrJ+nxpb1fQeUV3B5rHku9kPpwxOVZxJa4aLJeZ3BEFRhJv7PYO0cR7N
	Yvx747ywCUF6qxvBHsIlAI+2ROv5UhFvO8wyJLrIKaXlE5ZyJ6iphR/Nnj7y0LhJeoT+
	8fgP/pnO6EslsBe8NL0IGtLPisWOKjkwkRJpLtdUoI4JpatgkKrm7ai9AmTdJJAipfUF
	oSVkpKDhajj/FW9Zy+YxYnjB2BkYqK8H8Dl/lkxw5ofkBSmo5Pg+ZMRuQetYxPlreMDo
	KAnQwQegrXVznzGY2uAQolyjZeo6SrWm7e1IY6HstoHUYNXap/tDdhwXkpWLEPB669qg
	+qiQ==
MIME-Version: 1.0
X-Received: by 10.202.83.74 with SMTP id h71mr4246479oib.32.1447054195554;
	Sun, 08 Nov 2015 23:29:55 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Sun, 8 Nov 2015 23:29:55 -0800 (PST)
In-Reply-To: <20151109070746.GA21701@linux-dsax.tai.apac.novell.com>
References: <20151109070746.GA21701@linux-dsax.tai.apac.novell.com>
Date: Mon, 9 Nov 2015 10:29:55 +0300
Message-ID: <CAA91j0WiWDUw5zWpaJCbL_UNh4F9pYNQ+gGT_fFydE+Cro=Fpw@mail.gmail.com>
Subject: Re: [PATCH] Use UEFI Time Service to calibrate TSC
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22e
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
X-List-Received-Date: Mon, 09 Nov 2015 07:29:59 -0000

On Mon, Nov 9, 2015 at 10:07 AM, Michael Chang <mchang@suse.com> wrote:
> This patch tries to detect PIT timer is broken and use UEFI Time Service
> to calibrate TSC.

Second try :)

https://lists.gnu.org/archive/html/grub-devel/2014-11/msg00079.html

Although I think that this one is acceptable - it is used as fallback
only. Will it also catch the case when PIT is not present at all?

> ---
>  grub-core/kern/i386/tsc.c |   33 +++++++++++++++++++++++++++++----
>  1 files changed, 29 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/i386/tsc.c b/grub-core/kern/i386/tsc.c
> index bc441d0..bd24cea 100644
> --- a/grub-core/kern/i386/tsc.c
> +++ b/grub-core/kern/i386/tsc.c
> @@ -29,6 +29,10 @@
>  #include <grub/xen.h>
>  #else
>  #include <grub/i386/pit.h>
> +#ifdef GRUB_MACHINE_EFI
> +#include <grub/efi/efi.h>
> +#include <grub/efi/api.h>
> +#endif
>  #endif
>  #include <grub/cpu/io.h>
>
> @@ -72,7 +76,7 @@ grub_cpu_is_tsc_supported (void)
>  }
>
>  static void
> -grub_pit_wait (grub_uint16_t tics)
> +grub_pit_wait (grub_uint16_t tics, int *is_started)
>  {
>    /* Disable timer2 gate and speaker.  */
>    grub_outb (grub_inb (GRUB_PIT_SPEAKER_PORT)
> @@ -90,8 +94,17 @@ grub_pit_wait (grub_uint16_t tics)
>              | GRUB_PIT_SPK_TMR2,
>               GRUB_PIT_SPEAKER_PORT);
>
> -  /* Wait.  */
> -  while ((grub_inb (GRUB_PIT_SPEAKER_PORT) & GRUB_PIT_SPK_TMR2_LATCH) == 0x00);
> +  if ((grub_inb (GRUB_PIT_SPEAKER_PORT) & GRUB_PIT_SPK_TMR2_LATCH))
> +    {
> +      /* The ticks have expired too fast to know the counting really started or not */
> +      *is_started = 0;
> +    }
> +  else
> +    {
> +      *is_started = 1;
> +      /* Wait.  */
> +      while ((grub_inb (GRUB_PIT_SPEAKER_PORT) & GRUB_PIT_SPK_TMR2_LATCH) == 0x00);
> +    }
>
>    /* Disable timer2 gate and speaker.  */
>    grub_outb (grub_inb (GRUB_PIT_SPEAKER_PORT)
> @@ -117,11 +130,23 @@ calibrate_tsc (void)
>  {
>    /* First calibrate the TSC rate (relative, not absolute time). */
>    grub_uint64_t end_tsc;
> +  int is_started;
>
>    tsc_boot_time = grub_get_tsc ();
> -  grub_pit_wait (0xffff);
> +  grub_pit_wait (0xffff, &is_started);
>    end_tsc = grub_get_tsc ();
>
> +#ifdef GRUB_MACHINE_EFI
> +  /* The PIT is broken as 55ms is too sufficent to any cpu to catch it */
> +  if (!is_started)
> +    {
> +      /* Use EFI Time Service to calibrate TSC */
> +      tsc_boot_time = grub_get_tsc ();
> +      efi_call_1 (grub_efi_system_table->boot_services->stall, 54925);
> +      end_tsc = grub_get_tsc ();
> +    }
> +#endif
> +
>    grub_tsc_rate = 0;
>    if (end_tsc > tsc_boot_time)
>      grub_tsc_rate = grub_divmod64 ((55ULL << 32), end_tsc - tsc_boot_time, 0);
> --
> 1.7.3.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

