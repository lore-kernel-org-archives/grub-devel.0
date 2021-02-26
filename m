Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFhH6-00043L-3c
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2021 12:51:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59742)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFhH4-000434-Qv
 for grub-devel@gnu.org; Fri, 26 Feb 2021 12:51:34 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:42931)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFhH2-0000vS-JI
 for grub-devel@gnu.org; Fri, 26 Feb 2021 12:51:34 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58788 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2091528AbhBZRvX (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Feb 2021 18:51:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Feb 2021 18:51:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Egor Ignatov <egori@basealt.ru>
Cc: grub-devel@gnu.org
Subject: Re: bug #60114: The "Backspace" key doesn't work correctly in the
 superuser authentication prompt.
Message-ID: <20210226175119.vl5vzs3eabc4mioe@tomti.i.net-space.pl>
References: <85c0d741-626c-4bd3-28cc-156e34330540@basealt.ru>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <85c0d741-626c-4bd3-28cc-156e34330540@basealt.ru>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Fri, 26 Feb 2021 17:51:35 -0000

On Fri, Feb 26, 2021 at 02:53:47PM +0300, Egor Ignatov wrote:
> Hi, yesterday I submitted a bug report about wrong backspace key behavior in
> superuser login prompt and I finally found it. So I attach patch with my fix
> so it can be merged into upstream.
>

> >From a227f1a2c54aa420e016ffb5ca1c41fe93a2bd68 Mon Sep 17 00:00:00 2001
> From: Egor Ignatov <egori@altlinux.org>
> Date: Fri, 26 Feb 2021 12:08:23 +0300
> Subject: [PATCH] Fix backspace in username prompt

May I ask you to use "git send-email" to send the patch?

Additionally, could you explain in the commit message why this patch is
needed and what it does? And of course add your SOB...

> ---
>  grub-core/normal/auth.c    |  4 +++-
>  grub-core/normal/charset.c |  1 +
>  grub-core/term/gfxterm.c   | 11 +++++++++--
>  3 files changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
> index 6be678c0d..ffbf6d890 100644
> --- a/grub-core/normal/auth.c
> +++ b/grub-core/normal/auth.c
> @@ -177,7 +177,9 @@ grub_username_get (char buf[], unsigned buf_size)
>  	  if (cur_len)
>  	    {
>  	      cur_len--;
> -	      grub_printf ("\b \b");
> +	      grub_printf ("\b");
> +	      grub_printf (" ");
> +	      grub_printf ("\b");

Why could not you leave original grub_printf() call?

>  	    }
>  	  continue;
>  	}
> diff --git a/grub-core/normal/charset.c b/grub-core/normal/charset.c
> index 4dfcc3107..77073c12f 100644
> --- a/grub-core/normal/charset.c
> +++ b/grub-core/normal/charset.c
> @@ -931,6 +931,7 @@ grub_bidi_line_logical_to_visual (const grub_uint32_t *logical,
>  	    pop_stack ();
>  	    break;
>  	  case GRUB_BIDI_TYPE_BN:
> +	    visual_len++;
>  	    break;
>  	  case GRUB_BIDI_TYPE_R:
>  	  case GRUB_BIDI_TYPE_AL:
> diff --git a/grub-core/term/gfxterm.c b/grub-core/term/gfxterm.c
> index af7c090a3..130d33988 100644
> --- a/grub-core/term/gfxterm.c
> +++ b/grub-core/term/gfxterm.c
> @@ -846,8 +846,15 @@ grub_gfxterm_putchar (struct grub_term_output *term,
>        switch (c->base)
>          {
>          case '\b':
> -          if (virtual_screen.cursor_x > 0)
> -            virtual_screen.cursor_x--;
> +	  if (virtual_screen.cursor_x > 0)
> +	    {
> +	      virtual_screen.cursor_x--;
> +	    }

I think you can leave original "if" as is.

> +	  else if (virtual_screen.cursor_y > 0)
> +	    {
> +	      virtual_screen.cursor_y--;
> +	      virtual_screen.cursor_x = virtual_screen.columns-2;
> +	    }

Daniel

