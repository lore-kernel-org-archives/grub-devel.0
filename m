Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jORSP-0006oE-Iq
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 15:42:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41824)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jORSN-0006nm-JN
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:42:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jORSM-0005Zy-2O
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:42:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39746)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jORSL-0005Zc-JM
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:42:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55680 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S167166AbgDNTmr (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 21:42:47 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 21:42:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Hans de Goede <hdegoede@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 6/6] kern/term: Accept ESC, F4 and holding SHIFT as
 user interrupt keys
Message-ID: <20200414194243.qiywep2tqcpcamct@tomti.i.net-space.pl>
References: <20200407090351.50921-1-javierm@redhat.com>
 <20200407090351.50921-7-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200407090351.50921-7-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Apr 2020 19:42:53 -0000

On Tue, Apr 07, 2020 at 11:03:51AM +0200, Javier Martinez Canillas wrote:
> From: Hans de Goede <hdegoede@redhat.com>
>
> On some devices the ESC key is the hotkey to enter the BIOS/EFI setup
> screen, making it really hard to time pressing it right. Besides that
> ESC is also pretty hard to discover for a user who does not know it
> will unhide the menu.
>
> This commit makes F4, which was chosen because is not used as a hotkey
> to enter the BIOS setup by any vendor, also interrupt sleeps / stop the
> menu countdown.
>
> This solves the ESC gets into the BIOS setup and also somewhat solves
> the discoverability issue, but leaves the timing issue unresolved.
>
> This commit fixes the timing issue by also adding support for keeping
> SHIFT pressed during boot to stop the menu countdown. This matches
> what Ubuntu is doing, which should also help with discoverability.
>
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
> Changes in v2:
> - Fix commit message that had left overs from when F8 was used instead of F4.
> - Update documentation to explain that F4 and SHIFT are used now besides ESC.
> - Also fix comments to reflect that F4 is used now and use proper style.
>
>  docs/grub.texi             | 32 ++++++++++++++++----------------
>  grub-core/commands/sleep.c |  2 +-
>  grub-core/kern/term.c      | 21 +++++++++++++++++++++
>  grub-core/normal/menu.c    |  2 +-
>  include/grub/term.h        |  1 +
>  5 files changed, 40 insertions(+), 18 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 8e6f9acecfa..25e81b6d57a 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1330,12 +1330,12 @@ menu and then wait for the timeout set by @samp{GRUB_TIMEOUT} to expire
>  before booting the default entry.  Pressing a key interrupts the timeout.
>
>  If this option is set to @samp{countdown} or @samp{hidden}, then, before
> -displaying the menu, GRUB will wait for the timeout set by
> -@samp{GRUB_TIMEOUT} to expire.  If @key{ESC} is pressed during that time, it
> -will display the menu and wait for input.  If a hotkey associated with a
> -menu entry is pressed, it will boot the associated menu entry immediately.
> -If the timeout expires before either of these happens, it will boot the
> -default entry.  In the @samp{countdown} case, it will show a one-line
> +displaying the menu, GRUB will wait for the timeout set by @samp{GRUB_TIMEOUT}
> +to expire.  If @key{ESC} or @key{F4} are pressed, or @key{SHIFT} is held down
> +during that time, it will display the menu and wait for input.  If a hotkey
> +associated with a menu entry is pressed, it will boot the associated menu entry
> +immediately. If the timeout expires before either of these happens, it will
> +boot the default entry.  In the @samp{countdown} case, it will show a one-line
>  indication of the remaining time.
>
>  @item GRUB_DEFAULT_BUTTON
> @@ -1559,16 +1559,16 @@ configurations, but have better replacements:
>
>  @table @samp
>  @item GRUB_HIDDEN_TIMEOUT
> -Wait this many seconds before displaying the menu.  If @key{ESC} is pressed
> -during that time, display the menu and wait for input according to
> -@samp{GRUB_TIMEOUT}.  If a hotkey associated with a menu entry is pressed,
> -boot the associated menu entry immediately.  If the timeout expires before
> -either of these happens, display the menu for the number of seconds
> -specified in @samp{GRUB_TIMEOUT} before booting the default entry.
> +Wait this many seconds before displaying the menu.  If @key{ESC} or @key{F4} are
> +pressed, or @key{SHIFT} is held down during that time, display the menu and wait
> +for input according to @samp{GRUB_TIMEOUT}.  If a hotkey associated with a menu
> +entry is pressed, boot the associated menu entry immediately.  If the timeout
> +expires before either of these happens, display the menu for the number of
> +seconds specified in @samp{GRUB_TIMEOUT} before booting the default entry.
>
>  If you set @samp{GRUB_HIDDEN_TIMEOUT}, you should also set
>  @samp{GRUB_TIMEOUT=0} so that the menu is not displayed at all unless
> -@key{ESC} is pressed.
> +@key{ESC} or @key{F4} are pressed, or @key{SHIFT} is held down.
>
>  This option is unset by default, and is deprecated in favour of the less
>  confusing @samp{GRUB_TIMEOUT_STYLE=countdown} or
> @@ -5162,9 +5162,9 @@ Alias for @code{hashsum --hash sha512 arg @dots{}}. See command @command{hashsum
>
>  @deffn Command sleep [@option{--verbose}] [@option{--interruptible}] count
>  Sleep for @var{count} seconds. If option @option{--interruptible} is given,
> -allow @key{ESC} to interrupt sleep. With @option{--verbose} show countdown
> -of remaining seconds. Exit code is set to 0 if timeout expired and to 1
> -if timeout was interrupted by @key{ESC}.
> +allow pressing @key{ESC}, @key{F4} or holding down @key{SHIFT} to interrupt
> +sleep.  With @option{--verbose} show countdown of remaining seconds. Exit code
> +is set to 0 if timeout expired and to 1 if timeout was interrupted by @key{ESC}.

What about F4 and SHIFT? I think that both should do the same. Could you
clarify this somehow here?

>  @end deffn
>
>
> diff --git a/grub-core/commands/sleep.c b/grub-core/commands/sleep.c
> index e77e7900fac..a1370b710c9 100644
> --- a/grub-core/commands/sleep.c
> +++ b/grub-core/commands/sleep.c
> @@ -55,7 +55,7 @@ grub_interruptible_millisleep (grub_uint32_t ms)
>    start = grub_get_time_ms ();
>
>    while (grub_get_time_ms () - start < ms)
> -    if (grub_getkey_noblock () == GRUB_TERM_ESC)
> +    if (grub_key_is_interrupt (grub_getkey_noblock ()))
>        return 1;
>
>    return 0;
> diff --git a/grub-core/kern/term.c b/grub-core/kern/term.c
> index 93bd3378d18..510fd5b8ddd 100644
> --- a/grub-core/kern/term.c
> +++ b/grub-core/kern/term.c
> @@ -138,6 +138,27 @@ grub_getkeystatus (void)
>    return status;
>  }
>
> +int
> +grub_key_is_interrupt (int key)
> +{
> +  /*
> +   * ESC sometimes is the BIOS setup hotkey and may be hard to discover, also
> +   * check F4, which was chosen because is not used as a hotkey to enter the
> +   * BIOS setup by any vendor.
> +   */
> +  if (key == GRUB_TERM_ESC || key == GRUB_TERM_KEY_F4)
> +    return 1;
> +
> +  /*
> +   * Pressing keys at the right time during boot is hard to time, also allow
> +   * interrupting sleeps / the menu countdown by keeping shift pressed.
> +   */
> +  if (grub_getkeystatus() & (GRUB_TERM_STATUS_LSHIFT|GRUB_TERM_STATUS_RSHIFT))

s/|/ | /

Otherwise LGTM...

Daniel

