Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LHNJH-0002kG-1H
	for mharc-grub-devel@gnu.org; Mon, 29 Dec 2008 13:57:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LHNJF-0002k8-7C
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:57:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LHNJD-0002jv-Hr
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:57:48 -0500
Received: from [199.232.76.173] (port=50987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LHNJD-0002js-Er
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:57:47 -0500
Received: from gateway05.websitewelcome.com ([64.5.50.2]:40819)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1LHNJC-0006g4-TY
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:57:47 -0500
Received: (qmail 23103 invoked from network); 29 Dec 2008 19:13:43 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway05.websitewelcome.com with SMTP; 29 Dec 2008 19:13:43 -0000
Received: from c-67-185-177-95.hsd1.wa.comcast.net ([67.185.177.95]:44053
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1LHNJ8-0001Ti-6h; Mon, 29 Dec 2008 12:57:42 -0600
Date: Mon, 29 Dec 2008 10:57:38 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081229105738.22ec18f0@gibibit.com>
In-Reply-To: <60061.66816.qm@web90308.mail.mud.yahoo.com>
References: <60061.66816.qm@web90308.mail.mud.yahoo.com>
X-Mailer: Claws Mail 3.7.0 (GTK+ 2.14.5; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/yE2ojHfxLV7WP3aNNI0ksnj";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: sky_knight02@yahoo.com
Subject: Re: Grub memory usages help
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
X-List-Received-Date: Mon, 29 Dec 2008 18:57:49 -0000

--Sig_/yE2ojHfxLV7WP3aNNI0ksnj
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Mon, 29 Dec 2008 09:38:05 -0800 (PST)
sky knight <sky_knight02@yahoo.com> wrote:

> HICan any one point me where should i look for grub memory usage
> details in source?and could any one point me how to make GRUB GFX
> theme.Welkin

Memory usage details?  Can you elaborate?  Do you mean "how to allocate
memory on the heap", or how to determine the amount of memory used by
GRUB at runtime?

As for how to create a graphical menu theme:

Example themes
  Screenshots: <http://grub.gibibit.com/Themes>;
  Theme source archive:
    <http://grub.gibibit.com/files/grub-themes-src-2008-08-15.tgz>.

Theme file format is documentation
  <http://grub.gibibit.com/Theme_format>,
  <http://grub.enbug.org/ThemeFormat>.

More information about the graphical menu system for developers
  <http://grub.gibibit.com/gfxmenu_design>,
  <http://grub.enbug.org/Subprojects/GraphicalMenu>.

In order to use graphical menu themes, you currently need to build from
a snapshot of my branch, which contains the gfxmenu feature.  It is in
the process of being merged into GRUB mainline, but it's not there
yet.  Here's the info on building it:


Building GRUB+gfxmenu, 19 December 2008
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

I have posted a source tarball
(<http://grub.gibibit.com/files/cdbmain_r867.tar.bz2>) to make it easy
to build GRUB 2 with gfxmenu support on your own if you want to install
it on a real machine instead of just testing with the premade ISO image
that I created.

To build and install GRUB 2, the following commands should suffice::

   tar -xjf cdbmain_r867.tar.bz2
   cd cdbmain_r867
   mkdir build
   cd build
   sh ../configure --prefix=3DYOUR_PREFIX_DIR
   make
   make install  (or sudo make install, depending on the prefix)

Some people have tried to extract the files from the premade gfxmenu
demo ISO I provide on the download page, and either insert new files
into the ISO image or install the files to a hard drive device.  This
usually does not work, so I recommend building GRUB 2 with gfxmenu from
the source tarball yourself if you want to boot your machine with it or
customize it.


Regards,
Colin

--Sig_/yE2ojHfxLV7WP3aNNI0ksnj
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAklZHaUACgkQokx8fzcGbYfo2wCeOEc6Fili9yk13ISnio3yYV3j
/eIAoKEWgwufttrOXp2LAozsXzihTIoX
=8BPZ
-----END PGP SIGNATURE-----

--Sig_/yE2ojHfxLV7WP3aNNI0ksnj--


