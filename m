Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XtcrJ-0002aM-2C
	for mharc-grub-devel@gnu.org; Wed, 26 Nov 2014 08:42:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38655)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XtcrG-0002Z5-9N
	for grub-devel@gnu.org; Wed, 26 Nov 2014 08:42:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XtcrD-0006Rh-4Q
	for grub-devel@gnu.org; Wed, 26 Nov 2014 08:42:14 -0500
Received: from mail-qg0-x233.google.com ([2607:f8b0:400d:c04::233]:37971)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XtcrD-0006Rc-0O
	for grub-devel@gnu.org; Wed, 26 Nov 2014 08:42:11 -0500
Received: by mail-qg0-f51.google.com with SMTP id l89so2039439qgf.10
	for <grub-devel@gnu.org>; Wed, 26 Nov 2014 05:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=5eLDQgIztu44BPWoZfw4G4vu0k7j1aa2e9NJUQsDiJ0=;
	b=XFFnrFz+txM7DjFiFal/EqzGumuA0lzRusvJ0O3s88iHxnwIQEWhvLxQRzVXGJGLWr
	VV+1L2Iu4K+Wpvv14QqaRD6f6qL7TjJh1w6/WH8W6eTCDmgiVW63uN8YaUS+PF2qBYPn
	Iw0ppIv8/SyPY28Sw7mkH91erxzqUdAFmmidE9JO032a7xuNBVkHx6kQuUzd8CGU1Xw5
	WeFsGebPMItJUimuIfvz8VSdkUsq2TwFVX+MWotnYyWQehh/+Fr5/Be9/J8hNxd/gWZM
	Qz3Ne9d1ySvdU0QXICt2CNNymEDlg2004xi1udThKDnh2+Y2kXOvEFFEvK12AI6oK9I7
	G6cQ==
MIME-Version: 1.0
X-Received: by 10.224.4.197 with SMTP id 5mr46975897qas.74.1417009330202; Wed,
	26 Nov 2014 05:42:10 -0800 (PST)
Received: by 10.140.225.197 with HTTP; Wed, 26 Nov 2014 05:42:10 -0800 (PST)
In-Reply-To: <1416992361-4167-1-git-send-email-lersek@redhat.com>
References: <1416992361-4167-1-git-send-email-lersek@redhat.com>
Date: Wed, 26 Nov 2014 16:42:10 +0300
Message-ID: <CAA91j0W6qVd=5TUcwCUa_56HUsVq=fu_DwC9VeNbTCLic_EuDw@mail.gmail.com>
Subject: Re: [PATCH] calibrate_tsc(): use the Stall() EFI boot service on
	GRUB_MACHINE_EFI
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::233
Cc: lersek@redhat.com, vkuznets@redhat.com, decui@microsoft.com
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
X-List-Received-Date: Wed, 26 Nov 2014 13:42:15 -0000

On Wed, Nov 26, 2014 at 11:59 AM, Laszlo Ersek <lersek@redhat.com> wrote:
> HyperV Gen2 virtual machines have no PIT; guest code should rely on UEFI
> services instead.
>

Your patch affects all EFI systems; is it possible to detect HyperV at
this level?

> RHBZ: https://bugzilla.redhat.com/show_bug.cgi?id=1150698
> RHBZ: https://bugzilla.redhat.com/show_bug.cgi?id=1160128
> Signed-off-by: Laszlo Ersek <lersek@redhat.com>
> ---
>
> Notes:
>     Please note that I'm not subscribed to the list.
>
>  grub-core/kern/i386/tsc.c | 20 ++++++++++++++++----
>  1 file changed, 16 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/i386/tsc.c b/grub-core/kern/i386/tsc.c
> index 3a4cae6..e499648 100644
> --- a/grub-core/kern/i386/tsc.c
> +++ b/grub-core/kern/i386/tsc.c
> @@ -26,9 +26,14 @@
>  #include <grub/i386/tsc.h>
>  #include <grub/i386/cpuid.h>
>  #ifdef GRUB_MACHINE_XEN
> -#include <grub/xen.h>
> +# include <grub/xen.h>
>  #else
> -#include <grub/i386/pit.h>
> +# ifdef GRUB_MACHINE_EFI
> +#  include <grub/efi/efi.h>
> +#  include <grub/efi/api.h>
> +# else
> +#  include <grub/i386/pit.h>
> +# endif
>  #endif
>  #include <grub/cpu/io.h>
>
> @@ -72,8 +77,14 @@ grub_cpu_is_tsc_supported (void)
>  #ifndef GRUB_MACHINE_XEN
>
>  static void
> -grub_pit_wait (grub_uint16_t tics)
> +grub_stall (grub_uint16_t tics)
>  {
> +# ifdef GRUB_MACHINE_EFI
> +  grub_uint64_t microseconds;
> +
> +  microseconds = (grub_uint64_t)tics * 1000 * 1000 * 3 / 3579545;
> +  efi_call_1 (grub_efi_system_table->boot_services->stall, microseconds);
> +# else
>    /* Disable timer2 gate and speaker.  */
>    grub_outb (grub_inb (GRUB_PIT_SPEAKER_PORT)
>              & ~ (GRUB_PIT_SPK_DATA | GRUB_PIT_SPK_TMR2),
> @@ -97,6 +108,7 @@ grub_pit_wait (grub_uint16_t tics)
>    grub_outb (grub_inb (GRUB_PIT_SPEAKER_PORT)
>              & ~ (GRUB_PIT_SPK_DATA | GRUB_PIT_SPK_TMR2),
>               GRUB_PIT_SPEAKER_PORT);
> +# endif
>  }
>  #endif
>
> @@ -119,7 +131,7 @@ calibrate_tsc (void)
>    grub_uint64_t end_tsc;
>
>    tsc_boot_time = grub_get_tsc ();
> -  grub_pit_wait (0xffff);
> +  grub_stall (0xffff);
>    end_tsc = grub_get_tsc ();
>
>    grub_tsc_rate = grub_divmod64 ((55ULL << 32), end_tsc - tsc_boot_time, 0);
> --
> 1.8.3.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

