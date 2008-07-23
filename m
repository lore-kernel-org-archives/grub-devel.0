Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLfQ6-000199-F1
	for mharc-grub-devel@gnu.org; Wed, 23 Jul 2008 10:34:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLfQ3-00016j-BB
	for grub-devel@gnu.org; Wed, 23 Jul 2008 10:34:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLfQ2-00015N-7M
	for grub-devel@gnu.org; Wed, 23 Jul 2008 10:34:18 -0400
Received: from [199.232.76.173] (port=59453 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLfQ1-000154-UR
	for grub-devel@gnu.org; Wed, 23 Jul 2008 10:34:17 -0400
Received: from gateway12.websitewelcome.com ([67.18.44.21]:42292)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KLfQ1-00022u-JU
	for grub-devel@gnu.org; Wed, 23 Jul 2008 10:34:17 -0400
Received: (qmail 6138 invoked from network); 23 Jul 2008 14:39:43 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway12.websitewelcome.com with SMTP; 23 Jul 2008 14:39:43 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:58302
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KLfPy-0006GJ-8e; Wed, 23 Jul 2008 09:34:14 -0500
Date: Wed, 23 Jul 2008 07:33:32 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080723073332.66008014@gibibit.com>
In-Reply-To: <ca0f59980807221905j5b7d9e2blec3b0bc473420667@mail.gmail.com>
References: <20080722084347.53863920@gibibit.com> <1216752511.5029.4.camel@dv>
	<20080722120632.7aa611ce@gibibit.com>
	<ca0f59980807221905j5b7d9e2blec3b0bc473420667@mail.gmail.com>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.10; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/BJZtmIY5Ikhq5ZkfSFmbgeU";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: bean123ch@gmail.com
Subject: Re: [PATCH] File readahead buffering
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
X-List-Received-Date: Wed, 23 Jul 2008 14:34:19 -0000

--Sig_/BJZtmIY5Ikhq5ZkfSFmbgeU
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Jul 2008 10:05:36 +0800
Bean <bean123ch@gmail.com> wrote:

> On Wed, Jul 23, 2008 at 3:06 AM, Colin D Bennett <colin@gibibit.com>
> wrote:
> > On Tue, 22 Jul 2008 14:48:31 -0400
> > Pavel Roskin <proski@gnu.org> wrote:
> >
> >> On Tue, 2008-07-22 at 08:43 -0700, Colin D Bennett wrote:
> >> > This patch speeds up loading a TGA image on my test system from
> >> > 29 seconds to approximately 1 second.
> >> >
> >> > I noticed that on my 1 GHz test system running from an IDE
> >> > CompactFlash drive, loading a certain TGA image in GRUB takes
> >> > about 29 seconds.
> >>
> >> I'm sorry for straying from your point, but maybe we should drop
> >> TGA support.  It was the first image format for GRUB to support,
> >> but now PNG is supported, and it should be better in all aspects.
> >
> > I agree that TGA is not, in general, a great choice for an image
> > format (unless it is faster to load a large background image -- a
> > 1024x768 RGB PNG file may take more time to decompress than a TGA
> > image would take to load -- although perhaps an uncompressed PNG
> > file would be comparable in speed to load).  However, I have not
> > been able to load any PNG images that I have tried to use.
> > Something about the chunk type not being supported.
> >
>=20
> Hi,
>=20
> Please upload the png file that cause problem.
>=20
> Also note that png use DEFLATE compression. I write a decoder in png,
> which may be a little slow. Perhaps I can import the decoder from
> zlib, if copyright allows.

Ok, after some more testing, I have found that if I create PNG images
with ImageMagick or The GIMP, they work.  However, I have an image that
I was trying to use as a GRUB background which is from a MythTV theme
called Titivillus.  The PNG file from the MythTV theme doesn't load in
GRUB.  I get the message "error: png: block type fixed not supported".

The file is at=20
http://gibibit.com/upload/bg-myth.png
and ImageMagick's "identify -verbose" tells me it was created with
Adobe ImageReady.

Since the free tools that I've tried seem to work fine, this is not a
big deal to me, but perhaps before a widespread GRUB 2 release we might
want to improve the PNG reader compatibility.

Regards,
Colin

--Sig_/BJZtmIY5Ikhq5ZkfSFmbgeU
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkiHQUEACgkQokx8fzcGbYeTEgCfbyynHRjcoduKExBVLAgbQ9Gc
GzkAn0BTnrTkPQLiAMbOx6Gu7gJWMd13
=Ke+a
-----END PGP SIGNATURE-----

--Sig_/BJZtmIY5Ikhq5ZkfSFmbgeU--


