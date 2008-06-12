Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K6vl4-0006Q7-6n
	for mharc-grub-devel@gnu.org; Thu, 12 Jun 2008 18:59:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K6vl2-0006Pt-Ma
	for grub-devel@gnu.org; Thu, 12 Jun 2008 18:59:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K6vl0-0006P3-M8
	for grub-devel@gnu.org; Thu, 12 Jun 2008 18:59:04 -0400
Received: from [199.232.76.173] (port=40914 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K6vl0-0006P0-Kg
	for grub-devel@gnu.org; Thu, 12 Jun 2008 18:59:02 -0400
Received: from gateway09.websitewelcome.com ([70.85.130.13]:39174)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1K6vl0-0004XS-6i
	for grub-devel@gnu.org; Thu, 12 Jun 2008 18:59:02 -0400
Received: (qmail 23973 invoked from network); 12 Jun 2008 23:02:24 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway09.websitewelcome.com with SMTP; 12 Jun 2008 23:02:24 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:32797
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1K6vku-0005az-8m
	for grub-devel@gnu.org; Thu, 12 Jun 2008 17:58:56 -0500
Date: Thu, 12 Jun 2008 15:58:28 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080612155828.3d1be792@gibibit.com>
In-Reply-To: <1213310611.8288.18.camel@localhost>
References: <1213128551.1287.17.camel@localhost> <484EE2AD.5090602@nic.fi>
	<1213133486.1287.19.camel@localhost> <1213302675.6690.12.camel@dv>
	<1213310611.8288.18.camel@localhost>
X-Mailer: Claws Mail 3.4.0 (GTK+ 2.12.10; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/M5SvfvgQGkG/7O8NBfmwmYO";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Drivemap module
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
X-List-Received-Date: Thu, 12 Jun 2008 22:59:05 -0000

--Sig_/M5SvfvgQGkG/7O8NBfmwmYO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 13 Jun 2008 00:43:31 +0200
Javier Mart=C3=ADn <lordhabbit@gmail.com> wrote:

> Hi there, I checked your comment, reread the GNU coding guidelines and
> fixed some things (stated below the relevant parts of your message).
> Here is the new version of the patch.
>=20
> El jue, 12-06-2008 a las 16:31 -0400, Pavel Roskin escribi=C3=B3:
> > Please don't add any trailing whitespace.  Line in the patch that
> > start with a plus should not end with a space or a tab.
> I could not find the line you were referring to. I could only find one
> line starting with a plus (in install_int13_handler), but it does not
> end with a space/tab. However, I did find one trailing tab after a
> comment, and removed it.

I think Pavel meant the lines added by the patch, i.e., beginning with
a plus in the patch, not in the original source.  Here's an
illustration to help find and visualize the invisible trailing
whitespace:

cdb@gamma ~ $ perl -ne '/^\+.* +$/ and y/ \t/_~/ and
print' /home/cdb/drivemap.patch
+______else_if_(mapto_=3D=3D_mapfrom)__/*_Reset_to_default_*/______ +______
+______/*_Save_the_pointer_to_the_old_int13h_handler_*/____
+______
+VARIABLE(grub_drivemap_int13_handler_base)__
+__
+__push_%bp__
+___________(grub_err_t_(*hook)_(void),_int_abort_on_error);_
+__

I highly recommend running=20

  indent --no-tabs

on your source code, as long as it doesn't cause too many spurious
changes to pre-existing code.  This should take care of most formatting
inconsistencies and frees you a little but from concerning yourself
with trivial details.

Colin

--Sig_/M5SvfvgQGkG/7O8NBfmwmYO
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkhRqh0ACgkQokx8fzcGbYefIwCffzlloeyqFHlk7oRIZsR5DHTK
0rcAoJnF/7OXM5b5MQTK/F416clPEfHs
=1RkY
-----END PGP SIGNATURE-----

--Sig_/M5SvfvgQGkG/7O8NBfmwmYO--


