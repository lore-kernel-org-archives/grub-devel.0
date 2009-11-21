Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBuWA-0003FN-5t
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 13:17:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBuW8-0003Dg-CN
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:17:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBuW6-0003Bh-B1
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:17:03 -0500
Received: from [199.232.76.173] (port=48046 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBuW6-0003BG-12
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:17:02 -0500
Received: from gator297.hostgator.com ([74.53.228.114]:40110)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1NBuW5-0002fd-2J
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:17:01 -0500
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=HldXE8IsM1Emmlvs/31giq5CimGve4BdGBXPXLW8GCishc3pIgZThRBSi55eWxR5IHFPs3I81p2k/futFU7KR4CRlism8SSY51mn0M/KqDuq6NtSh8UpimD30q5aL/UP;
Received: from c-67-185-87-185.hsd1.wa.comcast.net ([67.185.87.185]:58631
	helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1NBuW2-0004yY-6y; Sat, 21 Nov 2009 12:16:58 -0600
Date: Sat, 21 Nov 2009 10:17:01 -0800
From: Colin D Bennett <colin@gibibit.com>
To: Robert Millan <rmh@aybabtu.com>
Message-ID: <20091121101701.72853d48@svelte>
In-Reply-To: <20091121154357.GA988@thorin>
References: <4B07158F.2020404@gmail.com>
	<20091121154357.GA988@thorin>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/S1L2Uus_Wtp=Jl7vRebgWXV";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: gfxmenu available in experimental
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
X-List-Received-Date: Sat, 21 Nov 2009 18:17:04 -0000

--Sig_/S1L2Uus_Wtp=Jl7vRebgWXV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 21 Nov 2009 16:43:57 +0100
Robert Millan <rmh@aybabtu.com> wrote:

> On Fri, Nov 20, 2009 at 11:17:51PM +0100, Vladimir '=CF=86-coder/phcoder'
> Serbinenko wrote:
> > Example menu is available at
> > http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz
>=20
> Colin, we would need to know more details about the theme support
> files.
>=20
> Are all the theme files in that tarball written by you?  Which images
> did you make yourself?  I'm specially interested in the terminal-box
> ones.

It would be easier perhaps if I list the elements that I did not create:

- The 'winter' background.
- The Ubuntu theme logo image/text.

Everything else I created using the GIMP and Inkscape, primarily.  The
terminal-box images for the 'winter' theme were created in Inkscape (I
think the theme source tarball includes the SVG source file, which is
exported to PNG files in slices by a shell script).  In Inkscape I
defined the slices so that the shell script can export them by name.

> Also, of the files that you made yourself, I'm considering that we
> could use them in order to make a default GRUB theme.  Were they
> intended to be merged in GRUB?  (i.e. can we assume that they are
> covered under your contributor agreement?)

The themes are not polished, and were really intended to drive the
back end of the menu system, for instance, to support circular
progress bars so that the Ubuntu theme could be created.

I certainly intend them to be included under my contributor agreement,
although obviously there are some elements such as the 'winter'
background that I did not create so these would be excluded.

Perhaps we can create some new themes that adapt to various screen
sizes, and if anyone wants to use elements of my theme work, they are
free to do so.

Regards,
Colin

--Sig_/S1L2Uus_Wtp=Jl7vRebgWXV
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAksILp0ACgkQokx8fzcGbYd9bACfZ7h79E8DR3Akdj1LutsqQVV2
I1sAn1fLGfNqn5KWzWWqztnmm6Z6QD/F
=mo4o
-----END PGP SIGNATURE-----

--Sig_/S1L2Uus_Wtp=Jl7vRebgWXV--


