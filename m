Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5n6N-0007cC-SL
	for mharc-grub-devel@gnu.org; Sun, 17 May 2009 16:36:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5n6L-0007c4-6j
	for grub-devel@gnu.org; Sun, 17 May 2009 16:36:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5n6G-0007bs-Qg
	for grub-devel@gnu.org; Sun, 17 May 2009 16:36:52 -0400
Received: from [199.232.76.173] (port=51380 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5n6G-0007bp-Ha
	for grub-devel@gnu.org; Sun, 17 May 2009 16:36:48 -0400
Received: from aybabtu.com ([69.60.117.155]:54740)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M5n6G-0007X9-4Q
	for grub-devel@gnu.org; Sun, 17 May 2009 16:36:48 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1M5mrT-0005wj-N4; Sun, 17 May 2009 22:21:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1M5n6A-0001eU-9E; Sun, 17 May 2009 22:36:42 +0200
Date: Sun, 17 May 2009 22:36:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20090517203642.GU3277@thorin>
References: <d7ead6de0905161101j4821dbb2l63d7126c082a0538@mail.gmail.com>
	<1242498014.3701.10.camel@fz.local>
	<d7ead6de0905170535o31fb68aj70bfed09e69d3d1c@mail.gmail.com>
	<d7ead6de0905170734u4a13d1ebl3f4686011eeef698@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0905170734u4a13d1ebl3f4686011eeef698@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: Fwd: [PATCH] gfxpayload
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
X-List-Received-Date: Sun, 17 May 2009 20:36:53 -0000


Hi,

On Sun, May 17, 2009 at 04:34:16PM +0200, Vladimir 'phcoder' Serbinenko wrote:
>  #ifndef GRUB_ASSUME_LINUX_HAS_FB_SUPPORT
> -#define GRUB_ASSUME_LINUX_HAS_FB_SUPPORT 0
> +#define DEFAULT_VIDEO_MODE "text"
> +#else
> +#define DEFAULT_VIDEO_MODE "keep"
>  #endif

As discussed on IRC, this "keep" option seems unnecessary;  it just means
"do nothing" so we may as well #ifdef the code out.

> +	return grub_error (GRUB_ERR_OUT_OF_MEMORY, 
> +			   "couldn't allocate temporary storag");

Typo.

>  	if (grub_strcmp (val, "normal") == 0)
> -	  vid_mode = GRUB_LINUX_VID_MODE_NORMAL;
> +	  vid_mode = 0;
>  	else if (grub_strcmp (val, "ext") == 0)
> -	  vid_mode = GRUB_LINUX_VID_MODE_EXTENDED;
> +	  vid_mode = 1;
> [...]
>  	switch (vid_mode)
>  	  {
>  	  case 0:
> [...]
>  	  case 1:

Can we avoid encoding this information as numbers?  We had nice macros
before, and plain numbers are confusing to read for those not familiar with
the code.

> +	    grub_env_set ("gfxpayload", "text");
> +	    grub_printf ("%s is depreceated. "

Typo ;-)

> +	    buf = grub_malloc (20);
> +	    if (! buf)
> +	      {
> +		grub_error (GRUB_ERR_OUT_OF_MEMORY, 
> +			    "couldn't allocate temporary storage");
> +		goto fail;
> +	      }

Doesn't grub_malloc set this errno / errmsg already?

> --- a/term/gfxterm.c
> +++ b/term/gfxterm.c
> @@ -27,10 +27,7 @@
>  #include <grub/bitmap.h>
>  #include <grub/command.h>
>  
> -#define DEFAULT_VIDEO_WIDTH	640
> -#define DEFAULT_VIDEO_HEIGHT	480
> -#define DEFAULT_VIDEO_FLAGS	0
> -
> +#define DEFAULT_VIDEO_MODE "1024x768,800x600,640x480"

Our fonts / texts / menus in general are not prepared to cope well with
resolutions higher than 640x480.  It works, but looks different/ugly.
Please leave that as default untill we solve those problems.

Wrt changes in the video subsystem, as discussed on IRC this was discussed
before (me and Vesa, I think) and Vesa said he wanted to think about it.
Would be nice if we can reach consensus on this, and someone who's
familiarised with that area (not me) could approve those changes.

But Vesa is on vacation... maybe Colin?  I don't know.  Try CCing them :-)

Thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


