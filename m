Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXG5R-0001IC-DT
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 11:01:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXG5P-0001I1-7T
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:01:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXG5K-0001Hp-KY
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:01:26 -0400
Received: from [199.232.76.173] (port=42764 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXG5K-0001Hm-Er
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:01:22 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:42618 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MXG5J-0006Vj-P3
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:01:22 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MXG5H-0001Fp-7q
	for grub-devel@gnu.org; Sat, 01 Aug 2009 15:01:19 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MXG5G-00063U-9G
	for grub-devel@gnu.org; Sat, 01 Aug 2009 17:01:18 +0200
Date: Sat, 1 Aug 2009 17:01:18 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090801150118.GB23133@thorin>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230250h13df5d6du29ce32ef0e187123@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Sat, 01 Aug 2009 15:01:27 -0000

On Mon, Jul 27, 2009 at 12:06:17AM +0200, Vladimir 'phcoder' Serbinenko wrote:
>    grub_err_t (*get_info) (struct grub_video_mode_info *mode_info);
>  
> +  grub_err_t (*get_info_and_fini) (struct grub_video_mode_info *mode_info,
> +				   void **framebuffer);
> +
> [...]
> +/* Framebuffer address may change as a part of normal operation
> +   (e.g. double buffering). That's why you need to stop video subsystem to be
> +   sure that framebuffer address doesn't change. To ensure this abstraction
> +   grub_video_get_info_and_fini is the only function supplying framebuffer
> +   address. */
> +grub_err_t grub_video_get_info_and_fini (struct grub_video_mode_info *mode_info,
> +					 void **framebuffer);
> +

I see that returning framebuffer address and finishing the video subsystem
must be together, but is there a reason to couple this with getting mode_info ?

If mode_info is also affected by this problem, or if getting mode info only
makes sense in a situation in which we'd also want to obtain framebuffer
address or finishing the subsystem, then the existing get_info() function
is no longer necessary.

Otherwise, users who want both things can just invoke get_info() first and then
the new function to obtain FB address.

Btw, if I understand correctly, we have a race condition right now.  As a
bugfix it'd be better to merge this separately from the interface redesign if
possible.

Also, does finishing the video subsystem only affect GRUB internally, or
result in any effect at the display level?  I want to avoid having visual
glitches when the payload is loaded without switching video mode.

> -  modevar = grub_env_get ("gfxpayload");
> -
> -  /* Now all graphical modes are acceptable.
> -     May change in future if we have modes without framebuffer.  */
> [...]
> -    {
> -      params->have_vga = GRUB_VIDEO_TYPE_TEXT;
> -      params->video_width = 80;
> -      params->video_height = 25;
> -    }
> -

Why is this chunk of code moved down?  AFAICS, this change only involves
adding an additional layer between it and the video backend.  Does this
make it conflict with something else?

> +#define grub_video_render_target grub_video_fbrender_target

If we want to rename this function, I'd rather do it all the way than
keeping a compatibility macro.  But then, I'd also prefer if this is
done separately from the rest (either before or after).

> +/* Select the best double buffering mode available.  */
> +static void
> +double_buffering_init (int enable)

This patch also seems to add double buffering support, which is a feature
that wasn't yet implemented.  I suppose it's good to have (I'm not very
clued about graphics), but I'd prefer if we can merge this separately
from the redesign changes.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


