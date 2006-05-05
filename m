Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fby8D-0007pn-Sm
	for mharc-grub-devel@gnu.org; Fri, 05 May 2006 07:05:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fby8C-0007p9-St
	for grub-devel@gnu.org; Fri, 05 May 2006 07:05:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fby8C-0007nz-0V
	for grub-devel@gnu.org; Fri, 05 May 2006 07:05:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fby8B-0007nW-IC
	for grub-devel@gnu.org; Fri, 05 May 2006 07:05:55 -0400
Received: from [195.54.107.70] (helo=mxfep01.bredband.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fby8K-0001Mb-4a
	for grub-devel@gnu.org; Fri, 05 May 2006 07:06:04 -0400
Received: from localhost.localdomain ([213.113.223.151] [213.113.223.151])
	by mxfep01.bredband.com with ESMTP id
	<20060505110554.HZSK16061.mxfep01.bredband.com@localhost.localdomain>
	for <grub-devel@gnu.org>; Fri, 5 May 2006 13:05:54 +0200
From: Johan Rydberg <jrydberg@night.trouble.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4407474E.6060708@nic.fi> <8764kla0it.fsf@night.trouble.net>
	<445B0AED.9090409@nic.fi>
Date: Fri, 05 May 2006 13:06:23 +0200
In-Reply-To: <445B0AED.9090409@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Fri,
	05 May 2006 11:21:01 +0300")
Message-ID: <871wv8afyo.fsf@night.trouble.net>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
Subject: Re: New patch for video subsystem...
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
X-List-Received-Date: Fri, 05 May 2006 11:05:57 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

> But the idea here was to make it easier to make function that operates
> on different render targets without knowing about it. eg:
>
> set_target a
> call common_func
> set target b
> call common_func
> set target c
>
> With your proposal this would require to pass this render target pointer
> all around and would make video function calls longer.

I do not see a problem with that.  The overhead for passing of an
extra argument is probably less than the overhead of the function
calls (esp since set_active_render_target is an indirect call)

> There is also another problem in your proposal. What happens if video
> driver get's changed and you still have pointers to render targets (or
> to raw memory)?

Possibly the same thing as with the current method; I do not see how
this would make things different?

>> Also, I think it is important the user can get hold of a pointer to
>> the render targets data, and an exact pixel format, to do private
>> rendering.  It would be hard to make a perfect gradient using fill_rect.
>
> That might not be possible on all architectures. That's the reason there
> is a bitmap support (which I am working on currently). Bitmaps are
> located on host memory so they can be modified.

I'm not sure "bitmap" is a good word here; maybe "image" would be better.

> Render targets can be located on host memory or on video memory
> depending on arch. If they are located on video memory then there is
> only need to have video-video blit functionality and some archs might
> even provide hardware accelerated helper functions.

If the architecture does not support direct access to the video
memory, it just falls back on returning a render target with
malloc()ed memory.

> One idea of the render targets are that they hide the real bitmap data
> format. So one could make a 24 bit RGB picture and then just blit it to
> render target and underlying video driver would convert it to correct
> format. This frees API user from thinking all possible formats and can
> concentrate to make one working implementation.

Iter-format blits can of course also be supported if you have direct
access to the render target pixel data.

> If one needs to modify render target on all platforms there should be
> support to direct access to memory or ability to read contents of frame
> buffer to host memory and then write it back or requirement to store
> data on host memory and then do blit from there to video memory, but
> that is a bit costy on performance.

I do not see why that should be needed.

Have you looked at for example DirectFB's API?  Even through their
coding style is fucked up, the overall design of the API is quite
nice.

I'm just afraid that we will see the exact same thing that happened to
legacy GRUB; a lot of distribution vendors hack up something of their
own.  Therefor it is important that we get this right.

~j



