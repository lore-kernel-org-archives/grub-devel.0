Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olZSv-0003xg-V3
	for mharc-grub-devel@gnu.org; Thu, 20 Oct 2022 13:36:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olZSu-0003xX-9D
 for grub-devel@gnu.org; Thu, 20 Oct 2022 13:36:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52590)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olZSs-0007TP-AZ
 for grub-devel@gnu.org; Thu, 20 Oct 2022 13:36:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44590 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2157426AbiJTRgI (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Oct 2022 19:36:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Oct 2022 19:36:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Markus Scholz <scholz@novelsense.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com, pmenzel@molgen.mpg.de,
 zhangboyang.id@gmail.com
Subject: Re: Adding --set to videoinfo to retrieve current video resolution
Message-ID: <20221020173602.ls3hbhtnwhis4mrl@tomti.i.net-space.pl>
References: <032301d8de3f$990fe010$cb2fa030$@novelsense.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <032301d8de3f$990fe010$cb2fa030$@novelsense.com>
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Oct 2022 17:36:20 -0000

Adding Paul, Vladimir, and Zhang...

On Wed, Oct 12, 2022 at 03:36:13PM +0200, Markus Scholz wrote:
> Dear Grub Developers,
>
> recently we faced the problem the author in this old thread faced:
> - https://lists.gnu.org/archive/html/grub-devel/2012-10/msg00009.html
>
> Ie. our theme wouldn't display properly due to different screen resolutions.
> Hence, I wanted to change specifically the font size of our theme given the
> current resolution.
> While the videoinfo module provides info about the current resolution I
> wasn't able to
> discover any way to get the info from the booted grub.
>
> Following the aforementioned thread, I therefore patched the videoinfo mod
> to add the ability
> of a -set switch just like commands like "smbinfo" or "search" have.
>
> Ie. the documentation of the videoinfo call could change as follows:
>
> Command: videoinfo [--set var | [WxH]xD]
>
>     Retrieve available video modes. If --set is given, assign the currently
> active resolution to var.
>     If --set is not provided the available video modes are listed.
>     If resolution is given, show only matching modes.
>
> Attached is my patch proposal for the module; I probably made a lot mistakes
> wrt.
> coding style and guidelines - please bear with me.
>
> I would be grateful regarding feedback what I could do / how I could improve
> the patch to make it part of grub? If it possible at all with this approach?

I think fix for similar problem has been proposed here [1] and
I commented it here [2]. Sadly it ended in limbo. Could you work
with Zhang on this issue?

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00143.html
[2] https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00027.html

> Thank you for your reply & best,
> Markus
>
> ---
>
> --- grub-mod/grub-core/commands/videoinfo.c	2022-10-12
> 13:30:54.992451000 +0000
> +++ grub/grub-core/commands/videoinfo.c	2022-10-12 13:31:37.715512000 +0000
> @@ -30,7 +30,6 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  struct hook_ctx
>  {
>    unsigned height, width, depth;
> -  unsigned char set_variable;
>    struct grub_video_mode_info *current_mode;
>  };
>
> @@ -39,9 +38,6 @@ hook (const struct grub_video_mode_info
>  {
>    struct hook_ctx *ctx = hook_arg;
>
> -  if (ctx->set_variable) /* if variable should be set don't print all modes
> */
> -    return 0;
> -
>    if (ctx->height && ctx->width && (info->width != ctx->width ||
> info->height != ctx->height))
>      return 0;
>
> @@ -136,40 +132,31 @@ grub_cmd_videoinfo (grub_command_t cmd _
>    grub_video_adapter_t adapter;
>    grub_video_driver_id_t id;
>    struct hook_ctx ctx;
> -
> -  ctx.height = ctx.width = ctx.depth = ctx.set_variable = 0;
> -
> +
> +  ctx.height = ctx.width = ctx.depth = 0;
>    if (argc)
>      {
> -      if (argc == 2 && grub_memcmp(args[0], "--set", sizeof ("--set") - 1)
> == 0 )
> -  ctx.set_variable = 1;
> -      else
> -        {
>        const char *ptr;
>        ptr = args[0];
>        ctx.width = grub_strtoul (ptr, &ptr, 0);
>        if (grub_errno)
> -  return grub_errno;
> +	return grub_errno;
>        if (*ptr != 'x')
> -  return grub_error (GRUB_ERR_BAD_ARGUMENT,
> -        N_("invalid video mode specification `%s'"),
> -        args[0]);
> +	return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +			   N_("invalid video mode specification `%s'"),
> +			   args[0]);
>        ptr++;
>        ctx.height = grub_strtoul (ptr, &ptr, 0);
>        if (grub_errno)
> -  return grub_errno;
> +	return grub_errno;
>        if (*ptr == 'x')
> -  {
> -    ptr++;
> -    ctx.depth = grub_strtoul (ptr, &ptr, 0);
> -    if (grub_errno)
> -      return grub_errno;
> -  }
> -        }
> -
> +	{
> +	  ptr++;
> +	  ctx.depth = grub_strtoul (ptr, &ptr, 0);
> +	  if (grub_errno)
> +	    return grub_errno;
> +	}
>      }
> -
> -
>
>  #ifdef GRUB_MACHINE_PCBIOS
>    if (grub_strcmp (cmd->name, "vbeinfo") == 0)
> @@ -177,23 +164,20 @@ grub_cmd_videoinfo (grub_command_t cmd _
>  #endif
>
>    id = grub_video_get_driver_id ();
> -  if (!ctx.set_variable)
> -    {
> -grub_puts_ (N_("List of supported video modes:"));
> -grub_puts_ (N_("Legend: mask/position=red/green/blue/reserved"));
> -    }
> -
> +
> +  grub_puts_ (N_("List of supported video modes:"));
> +  grub_puts_ (N_("Legend: mask/position=red/green/blue/reserved"));
> +
>    FOR_VIDEO_ADAPTERS (adapter)
>    {
>      struct grub_video_mode_info info;
>      struct grub_video_edid_info edid_info;
> -    if (!ctx.set_variable)
> -  grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
> +
> +    grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
>
>      if (!adapter->iterate)
>        {
> -        if (!ctx.set_variable)
> -    grub_puts_ (N_("  No info available"));
> +	grub_puts_ (N_("  No info available"));
>  	continue;
>        }
>
> @@ -202,18 +186,7 @@ grub_puts_ (N_("Legend: mask/position=re
>      if (adapter->id == id)
>        {
>  	if (grub_video_get_info (&info) == GRUB_ERR_NONE)
> -    {
> -      ctx.current_mode = &info;
> -      if (ctx.set_variable)
> -        {
> -    /* set grub env var to current mode */
> -    char screen_wxh[20];
> -    unsigned int width = info.width;
> -    unsigned int height = info.height;
> -    grub_snprintf (screen_wxh, 20, "%ux%u", width, height);
> -    grub_env_set (args[1], screen_wxh);
> -        }
> -    }
> +	  ctx.current_mode = &info;
>  	else
>  	  /* Don't worry about errors.  */
>  	  grub_errno = GRUB_ERR_NONE;
> @@ -263,26 +236,19 @@ GRUB_MOD_INIT(videoinfo)
>  			       /* TRANSLATORS: "x" has to be entered in,
>  				  like an identifier, so please don't
>  				  use better Unicode codepoints.  */
> -			       N_("[--set var | [WxH]xD]"),
> -			       N_("Retrieve available video modes. "
> -             "--set is given, assign the currently"
> -             "active resolution to var. If --set "
> -             "is not provided the available video "
> -             "modes are listed. If resolution is "
> -             "given, show only matching modes."));
> -
> +			       N_("[WxH[xD]]"),
> +			       N_("List available video modes. If "
> +				     "resolution is given show only modes"
> +				     " matching it."));
>  #ifdef GRUB_MACHINE_PCBIOS
>    cmd_vbe = grub_register_command ("vbeinfo", grub_cmd_videoinfo,
>  				   /* TRANSLATORS: "x" has to be entered in,
>  				      like an identifier, so please don't
>  				      use better Unicode codepoints.  */
> -				   N_("[--set var | [WxH]xD]"),
> -           N_("Retrieve available video modes. "
> -           "--set is given, assign the currently"
> -           "active resolution to var. If --set "
> -           "is not provided the available video "
> -           "modes are listed. If resolution is "
> -           "given, show only matching modes."));
> +				   N_("[WxH[xD]]"),
> +				   N_("List available video modes. If "
> +				      "resolution is given show only modes"
> +				      " matching it."));
>  #endif
>  }

