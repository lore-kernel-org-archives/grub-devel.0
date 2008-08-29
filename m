Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZ5Of-0002Qz-8k
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2008 10:56:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZ5Od-0002O2-Mi
	for grub-devel@gnu.org; Fri, 29 Aug 2008 10:56:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZ5Oc-0002MF-PC
	for grub-devel@gnu.org; Fri, 29 Aug 2008 10:56:19 -0400
Received: from [199.232.76.173] (port=55947 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZ5Oc-0002Lu-KZ
	for grub-devel@gnu.org; Fri, 29 Aug 2008 10:56:18 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:54643 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KZ5Oc-00059X-9O
	for grub-devel@gnu.org; Fri, 29 Aug 2008 10:56:18 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni2.inet.fi (8.5.014)
	id 489066C5015E85C8 for grub-devel@gnu.org;
	Fri, 29 Aug 2008 17:56:14 +0300
Message-ID: <48B80E15.1070103@nic.fi>
Date: Fri, 29 Aug 2008 17:56:21 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48B75500.9080706@mandel.name>
In-Reply-To: <48B75500.9080706@mandel.name>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [patch] background_image: image centering and scaling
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
X-List-Received-Date: Fri, 29 Aug 2008 14:56:20 -0000

Olaf Mandel wrote:
> Hello,
>=20
> on (some) computers with LCD monitors, the image is not automatically
> scaled to full screen if the video mode is set to a lower resolution. S=
o
> the user has to set the gfxmode variable to the correct value in this
> case. But then the background image provided by their distribution need=
s
> to be rescaled by the user to fit the new screen resolution of grub.
>=20
> It would be much preferable (IMO) to have grub2 rescale an existing
> image automatically on loading. This seems to be the cleaner, more
> sustainable solution: no extra files in the file system, works nicely
> even if the user changes the screen resolution manually, ...
>=20
> This patch adds two new functions to video/bitmap.c:
> grub_video_bitmap_scale() and grub_video_bitmap_scale_keepaspect(). The=
y
> are called from term/gfxterm.c after reading in the bitmap in
> grub_gfxterm_background_image_cmd(). At the moment, the scaling
> algorithm used is very simple, no interpolation is used. But this shoul=
d
> be a good starting point to expand into smooth scaling later.
>=20
> Additionally, this patch adds the ability to place the bitmap at any
> position of the screen, not only in the top/left corner. This is done b=
y
> extending redraw_screen_rect() to also clear the areas to the left and
> top of the image.
>=20
> These changes can be controlled at by editing term/gfxterm.c: the three
> preprocessor variables BITMAP_CENTERED, BITMAP_SCALED and
> BITMAP_KEEPASPECTRATIO default to 1, but setting them to 0 restores the
> old behavior.
>=20
> This patch fixes one minor bug in grub_gfxterm_background_image_cmd():
> the stored height of the bitmap was its width. This caused the screen t=
o
> not be cleared correctly in some cases.
>=20
> TODO:
> * Use a better scaling algorithm (linear or bi-linear interpolation).
> * Change the scaling algorithm to work in-place. At the moment, a new
> memory location is acquired, and the old one is freed after copying
> (change malloc -> realloc).

Hi Olaf,

Thanks for your effort, but there is already code that does this,
altought not committed yet. Colin D Bennett has worked under GSoC 2008
program to create graphical menu code which includes better scaler and
another enhancements also relating to graphical terminal. So
unfortunately your code cannot be used as is.

You can have a sneak peak of the feature at address:
http://grub.gibibit.com/

However, please wait that we have had enough time to integrate that
completely before continuing to enhance it. (Should you do that)

Next time, try to discuss it first before implementing ;)

I will however look at if there are some ideas that you have provided
what is still missing from new graphical menu implementation that should
be there.

Thanks,
Vesa J=E4=E4skel=E4inen


