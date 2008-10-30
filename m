Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KvO6K-0003tC-HN
	for mharc-grub-devel@gnu.org; Wed, 29 Oct 2008 23:21:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KvO6I-0003qe-BA
	for grub-devel@gnu.org; Wed, 29 Oct 2008 23:21:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KvO6G-0003qQ-G6
	for grub-devel@gnu.org; Wed, 29 Oct 2008 23:21:32 -0400
Received: from [199.232.76.173] (port=56584 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KvO6G-0003qN-B0
	for grub-devel@gnu.org; Wed, 29 Oct 2008 23:21:32 -0400
Received: from gateway02.websitewelcome.com ([69.56.159.20]:38394)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KvO6G-000563-1d
	for grub-devel@gnu.org; Wed, 29 Oct 2008 23:21:32 -0400
Received: (qmail 4461 invoked from network); 30 Oct 2008 03:38:52 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway02.websitewelcome.com with SMTP; 30 Oct 2008 03:38:52 -0000
Received: from c-67-185-177-95.hsd1.wa.comcast.net ([67.185.177.95]:58247
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KvO67-00054q-FW; Wed, 29 Oct 2008 22:21:23 -0500
Date: Wed, 29 Oct 2008 20:20:00 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081029202000.66f38131@gibibit.com>
In-Reply-To: <48F5FF64.6010500@nic.fi>
References: <20080831000157.0c548199@gamma.lan> <48BAC517.4060002@nic.fi>
	<48BD5F00.9090902@nic.fi> <48E67DB3.8030408@nic.fi>
	<20081013100010.22d1dc54@gibibit.com> <48F39322.8060508@nic.fi>
	<20081013130005.2adac4b2@gibibit.com> <48F3B98E.4060109@nic.fi>
	<20081014224251.78ee2aa0@gibibit.com> <48F5FF64.6010500@nic.fi>
X-Mailer: Claws Mail 3.6.1 (GTK+ 2.14.4; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/X5H1Qh94TFn9Q.6sSnMyDTq";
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
X-List-Received-Date: Thu, 30 Oct 2008 03:21:35 -0000

--Sig_/X5H1Qh94TFn9Q.6sSnMyDTq
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 15 Oct 2008 17:34:12 +0300
Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:

> Colin D Bennett wrote:
> > On Tue, 14 Oct 2008 00:11:42 +0300
> > Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:
> >> As we have same handle all the time for bitmap we can just
> >> continue to use it as is. If we would make new instance of it,
> >> would either need to delete previous one and replace its usage
> >> with new one. Of course use case here affects.
> >=20
> > Ok.  That's fine.  I'm still a little confused about the purpose of
> > lock/unlock, however.  Is it basically a way of catching mistakes in
> > the code where we accidentally try to modify bitmap data when we
> > don't want to?  I guess what I'm asking is, do lock/unlock do
> > anything more than set a flag that is checked, as in: (pseudocode)
> >=20
> >=20
> > void *get_ptr(bitmap b)
> > {
> >   if (b.optimized) return error();
> >   return b.ptr;=20
> > }
> > void optimize(bitmap b)
> > {
> >   if (b.locked) error();
> >   /* optimize b... */
> > }
> > void lock(bitmap b)
> > {
> >   if (b.locked) error();
> >   b.locked =3D 1;=20
> > }
> > void unlock(bitmap b) { b.locked =3D 0; }
>=20
> No, more like:
>=20
> void *lock(bitmap b)
> {
>   if (b.locked) return NULL;
>   if (b.optimized) return NULL;
>=20
>   b.locked =3D 1;
>=20
>   return b.dataptr;
> }
>=20
> void unlock(bitmap b)
> {
>   b.locked =3D 0;
> }
>=20
> grub_err_t optimize(bitmap b, rendertarget r)
> {
>   if (b.locked) return error;
>   if (b.optimized) return error;
>=20
>   // do magic
>   b.optimized =3D 1;
>=20
>   return success;
> }
>=20
> Now one would use it like:
>=20
> ptr =3D lock();
> if (ptr)
> {
>   // modify it.
>   ptr[0] =3D blue;
>   ptr[1] =3D green;
>   ptr[2] =3D red;
>   if (has_alpha)
>     ptr[3] =3D alpha;
>=20
>   unlock();
> }

Any more thoughts on this?  I can try to implement the bitmap
optimization when I have a chance, but I wondered if you had any more
insights into how you think it should work before I got to the effort
of implementing it.  Perhaps if we were to modify some of the "user"
code to use bitmap optimization, we could see how the proposed API
works out, and whether there are any things we could do better to make
it easier for the users of the bitmap API, since there are many users
and only one bitmap API that has to do the dirty work.  It would be
nice if the API made simple, common tasks are made easy for users.

Do you think we should return a uint8_t* from the lock() function?  The
other option is to return a basic structure to the caller that provides
the necessary information to manipulate the data in the 'unoptimized'
format (perhaps we could call it the 'intermediate representation' or
common format to avoid the cumbersome 'unoptimized' term).

User code that uses the "accessible" or "portable" standard bitmap
format for manipulation does not need most of the stuff in the bitmap's
mode_info struct, so it might simplify the task of user code if we had
a structure with just the data relevant to manipulation of these
accessible bitmaps.

For instance:

struct common_bitmap    // An RGB/RGBA bitmap in the standard format.
{
  uint8_t *data;    // Pixel data in BGR[A] order
  int width;        // Width in pixels
  int height;       // Height in pixels (number of rows in DATA)
  int stride;       // Number of bytes per row in DATA
  bool has_alpha;   // Alpha channel? 0 =3D> BGR, 1 =3D> BGRA
};

Then user code could do something like this:

struct bitmap *
prepare_frob_bitmap (render_target target)
{
  struct bitmap *bitmap;
  struct common_bitmap work;

  create_bitmap (&bitmap, 640, 480, NO_ALPHA);
  bitmap_lock (bitmap, &work);
  do_something_to_bitmap (&work);
  bitmap_unlock (bitmap);
  bitmap_optimize (bitmap, target);
}

Regards,
Colin

--Sig_/X5H1Qh94TFn9Q.6sSnMyDTq
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkkJJ+YACgkQokx8fzcGbYfbZwCdG5AVhiwI4acXgCVPGA9gryJQ
C+YAmwZKsoxO2g5aNElE2h41YInbDYQ0
=nZz1
-----END PGP SIGNATURE-----

--Sig_/X5H1Qh94TFn9Q.6sSnMyDTq--


