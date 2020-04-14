Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jORE6-0007Zr-3G
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 15:28:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39700)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jORE3-0007Zg-KL
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:28:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jORE2-0000wT-1u
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:28:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39721)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jORE1-0000uM-N4
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:28:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55664 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1917270AbgDNT16 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 21:27:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 21:27:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Hans de Goede <hdegoede@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 5/6] efi/console: Do not set text-mode until we
 actually need it
Message-ID: <20200414192755.46npesnur62hwv4n@tomti.i.net-space.pl>
References: <20200407090351.50921-1-javierm@redhat.com>
 <20200407090351.50921-6-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200407090351.50921-6-javierm@redhat.com>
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
X-List-Received-Date: Tue, 14 Apr 2020 19:28:04 -0000

On Tue, Apr 07, 2020 at 11:03:50AM +0200, Javier Martinez Canillas wrote:
> From: Hans de Goede <hdegoede@redhat.com>
>
> If we're running with a hidden menu we may never need text mode, so do not
> change the video-mode to text until we actually need it.
>
> This allows to boot a machine without unnecessary graphical transitions and
> provide a seamless boot experience to users.
>
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
> Changes in v2: None
>
>  grub-core/term/efi/console.c | 74 +++++++++++++++++++++++-------------
>  include/grub/term.h          |  4 +-
>  2 files changed, 51 insertions(+), 27 deletions(-)
>
> diff --git a/grub-core/term/efi/console.c b/grub-core/term/efi/console.c
> index 9c32ca60a1d..f7c9b37e95d 100644
> --- a/grub-core/term/efi/console.c
> +++ b/grub-core/term/efi/console.c
> @@ -24,6 +24,16 @@
>  #include <grub/efi/api.h>
>  #include <grub/efi/console.h>
>
> +typedef enum {
> +    GRUB_TEXT_MODE_UNDEFINED = -1,
> +    GRUB_TEXT_MODE_UNAVAILABLE = 0,
> +    GRUB_TEXT_MODE_AVAILABLE
> +}
> +grub_text_mode;
> +
> +static grub_text_mode text_mode = GRUB_TEXT_MODE_UNDEFINED;
> +static grub_term_color_state text_colorstate = GRUB_TERM_COLOR_UNDEFINED;
> +
>  static grub_uint32_t
>  map_char (grub_uint32_t c)
>  {
> @@ -106,15 +116,39 @@ grub_console_setcursor (struct grub_term_output *term __attribute__ ((unused)),
>    efi_call_2 (o->enable_cursor, o, on);
>  }
>
> +static grub_err_t
> +grub_prepare_for_text_output (struct grub_term_output *term)
> +{
> +  if (grub_efi_is_finished)
> +    return GRUB_ERR_BAD_DEVICE;
> +
> +  if (text_mode != GRUB_TEXT_MODE_UNDEFINED)
> +    return text_mode ? 0 : GRUB_ERR_BAD_DEVICE;

Nit, s/0/GRUB_ERR_NONE/...

> +
> +  if (! grub_efi_set_text_mode (1))
> +    {
> +      /* This really should never happen */
> +      grub_error (GRUB_ERR_BAD_DEVICE, "cannot set text mode");
> +      text_mode = GRUB_TEXT_MODE_UNAVAILABLE;
> +      return GRUB_ERR_BAD_DEVICE;
> +    }
> +
> +  grub_console_setcursor (term, 1);
> +  if (text_colorstate != GRUB_TERM_COLOR_UNDEFINED)
> +    grub_console_setcolorstate (term, text_colorstate);
> +  text_mode = GRUB_TEXT_MODE_AVAILABLE;
> +  return 0;

Nit, s/0/GRUB_ERR_NONE/...

> +}
> +
>  static void
> -grub_console_putchar (struct grub_term_output *term __attribute__ ((unused)),
> +grub_console_putchar (struct grub_term_output *term,
>  		      const struct grub_unicode_glyph *c)
>  {
>    grub_efi_char16_t str[2 + 30];
>    grub_efi_simple_text_output_interface_t *o;
>    unsigned i, j;
>
> -  if (grub_efi_is_finished)
> +  if (grub_prepare_for_text_output (term))

!= GRUB_ERR_NONE and below...

Otherwise LGTM...

Daniel

