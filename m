Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JunnR-0003H8-3f
	for mharc-grub-devel@gnu.org; Sat, 10 May 2008 08:03:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JunnP-0003Go-5B
	for grub-devel@gnu.org; Sat, 10 May 2008 08:03:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JunnN-0003Gc-Km
	for grub-devel@gnu.org; Sat, 10 May 2008 08:03:22 -0400
Received: from [199.232.76.173] (port=58776 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JunnN-0003GZ-Ga
	for grub-devel@gnu.org; Sat, 10 May 2008 08:03:21 -0400
Received: from mtaout01-winn.ispmail.ntl.com ([81.103.221.47]:48093)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ijc@hellion.org.uk>) id 1JunnN-0005xA-5j
	for grub-devel@gnu.org; Sat, 10 May 2008 08:03:21 -0400
Received: from aamtaout04-winn.ispmail.ntl.com ([81.103.221.35])
	by mtaout01-winn.ispmail.ntl.com with ESMTP id
	<20080510120651.ZPFD14647.mtaout01-winn.ispmail.ntl.com@aamtaout04-winn.ispmail.ntl.com>
	for <grub-devel@gnu.org>; Sat, 10 May 2008 13:06:51 +0100
Received: from hopkins.hellion.org.uk ([81.102.157.50])
	by aamtaout04-winn.ispmail.ntl.com with ESMTP id
	<20080510120324.DNHA29112.aamtaout04-winn.ispmail.ntl.com@hopkins.hellion.org.uk>
	for <grub-devel@gnu.org>; Sat, 10 May 2008 13:03:24 +0100
Received: from azathoth.hellion.org.uk ([192.168.1.5])
	by hopkins.hellion.org.uk with esmtp (Exim 4.63)
	(envelope-from <ijc@hellion.org.uk>) id 1JunnB-0005EN-1Q
	for grub-devel@gnu.org; Sat, 10 May 2008 13:03:13 +0100
From: Ian Campbell <ijc@hellion.org.uk>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080509125333.GC3705@thorin>
References: <1209065321.2063.8.camel@localhost.localdomain>
	<1210087760.30746.44.camel@zakaz.uk.xensource.com>
	<1210109603.20736.14.camel@dv> <20080507124326.GA16492@thorin>
	<1210181595.2321.22.camel@dv>
	<1210186300.18090.16.camel@localhost.localdomain>
	<1210193368.17396.7.camel@dv>
	<1210194461.18090.61.camel@localhost.localdomain>
	<20080509125333.GC3705@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-vSethdCyG5YM3wohFRYc"
Date: Sat, 10 May 2008 13:03:08 +0100
Message-Id: <1210420988.14928.10.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1.1 
X-SA-Exim-Connect-IP: 192.168.1.5
X-SA-Exim-Mail-From: ijc@hellion.org.uk
X-SA-Exim-Version: 4.2.1 (built Tue, 09 Jan 2007 17:23:22 +0000)
X-SA-Exim-Scanned: Yes (on hopkins.hellion.org.uk)
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Please support installation on Xen virtual block devices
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
X-List-Received-Date: Sat, 10 May 2008 12:03:23 -0000


--=-vSethdCyG5YM3wohFRYc
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

On Fri, 2008-05-09 at 14:53 +0200, Robert Millan wrote:
> If you want to test the full functionality, try using grub-probe to conve=
rt
> /dev/xvda1 to a grub drive (this checks GRUB knows how to count partition=
s
> in Xen devices).

I get these results:
        d-i:~# grub-probe -t drive /
        (hd0,1)
        d-i:~# grub-probe -t drive -d /dev/xvda
        (hd0)
        d-i:~# grub-probe -t drive -d /dev/xvda1
        (hd0,1)
       =20
Seems correct to me, right?

Ian.

--=20
Ian Campbell

It is not best to swap horses while crossing the river.
		-- Abraham Lincoln

--=-vSethdCyG5YM3wohFRYc
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIJY78M0+0qS9rzVkRAop1AJ91xEuw60z2IYZeNb/eQdXGnfLLXQCguz8J
W3+Wd0aYcuNu/mpP6hlUB7o=
=ZLbf
-----END PGP SIGNATURE-----

--=-vSethdCyG5YM3wohFRYc--



