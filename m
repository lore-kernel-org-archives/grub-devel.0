Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PZLjx-0002Ei-EG
	for mharc-grub-devel@gnu.org; Sun, 02 Jan 2011 06:04:45 -0500
Received: from [140.186.70.92] (port=60442 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PZLju-0002BV-Jp
	for grub-devel@gnu.org; Sun, 02 Jan 2011 06:04:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1PZLjt-00012K-06
	for grub-devel@gnu.org; Sun, 02 Jan 2011 06:04:42 -0500
Received: from mtaout01-winn.ispmail.ntl.com ([81.103.221.47]:60517)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1PZLjs-00011K-NN
	for grub-devel@gnu.org; Sun, 02 Jan 2011 06:04:40 -0500
Received: from aamtaout01-winn.ispmail.ntl.com ([81.103.221.35])
	by mtaout01-winn.ispmail.ntl.com
	(InterMail vM.7.08.04.00 201-2186-134-20080326) with ESMTP id
	<20110102110432.JFYU26766.mtaout01-winn.ispmail.ntl.com@aamtaout01-winn.ispmail.ntl.com>;
	Sun, 2 Jan 2011 11:04:32 +0000
Received: from hopkins.hellion.org.uk ([86.26.0.126])
	by aamtaout01-winn.ispmail.ntl.com
	(InterMail vG.3.00.04.00 201-2196-133-20080908) with ESMTP id
	<20110102110432.IQFZ20122.aamtaout01-winn.ispmail.ntl.com@hopkins.hellion.org.uk>;
	Sun, 2 Jan 2011 11:04:32 +0000
Received: from dagon.hellion.org.uk ([192.168.1.7])
	by hopkins.hellion.org.uk with esmtp (Exim 4.69)
	(envelope-from <ijc@hellion.org.uk>)
	id 1PZLjf-00075b-Ty; Sun, 02 Jan 2011 11:04:30 +0000
From: Ian Campbell <ijc@hellion.org.uk>
To: Colin Watson <cjwatson@ubuntu.com>
In-Reply-To: <20101231225056.GE21862@riva.ucam.org>
References: <20101223092315.15724.12376.reportbug@localhost.localdomain>
	<20101223115616.GF12396@riva.ucam.org> <4D15E94B.8040700@gmail.com>
	<20101231225056.GE21862@riva.ucam.org>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-QMtt3ZLGPHEVVQ3X3KDY"
Date: Sun, 02 Jan 2011 11:04:26 +0000
Message-ID: <1293966267.3582.7.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-SA-Exim-Connect-IP: 192.168.1.7
X-SA-Exim-Mail-From: ijc@hellion.org.uk
X-SA-Exim-Version: 4.2.1 (built Wed, 25 Jun 2008 17:14:11 +0000)
X-SA-Exim-Scanned: Yes (on hopkins.hellion.org.uk)
X-Cloudmark-Analysis: v=1.1 cv=JvdXmxIgLJv2/GthKqHpGJEEHukvLcvELVXUanXFreg=
	c=1 sm=0 a=4e_cuw7GejIA:10 a=AZfGcq7nAAAA:8
	a=_VsOmJ9YCvb9pvjodTMA:9 a=lwpRz3GeeQhOxl7rehkA:7
	a=jaZiIxh0A0hrRgn5QiVOUQBd8NYA:4 a=wPNLvfGTeEIA:10
	a=cDnux5_7f2BfisA_4Z4A:9 a=PiIKbHkcaLSiJ26EkAWIXuvRC4wA:4
	a=HpAAvcLHHh0Zw7uRqdWCyQ==:117
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Cc: The development of GNU GRUB <grub-devel@gnu.org>, 607867@bugs.debian.org
Subject: Re: Bug#607867: grub-common: shouty "XEN" in menu items
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 02 Jan 2011 11:04:43 -0000


--=-QMtt3ZLGPHEVVQ3X3KDY
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

On Fri, 2010-12-31 at 22:50 +0000, Colin Watson wrote:=20
> Ian, I've applied both your patches to trunk (extending your
> ChangeLog entry to cover the second as well); they'll be in the next
> snapshot.
>=20
> 2010-12-31  Ian Campbell <ijc@hellion.org.uk>
>=20
> 	* util/grub.d/20_linux_xen.in (linux_entry): Correctly capitalize
> 	Xen and reorder menu item wording to make it clearer that this entry
> 	will launch Xen.  Print separate messages when loading Xen and
> 	Linux.

Awesome. Thanks!

Ian.

--=20
Ian Campbell

Democracy becomes a government of bullies, tempered by editors.
		-- Ralph Waldo Emerson

--=-QMtt3ZLGPHEVVQ3X3KDY
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAk0gW7oACgkQM0+0qS9rzVmz0wCeIixzw+YAeJj2UNOGAOo9srcv
W5sAnRO/RSEpdpinsKUJObgnF/GkF03j
=o3vF
-----END PGP SIGNATURE-----

--=-QMtt3ZLGPHEVVQ3X3KDY--


