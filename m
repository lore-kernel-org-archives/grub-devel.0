Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KpQnd-0007gE-9D
	for mharc-grub-devel@gnu.org; Mon, 13 Oct 2008 13:01:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KpQna-0007fy-Qa
	for grub-devel@gnu.org; Mon, 13 Oct 2008 13:01:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KpQnZ-0007fV-9L
	for grub-devel@gnu.org; Mon, 13 Oct 2008 13:01:38 -0400
Received: from [199.232.76.173] (port=48756 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KpQnZ-0007fS-3p
	for grub-devel@gnu.org; Mon, 13 Oct 2008 13:01:37 -0400
Received: from gateway03.websitewelcome.com ([69.93.155.28]:41110)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KpQnY-00068R-PD
	for grub-devel@gnu.org; Mon, 13 Oct 2008 13:01:37 -0400
Received: (qmail 23448 invoked from network); 13 Oct 2008 17:15:49 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway03.websitewelcome.com with SMTP; 13 Oct 2008 17:15:49 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:36602
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KpQmw-0006do-4o; Mon, 13 Oct 2008 12:00:58 -0500
Date: Mon, 13 Oct 2008 10:00:10 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081013100010.22d1dc54@gibibit.com>
In-Reply-To: <48E67DB3.8030408@nic.fi>
References: <20080831000157.0c548199@gamma.lan> <48BAC517.4060002@nic.fi>
	<48BD5F00.9090902@nic.fi> <48E67DB3.8030408@nic.fi>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.14.3; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/y__vI.LdOqCjj76dhBTc2kE";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH] GSoC #09 Bitmap scaling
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
X-List-Received-Date: Mon, 13 Oct 2008 17:01:39 -0000

--Sig_/y__vI.LdOqCjj76dhBTc2kE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 03 Oct 2008 23:16:51 +0300
Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:

> Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote:
> > Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote:
> >> It is really necessary that all generic graphical menu code like
> >> bitmap scaler works always. Not just for some optimized formats as
> >> otherwise it would render graphical menu unusable in some cases.
> >> It can be not so pretty on low end systems, but it should at least
> >> work. That is the reason there is map/unmap functions in video api.
> >>
> >> So there has to be first generic implementation and then you can
> >> use optimized one if there exist one.
> >=20
> > Just thinking as this is operating in a bitmap, we could just make
> > sure we use only couple of formats and let video driver dot the
> > rest. That would simplify it a bit.
>=20
> Hi,
>=20
> Now that Colin is back in action I am reviving this thread :).
>=20
> I have been thinking this a bit and I think best solution to bitmaps
> is something like following.
>=20
> Two types of bitmap: easily accessible and optimized bitmaps for
> hardware.
>=20
> Easily accessible are meant to be modified by user and provides slow
> blitting performance. Basically we should only support two formats.
> RGB888 and ARGB8888 (order can be different). This way we can make
> easy code to modify bitmaps.
>=20
> When there is no need to modify bitmap anymore, one calls
> grub_video_bitmap_optimize(bitmap, rendering_target) and then bitmap
> is optimized to match reder_targets format.
>=20
> there would be two new helpers that gives access to bitmap data.
> grub_video_bitmap_lock() and to release it grub_video_bitmap_unlock().
> Lock will fail if bitmap is optimized.

What is the effect of lock/unlock on an unoptimized bitmap?  Is it like
a reference counting memory management scheme?

> I am wondering should we have grub_video_bitmap_unoptimize() to map
> back to editable mode. But that might be more pain and promote bad
> ways to do conversion.

If some code needed to modify an optimized bitmap, we could just have
that code keep the unoptimized version of the bitmap around for
modification, and just re-optimize the bitmap after modifying it.  Of
course it would only make sense to optimize bitmaps that will be
blitted more than once.

> Now bitmap loaders would be modified to return data in easily
> accessible format so bitmaps can be modified and so on.
>=20
> Now to bitmap scaling. This can only be done for easily accessible
> formats and could be something like this:
>=20
> +grub_err_t
> +grub_video_bitmap_create_scaled (struct grub_video_bitmap **dst,
> +                                 int dst_width, int dst_height,
> +                                 struct grub_video_bitmap *src,
> +                                 enum
> +                                 grub_video_bitmap_scale_method
> scale_method);
>=20
> Now in example static bitmaps would be optimized right away in order
> to make their blitting fast. I do not know if we need special
> handling for transparent bitmaps. May need some experimenting.

I have been scaling bitmaps with alpha transparency and it works fine
with the scaling code in the patch.  It's used for the menu frame, the
selected item highlight, and entry icons, to name a few uses.

> Actual scalers would be hidden from API and can only be specified by
> enum type.

Ok; sounds good.

> It could be a good idea to implement all scalers in same file. Unless
> there is some weird scaler that needs thousands of lines of code.

I'm fine with that.  (Though in general my preference is for short
source files:  900+ line files become like a labyrinth of code, a
maze of twisty passages all alike.)

> Any opinions?
>=20
> Thanks,
> Vesa J=C3=A4=C3=A4skel=C3=A4inen

Regards,
Colin

--Sig_/y__vI.LdOqCjj76dhBTc2kE
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkjzfp0ACgkQokx8fzcGbYcfKgCfRw0+x/hAX+yqCLctkQmhiPxk
XAAAn0yM2Xr+/CV9c4t2G4QLYf73f+Jf
=7T5R
-----END PGP SIGNATURE-----

--Sig_/y__vI.LdOqCjj76dhBTc2kE--


