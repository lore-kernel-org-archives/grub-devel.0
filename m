Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0KK0-0004H4-U1
	for mharc-grub-devel@gnu.org; Fri, 09 Apr 2010 15:56:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0KJx-0004Ga-SG
	for grub-devel@gnu.org; Fri, 09 Apr 2010 15:56:53 -0400
Received: from [140.186.70.92] (port=49146 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0KJv-0004Fl-3S
	for grub-devel@gnu.org; Fri, 09 Apr 2010 15:56:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1O0KJs-0004Yo-PE
	for grub-devel@gnu.org; Fri, 09 Apr 2010 15:56:50 -0400
Received: from gateway07.websitewelcome.com ([69.56.142.25]:40305)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1O0KJq-0004Y7-Jq
	for grub-devel@gnu.org; Fri, 09 Apr 2010 15:56:48 -0400
Received: (qmail 24005 invoked from network); 9 Apr 2010 19:58:19 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway07.websitewelcome.com with SMTP; 9 Apr 2010 19:58:19 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=T+MXYWnO1JVimxpiPT7deIZFqHl84ylNgizSX2DyG83QWjB4Dd+XpBifbzhu3WEVBWZTVpeWDcVPsZakQeDD2t3dgNldfdLrLmu+aVPS+JQUpQVSE75HwUq4NrGtNq1X;
Received: from c-67-185-87-185.hsd1.wa.comcast.net ([67.185.87.185]:33618
	helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1O0KJh-0001fm-B4; Fri, 09 Apr 2010 14:56:37 -0500
Date: Fri, 9 Apr 2010 12:56:38 -0700
From: Colin D Bennett <colin@gibibit.com>
To: Vladimir =?UTF-8?B?J8+GLWNvZGVyL3BoY29kZXIn?= Serbinenko
	<phcoder@gmail.com>
Message-ID: <20100409125638.7fd2bd84@svelte>
In-Reply-To: <4BBF69BF.1060105@gmail.com>
References: <1267019540.8797.9.camel@EK> <4BB65231.10205@gmail.com>
	<1270446606.2581.41.camel@EK> <4BBF69BF.1060105@gmail.com>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/dmDfKIFJyJNjYTj79WEp0i1";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Font antialiasing v2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 09 Apr 2010 19:56:54 -0000

--Sig_/dmDfKIFJyJNjYTj79WEp0i1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 09 Apr 2010 19:54:07 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:

> Evgeny Kolesnikov wrote:
> > On Fri, 2010-04-02 at 22:23 +0200, Vladimir '=CF=86-coder/phcoder'
> > Serbinenko wrote:
> >
> >> +#define FONT_FORMAT_STORAGE_PACK_MASK 0x0F
> >> +#define FONT_FORMAT_STORAGE_PACKED 1
> >> +#define FONT_FORMAT_STORAGE_DEPTH_MASK 0xF0
> >> +#define FONT_FORMAT_STORAGE_1BIT 0
> >> +#define FONT_FORMAT_STORAGE_8BIT_GRAY 32
> >> Using entire byte for this is quite a waste. It's better to use 2
> >> or 3 last bit as STORAGE_FORMAT=20
> >
> > This byte is already wasted with packed/unpacked bit.=20
> > 3 bits actually, others as reserved. And I used reserved ones.
> > See http://grub.gibibit.com/New_font_format (PFF2 spec, CHIX, item
> > 2).
> >
> >  =20
> Well "current" doesn't mean "best possible". I want to know motivation
> behind this packed/unpacked bit.

Certainly I don't claim that PFF2 is the best possible.  It was just a
first attempt that should be adapted and improved.

Having storage flags for each character may or may not be helpful (we
could easily require entire fonts to be either compressed or
uncompressed), but that is just how it was initially specified.

I will explain below the motivation behind the idea of "compressed
character blocks".

> Mixing compression and font engine will make the code more complex and
> bug prone. It's better to put compression layer below the font and
> make font subsystem unaware of it. The only exception is if
> compression takes advantage of knowing font structures.

My aim was to make it more practical to have full Unicode fonts of a
decent size.  Compressing the font would greatly decrease the disk
space required, but if the entire font file was compressed using, for
instance, GZip, then (generally speaking) the entire file would
have to be decompressed to use the font.  This would probably make it
far too slow to display the GRUB menu when a few fonts were loaded.

In my thoughts on font compression, there are a couple of opposing
factors:

- Compressing too little data produces poorer compression since there
is less redundancy to eliminate.  Consider the extreme case of
compressing each glyph by itself with GZip.

- Compressing too much data means that more time is spent
decompressing glyphs at runtime that will not be used (in general, a
small fraction a Unicode font would be used at once in GRUB).  Consider
the extreme case of compressing the entire font as a single unit with
GZip.

By compressing blocks of characters, where each block contains a number
of characters that represents a compromise between too little data for
good compression on disk and too much data for wasted time decompressing
unused glyphs, good compression and good runtime performance can be
attained.

> >> Also I doubt usefulness of a font in which only some glyphs are
> >> anti-aliased. Perhaps we could move antialiasing flags to file
> >> header and shave off few bytes?=20
> >
> > Yes this makes sense. I.e. substitution glyph for unknown symbol=20
> > have no AA. Also frames and other geometry can benefit from this.
> > Anyway this byte is already wasted in original spec.
> >  =20
> We can change the spec and make pff3. Also notice I didn't oppose to
> glyph in memory having this info, only on disk
> > Moreover I thinking about transparent gz or xz reader for font
> > file. This will drastically reduce the size.
> >
> >  =20
> You can already gz it.

How does this perform on full Unicode fonts?  When 4 fonts are loaded?
On low-end hardware (e.g., 800 MHz VIA C3, Intel Atom, etc.)?

Regards,
Colin

--Sig_/dmDfKIFJyJNjYTj79WEp0i1
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAku/hnYACgkQokx8fzcGbYcA1gCcCMva/hHJB6+kXNsZJhBvUC3E
RxQAn3f3KvZMYXlkpL8HD9B76pQyI59E
=YiqC
-----END PGP SIGNATURE-----

--Sig_/dmDfKIFJyJNjYTj79WEp0i1--


